import random
import streamlit as st
from langchain_core.language_models.chat_models import BaseChatModel
from langchain_core.messages import AIMessage, HumanMessage, SystemMessage

from querymaker.agent import ask,create_history
from querymaker.model import create_llm
from querymaker.tools import get_available_tools, with_psql_cursor

LOADING_MESSAGES = [
    "Analyzing the database schema...",
    "Formulating the optimal SQL query...",
    "Consulting the oracle of SQL wisdom...",
    "Summoning the SQL spirits...",
    "Deciphering the database hieroglyphs...",
    "Engaging in a deep SQL meditation..."
]

@st.cache_resource(show_spinner=False)
def get_llm() -> BaseChatModel:
    llm = create_llm("qwen2.5:7b")
    llm = llm.bind_tools(get_available_tools())
    return llm

st.set_page_config(
    page_title="Text-to-SQL Agent",
    layout="centered",
    initial_sidebar_state="collapsed",
    page_icon='🤖')

st.header("Text-to-SQL Agent")
st.subheader("Transform natural language queries into SQL with ease!")

with st.sidebar:
    st.write("Database Information")
    with with_psql_cursor() as cur:
        cur.execute("""
            SELECT table_name
            FROM information_schema.tables
            WHERE table_schema = 'public'
            AND table_type = 'BASE TABLE';
        """)
        tables = [row[0] for row in cur.fetchall()]
        for table in tables:
            cur.execute(f'SELECT count(*) FROM {table};')
            count = cur.fetchone()[0]
            st.write(f"- **{table}**: {count} rows")

if "messages" not in st.session_state:
    st.session_state.messages = create_history()

for message  in st.session_state.messages:
    if type(message)==SystemMessage:
        continue
    is_user = type(message) is HumanMessage
    avatar="🧑‍💻" if is_user else "🤖"
    with st.chat_message("user" if is_user else "ai", avatar=avatar):
        st.markdown(message.content)

if prompt := st.chat_input("Ask a question about the database..."):
    with st.chat_message("user", avatar="🧑‍💻"):
        st.session_state.messages.append(HumanMessage(content=prompt))
        st.markdown(prompt)

    with st.chat_message("assistant", avatar="🤖"):
        message_placeholder = st.empty()
        message_placeholder.status(random.choice(LOADING_MESSAGES),state="running")
        response = ask(prompt, st.session_state.messages, get_llm())
        message_placeholder.markdown(response)
        st.session_state.messages.append(AIMessage(content=response))