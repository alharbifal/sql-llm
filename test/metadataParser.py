import pandas as pd
import re


def clean_col(name):
    name = str(name)
    
    # STEP 1: Remove ALL Unicode control chars (RTL, LTR, BOM, etc.)
    name = re.sub(r'[\u200b-\u200f\u202a-\u202f\u2066-\u2069]', '', name)
    
    # STEP 2: Remove any remaining soft hyphens or weird dashes
    name = name.replace('\u00ad', '').replace('', '')
    
    # STEP 3: Normalize whitespace (Arabic/English spaces → single space)
    name = re.sub(r'\s+', ' ', name)
    
    # STEP 4: Strip and convert to snake_case
    name = name.strip()
    name = name.replace(' ', '_').replace('-', '_')
    name = re.sub(r'_+', '_', name)  # collapse multiple _
    
    return name.lower()

# === LOAD & CLEAN ===
df = pd.read_excel("contracts_metadata.xlsx")
print("Raw columns:", list(df.columns))

df.columns = [clean_col(c) for c in df.columns]
print("Cleaned columns:", list(df.columns))

df.rename(columns={
    'مصدر_البيانات': 'data_source',
    'اسم_الجدول_من_ال_source': 'table_name_en',
    'اسم_الحقل_من_ال_source': 'field_name_en',
    'الحقل': 'field_name_ar',
    'المصطلح': 'term',
    'الوصف': 'description'
},inplace=True)


metadata_lines = []
current_table = None

for _, row in df[df.columns[2:]].iterrows():  # Skipping the first two columns with column[2:]
    # table_en = row['table_name_en']
    field_en = row['field_name_en']
    field_ar = row['field_name_ar']
    term_ar = row['term']
    desc_ar = row['description']

    # if table_en != current_table:   #This step is not needed as we dont need this column (its related to the source)
    #     current_table = table_en
    #     metadata_lines.append(f"\n### جدول: {table_en}")

    metadata_lines.append(f"- **{field_ar}** (`{field_en}`): {term_ar} — {desc_ar}")

METADATA = "\n".join(metadata_lines)

with open("contract_metadata.md","w") as file:
    file.write(METADATA)








