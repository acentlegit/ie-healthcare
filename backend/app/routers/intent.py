
from fastapi import APIRouter
router = APIRouter()

@router.post("/execute")
def execute(payload: dict):
    return {"status": "OK", "intent": payload.get("intent")}
