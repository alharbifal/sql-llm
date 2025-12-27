from openai import OpenAI
from IPython.display import Markdown, display
import os
import contextlib
import pyodbc
from typing import Optional, Dict, Any, List
from agents import function_tool
from agents import Agent, Runner,OpenAIResponsesModel,AsyncOpenAI,ModelSettings,ItemHelpers


## vLLM Client ##
client = OpenAI(
    base_url="http://localhost:8000/v1",
    api_key="EMPTY"
)



# ---- DB tool (returns a dictionary) ----
def _get_conn() -> pyodbc.Connection:
    return pyodbc.connect(
        os.getenv("MSSQL_ODBC",
        "DRIVER={ODBC Driver 18 for SQL Server};\
        SERVER=localhost,1433;\
        DATABASE=master;\
        UID=SA;\
        PWD=StrongPass1234;\
        TrustServerCertificate=yes;\
        CHARSET=UTF-8;")
        )



# ---- Function to be used by the agent ----
@function_tool
def query_mssql(sql: str, max_rows: int = 200) -> dict:
    """
    Run a read-only SQL query against MSSQL and return rows as dictionaries.
    """
    try:
        lowered = sql.strip().lower()

        # minimal read-only check (you can delete this if the SQL user is read-only)
        if not lowered.startswith("select"):
            return {"error": "Only SELECT statements are allowed."}

        with _get_conn() as conn, conn.cursor() as cur:
            cur.execute(sql)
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

# ---- Read the Metadata ----

with open("contract_metadata.md", "r") as file:
    METADATA = file.read()


# ----SQL agent Code ----

contract_agent = Agent(
    name="Contract SQL Agent",
    instructions=f"""
أجب على الأسئلة باستخدام `query_mssql` فقط.
الجدول: [master].[dbo].[excel_extract_utf8]

الأعمدة:
{METADATA}

القواعد:
- استخدم SELECT فقط.
- استخدم N'...' للنصوص العربية.
- أجب بالعربية.
- أرفق الـ SQL في النهاية داخل ```sql
""",
    tools=[query_mssql],
    model=OpenAIResponsesModel(
        model="openai/gpt-oss-120b",
        openai_client=AsyncOpenAI(base_url="http://localhost:8000/v1", api_key="EMPTY")
    ),
)

question = "كم عدد العقود التي تتجاوز قيمتها 10 مليون ريال؟"

result = Runner.run_sync(contract_agent, question)
print(result.final_output)
