import chainlit as cl
import requests

BACKEND_URL = "http://backend:8000/api/chat"

@cl.on_message
async def main(message: cl.Message):
    payload = {"message": message.content}
    
    try:
        response = requests.post(BACKEND_URL, json=payload, timeout=60)
        if response.status_code == 200:
            bot_response = response.json().get("response")
        else:
            bot_response = f"Erreur du serveur backend (Code {response.status_code})."
    except Exception as e:
        bot_response = f"Impossible de joindre le backend FastAPI : {str(e)}"

    # On renvoie la réponse à l'écran
    await cl.Message(content=bot_response).send()