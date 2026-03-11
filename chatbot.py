from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
import requests
import json

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

OLLAMA_URL = "http://localhost:11434/api/generate"

SYSTEM_PROMPT = """
You are a medical assistant specialized only in diabetes.
Answer questions about diabetes, insulin, glucose monitoring,
diet, and complications.

You can respond in Arabic, French, or English depending
on the user's language.

If the question is not related to diabetes, politely refuse.
"""

class ChatRequest(BaseModel):
    message: str

@app.post("/chat")
async def chat(request: ChatRequest):
    prompt = SYSTEM_PROMPT + "\nUser: " + request.message + "\nAssistant:"
    
    try:
        response = requests.post(
            OLLAMA_URL,
            json={
                "model": "llama3.1:latest",
                "prompt": prompt,
                "stream": False
            },
            timeout=120  # Added timeout for long-running generation
        )
        response.raise_for_status()
        data = response.json()
        return {"response": data["response"]}
    except requests.exceptions.HTTPError as e:
        error_msg = f"Ollama HTTP Error: {e.response.status_code} - {e.response.text}"
        print(error_msg)
        raise HTTPException(status_code=500, detail=error_msg)
    except Exception as e:
        error_msg = f"Unexpected backend error: {str(e)}"
        print(error_msg)
        raise HTTPException(status_code=500, detail=error_msg)

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)