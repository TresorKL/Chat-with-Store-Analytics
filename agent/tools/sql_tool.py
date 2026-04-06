import os
from langchain_community.utilities import SQLDatabase
from langchain_community.agent_toolkits import SQLDatabaseToolkit
from langchain_openai import ChatOpenAI
from dotenv import load_dotenv

load_dotenv()

STORE_TABLES = [
    "products",
    "categories",
    "customers",
    "orders",
    "order_items",
]


def get_sql_tools():
    host = os.getenv("MYSQL_HOST", "localhost")
    port = os.getenv("MYSQL_PORT", "3306")
    user = os.getenv("MYSQL_USER")
    password = os.getenv("MYSQL_PASSWORD")
    database = os.getenv("MYSQL_DATABASE")

    uri = f"mysql+pymysql://{user}:{password}@{host}:{port}/{database}"

    db = SQLDatabase.from_uri(
        uri,
        include_tables=STORE_TABLES,
        sample_rows_in_table_info=2,
    )

    llm = ChatOpenAI(
        model=os.getenv("LLM_MODEL", "gpt-4.1-mini").replace("openai:", ""),
        temperature=0,
    )

    toolkit = SQLDatabaseToolkit(db=db, llm=llm)
    return toolkit.get_tools()
