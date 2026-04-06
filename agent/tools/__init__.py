from agent.tools.sql_tool import get_sql_tools
from agent.tools.knowledge_tool import search_store_knowledge
from agent.tools.web_search_tool import get_web_search_tool


def get_all_tools():
    return [
        *get_sql_tools(),
        search_store_knowledge,
        get_web_search_tool(),
    ]
