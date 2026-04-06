# Chat with Store Analytics

A conversational analytics assistant for an online store, built with Python, Streamlit, and LangChain. Ask questions in plain English — the agent picks the right tool automatically.

## Features

- **SQL queries** — ask about orders, revenue, products, customers, and inventory (read-only)
- **Store knowledge base** — answers about policies, shipping, returns, and FAQs
- **Web search** — looks up competitor data, industry trends, and current events

## Tech Stack

- [Streamlit](https://streamlit.io/) — chat UI
- [LangChain](https://www.langchain.com/) + [LangGraph](https://langchain-ai.github.io/langgraph/) — agent orchestration
- [SQLDatabaseToolkit](https://python.langchain.com/docs/integrations/tools/sql_database/) — MySQL read-only access
- [DuckDuckGo Search](https://pypi.org/project/ddgs/) — free web search, no API key needed
- MySQL — store database

## Project Structure

```
Analytics-agent/
├── app.py                        # Streamlit entry point
├── agent/
│   ├── core.py                   # Agent assembly (LLM + tools + memory)
│   ├── prompts.py                # System prompt and tool routing rules
│   └── tools/
│       ├── sql_tool.py           # MySQL via SQLDatabaseToolkit
│       ├── knowledge_tool.py     # Reads data/store_knowledge.txt
│       └── web_search_tool.py    # DuckDuckGo search
└── data/
    ├── store_knowledge.txt       # Store policies and FAQs
    └── setup_db.sql              # MySQL schema + seed data
```

## Setup

### 1. Clone the repo

```bash
git clone <repo-url>
cd Analytics-agent
```

### 2. Create and activate a virtual environment

```bash
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure environment variables

```bash
cp .env.example .env
```

Edit `.env` with your OpenAI API key and MySQL credentials.

### 5. Set up the database

Run `data/setup_db.sql` in MySQL Workbench (or any MySQL client) to create the `store_db` database, tables, and seed data.

### 6. Run the app

```bash
streamlit run app.py
```

Open [http://localhost:8501](http://localhost:8501) in your browser.

## Example Queries

| Question | Tool used |
|---|---|
| "How many orders were delivered last month?" | SQL |
| "Which product generated the most revenue?" | SQL |
| "What is the return policy?" | Knowledge base |
| "What are the latest trends in consumer electronics?" | Web search |
