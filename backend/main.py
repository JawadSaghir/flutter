from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Optional
import uvicorn
import asyncio
import logging

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

app = FastAPI(
    title="AI Chatbot Backend",
    description="Backend API for AI Chatbot application",
    version="1.0.0"
)

# Define request/response models
class MessageRequest(BaseModel):
    message: str
    user_id: Optional[str] = None

class MessageResponse(BaseModel):
    response: str
    message_id: str
    timestamp: str

# Simple in-memory storage for demonstration
# In production, you would use a proper database
chat_history = {}

def generate_ai_response(user_message: str) -> str:
    """
    Generate AI response based on user message.
    This is a simple implementation - in production you would integrate 
    with an actual AI service like OpenAI, Google AI, etc.
    """
    lower_message = user_message.lower()
    
    if 'hello' in lower_message or 'hi' in lower_message or 'hey' in lower_message:
        return "Hello there! 👋 How can I assist you today?"
    elif 'thank' in lower_message:
        return "You're welcome! 😊 Is there anything else I can help with?"
    elif 'help' in lower_message:
        return "I'm here to help! 🤝 You can ask me anything and I'll do my best to assist you."
    elif 'name' in lower_message:
        return "I'm your AI assistant. You can call me whatever you like! 😄"
    elif 'weather' in lower_message:
        return "I don't have real-time weather information, but I'd suggest checking a weather app for accurate details. ☀️"
    elif 'time' in lower_message:
        import datetime
        current_time = datetime.datetime.now().strftime("%H:%M")
        return f"The current time is {current_time} 🕐"
    elif 'joke' in lower_message:
        return "Why don't scientists trust atoms? Because they make up everything! 😂"
    elif 'goodbye' in lower_message or 'bye' in lower_message:
        return "Goodbye! Feel free to come back if you have more questions. 👋"
    else:
        return f"I understand you're saying: \"{user_message}\". This is a simulated response from your AI assistant. In a real application, this would connect to an AI service like OpenAI's API."

@app.post("/chat", response_model=MessageResponse)
async def chat_endpoint(request: MessageRequest):
    """
    Main chat endpoint that receives user messages and returns AI responses
    """
    try:
        logger.info(f"Received message from user: {request.message}")
        
        # Generate AI response
        ai_response = generate_ai_response(request.message)
        
        # Create response object
        from datetime import datetime
        response_obj = MessageResponse(
            response=ai_response,
            message_id=f"msg_{datetime.now().strftime('%Y%m%d_%H%M%S_%f')}",
            timestamp=datetime.now().isoformat()
        )
        
        # Store in chat history (for demonstration purposes)
        if request.user_id:
            if request.user_id not in chat_history:
                chat_history[request.user_id] = []
            chat_history[request.user_id].append({
                "user_message": request.message,
                "ai_response": ai_response,
                "timestamp": response_obj.timestamp
            })
        
        logger.info(f"Sending response: {ai_response}")
        return response_obj
        
    except Exception as e:
        logger.error(f"Error processing message: {str(e)}")
        raise HTTPException(status_code=500, detail="Internal server error")

@app.get("/health")
async def health_check():
    """
    Health check endpoint
    """
    return {"status": "ok", "message": "AI Chatbot Backend is running"}

@app.get("/")
async def root():
    """
    Root endpoint with API information
    """
    return {
        "message": "Welcome to AI Chatbot Backend API",
        "docs": "/docs",
        "health": "/health"
    }

if __name__ == "__main__":
    uvicorn.run(app, host="127.0.0.1", port=8000, reload=True)