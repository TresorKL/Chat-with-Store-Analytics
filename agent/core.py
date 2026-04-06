import os
from langchain_openai import ChatOpenAI
from langgraph.prebuilt import create_react_agent
from langgraph.checkpoint.memory import MemorySaver
from dotenv import load_dotenv

from agent.tools import get_all_tools
from agent.prompts import SYSTEM_PROMPT

load_dotenv()


def build_agent():
    model_name = os.getenv("LLM_MODEL", "gpt-4.1-mini").replace("openai:", "")

    llm = ChatOpenAI(model=model_name, temperature=0)

    tools = get_all_tools()

    checkpointer = MemorySaver()

    agent = create_react_agent(
        model=llm,
        tools=tools,
        prompt=SYSTEM_PROMPT,
        checkpointer=checkpointer,
    )

    return agent
