import streamlit as st
from dotenv import load_dotenv

load_dotenv()

st.set_page_config(page_title="Store Analytics Chat", page_icon="🛒", layout="centered")
st.title("Store Analytics Chat")
st.caption("Ask about orders, products, customers, store policies, or market trends.")

# Build agent once per browser session
if "agent" not in st.session_state:
    with st.spinner("Loading agent..."):
        from agent.core import build_agent
        st.session_state.agent = build_agent()

if "messages" not in st.session_state:
    st.session_state.messages = []

# Render chat history
for msg in st.session_state.messages:
    with st.chat_message(msg["role"]):
        st.markdown(msg["content"])

# Handle new user input
if prompt := st.chat_input("Ask me anything about the store..."):
    st.session_state.messages.append({"role": "user", "content": prompt})
    with st.chat_message("user"):
        st.markdown(prompt)

    with st.chat_message("assistant"):
        with st.spinner("Thinking..."):
            result = st.session_state.agent.invoke(
                {"messages": [{"role": "user", "content": prompt}]},
                config={"configurable": {"thread_id": "main"}},
            )
            response = result["messages"][-1].content

        st.markdown(response)

    st.session_state.messages.append({"role": "assistant", "content": response})
