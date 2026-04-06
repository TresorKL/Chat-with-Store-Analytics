from langchain_community.tools import DuckDuckGoSearchRun


def get_web_search_tool():
    tool = DuckDuckGoSearchRun()
    tool.description = (
        "Use this tool to search the internet for information not available in the "
        "store database or store knowledge base — such as competitor pricing, "
        "industry trends, product reviews, or current events relevant to the store. "
        "Do NOT use this for internal store data like orders, products, or policies."
    )
    return tool
