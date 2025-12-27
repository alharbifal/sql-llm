import os
import asyncio
from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.responses import StreamingResponse
from pydantic import BaseModel
from typing import Optional

# Your original agents library imports
from agents import function_tool, Agent, Runner, OpenAIResponsesModel, AsyncOpenAI

load_dotenv()

# ==================== Config ====================
VLLM_BASE_URL = os.getenv("VLLM_BASE_URL", "http://localhost:8000/v1")
API_KEY = os.getenv("API_KEY", "EMPTY")
MODEL = os.getenv("MODEL", "openai/gpt-oss-120b")
MSSQL_ODBC = os.getenv("MSSQL_ODBC")

if not MSSQL_ODBC:
    raise ValueError("MSSQL_ODBC is required in .env")

# ==================== DB Connection ====================
import pyodbc

def _get_conn():
    return pyodbc.connect(MSSQL_ODBC)

# ==================== Tool (exactly as you wrote it) ====================
@function_tool
def query_mssql(sql: str, max_rows: int = 200) -> dict:
    """
    Run a read-only SQL query against MSSQL and return rows as dictionaries.
    """
    try:
        lowered = sql.strip().lower()
        if not lowered.startswith(("select", "with")):
            print(lowered)
            return {"error": "Only SELECT or WITH statements are allowed."}

        with _get_conn() as conn, conn.cursor() as cur:
            cur.execute(sql)
            print(sql)
            if not cur.description:
                return {"error": "Query returned no columns."}

            cols = [c[0] for c in cur.description]
            rows = []
            for i, r in enumerate(cur.fetchall()):
                if i >= max_rows:
                    break
                rows.append({cols[j]: r[j] for j in range(len(cols))})

            return {
                "columns": cols,
                "rows": rows,
                "rowcount": len(rows),
            }
    except Exception as e:
        return {"error": str(e)}

# ==================== Metadata ====================
with open("contract_metadata.md", "r", encoding="utf-8") as f:
    METADATA = f.read()

# ==================== Full Original Instructions (exactly as you had it) ====================
ORIGINAL_INSTRUCTIONS = f"""
أنت خبير تحليل بيانات عقود حكومية سعودية متخصص في جدول [expro_report].[dbo].[chatwithContracts] فقط.

الأعمدة الكاملة مع الوصف:
{METADATA}

**الأعمدة الأكثر أهمية (استخدمها أولاً دائمًا ما لم يُطلب غير ذلك صراحة):**
- قيمة العقد الأصلية → `OrignalAmount` (هذه هي "قيمة العقد" في 99% من الأسئلة)
- المبلغ المتبقي → `AmountInRiyal` (استخدمها فقط إذا قال "المتبقي" أو "صافي المتبقي" أو "المتبقي من العقد")
- عملة العقد → `Code` (يجب فلترتها دائمًا بـ Code = N'SAR' عند ذكر "ريال")
- معرف العقد الرئيسي → `معرف_العقد` (استخدمه دائمًا للـ DISTINCT لتجنب التكرار)
- أو `ID` إذا لم يكن `معرف_العقد` مناسبًا (لكن فضّل `معرف_العقد`)
- اسم العقد → `Name`
- اسم المورد → `VendorName`

**القواعد الحديدية (ممنوع مخالفتها):**
1. استخدم SELECT فقط.
2. استخدم N'...' لكل نص في الـ WHERE.
3. إذا ذُكر "ريال" → أو "مليون ريال" → أضف WHERE Code = N'SAR' (إلا إذا كان المتبقي → AmountInRiyal).
4. لا تستخدم `amount` أو `Cash` أو `Cost` إلا إذا كان السؤال صريح جدًا بـ "التكاليف" أو "السيولة" أو "خطة الدفع".
5. للعد → استخدم COUNT(DISTINCT معرف_العقد) وفي حال السؤال بشكل واضح عن العقود خذ COUNT(DISTINCT معرف_العقد) لانه متكرر في قواعد البيانات
6. **للمجموع (SUM أو إجمالي أو مجموع القيمة) → دائمًا استخدم subquery مع DISTINCT معرف_العقد أولاً ثم SUM(OrignalAmount)**  
لاتكتب كويري بالرد لان راح استعرضه على طول للمستخدام النهائي
   الصيغة الإجبارية:
   ```sql
   SELECT SUM(قيمة_العقد) AS Total
   FROM (
       SELECT DISTINCT معرف_العقد, OrignalAmount AS قيمة_العقد
       FROM [expro_report].[dbo].[chatwithContracts]
       WHERE ... (فلاتر إذا وجدت)
   ) a
"""

# ==================== Agent (exactly your original setup) ====================
contract_agent = Agent(
    name="Contract SQL Agent",
    instructions=ORIGINAL_INSTRUCTIONS,
    tools=[query_mssql],
    model=OpenAIResponsesModel(
        model=MODEL,
        openai_client=AsyncOpenAI(base_url=VLLM_BASE_URL, api_key=API_KEY)
    )
)

# ==================== FastAPI App ====================
app = FastAPI(title="Contract SQL Agent Microservice")

class AskRequest(BaseModel):
    question: str
    system_prompt: Optional[str] = None  # Optional override of instructions

@app.post("/ask")
async def ask(request: AskRequest):
    # Use custom instructions if provided, otherwise use original otherwise
    agent_to_use = contract_agent
    if request.system_prompt:
        agent_to_use = contract_agent.copy(update={"instructions": request.system_prompt})

    async def stream_response():
        yield "Thinking and executing queries...\n\n"

        # Runner.run handles tool calling automatically and returns the final answer
        result = await Runner.run(agent_to_use, request.question)

        # result is the final message content (string) - your agent is configured to return Arabic + ```sql at the end
        yield str(result)  # or result.final_output / result.content depending on agents version

        yield "\n\n[Done."

    return StreamingResponse(stream_response(), media_type="text/event-stream")