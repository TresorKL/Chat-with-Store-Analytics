import os
from langchain.tools import tool

KNOWLEDGE_PATH = os.path.join(
    os.path.dirname(__file__), "../../data/store_knowledge.txt"
)


@tool
def search_store_knowledge(query: str) -> str:
    """
    Use this tool to answer questions about store policies, shipping options,
    return policy, store hours, FAQs, and general store information.
    Do NOT use this for product inventory, pricing, or order data — use the SQL tools for that.
    """
    try:
        with open(KNOWLEDGE_PATH, "r") as f:
            return f.read()
    except FileNotFoundError:
        return "Store knowledge base file not found."
