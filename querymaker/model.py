from langchain_core.language_models.chat_models import BaseChatModel
from langchain_ollama import ChatOllama
from langchain_ollama import OllamaLLM

def create_llm(model_name: str) -> BaseChatModel:
    return ChatOllama(model=model_name, temperature=0.0, num_ctx=2048, keep_alive="1h",verbose=False)