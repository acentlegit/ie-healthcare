
from fastapi import FastAPI, WebSocket
from backend.app.routers.intent import router

app = FastAPI(title="Intent Healthcare Platform")
app.include_router(router, prefix="/v1/intent")

@app.websocket("/ws/er")
async def er(ws: WebSocket):
    await ws.accept()
    await ws.send_json({"beds": 10, "icu": 2})
