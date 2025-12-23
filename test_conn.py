import pyodbc

conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=DESKTOP-A16U2LH\\SQLEXPRESS;"
    "DATABASE=master;"
    "Trusted_Connection=yes;"
)
print("Connected Successfully")
conn.close()
