from fastapi import FastAPI
from pydantic import BaseModel
import ollama
from ollama import Client
import os

app = FastAPI()

OLLAMA_URL = "http://ollama:11434"
OLLAMA_MODEL = 'mistral:7b'
ollama_client = Client(host=OLLAMA_URL)

class Payload(BaseModel):
    message: str

@app.post("/api/chat")
def main(content: Payload):
    


    prompt = f"""Tu es un assistant personnel français.
    Réponds uniquement en te basant sur le contexte ci-dessous.
    Si la réponse n'est pas dans le contexte, dis-le clairement.
    Tu pourras gérer les mails, les rendez-vous, faire un récap des news,
    des sorties cinéma et d'autres choses à venir.

    QUESTION :
    {content.message}

    RÉPONSE :"""

    response = ollama_client.chat(
      model=OLLAMA_MODEL,
      messages=[{'role': 'user', 'content': f'{prompt}'}],
      stream=False,
    )
    print('Answer:\n', response.message.content)
    
    return {"response": response.message.content, "status_code": 200}
	
