from fastapi import FastAPI, HTTPException, Request
from fastapi.responses import HTMLResponse
import sqlite3
import os

app = FastAPI(title="Gominus Pizza API")

DB_FILE = "gominus.db"

def init_db():
    """Initializes the SQLite3 database and creates tables if they don't exist."""
    conn = sqlite3.connect(DB_FILE)
    cursor = conn.cursor()
    
    # Create users table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            username TEXT UNIQUE NOT NULL
        )
    ''')
    
    # Create orders table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS orders (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER,
            order_datetime TEXT,
            total REAL,
            FOREIGN KEY(user_id) REFERENCES users(id)
        )
    ''')
    
    # Create order items table
    cursor.execute('''
        CREATE TABLE IF NOT EXISTS order_items (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            order_id INTEGER,
            item_name TEXT,
            size TEXT,
            quantity INTEGER,
            price REAL,
            FOREIGN KEY(order_id) REFERENCES orders(id)
        )
    ''')
    
    conn.commit()
    conn.close()

# Run database initialization
init_db()

@app.get("/", response_class=HTMLResponse)
async def serve_frontend():
    """Serves the main Frontend.html file."""
    file_path = os.path.join(os.path.dirname(__file__), "Frontend.html")
    if os.path.exists(file_path):
        with open(file_path, "r", encoding="utf-8") as f:
            return f.read()
    return HTMLResponse(content="<h1>Frontend.html not found.</h1>", status_code=404)


# --- API ENDPOINT STUBS ---
# These endpoints correspond to the mock API calls we will implement in the next phase!

@app.post("/api/gominus/login")
async def login(request: Request):
    """Stub for handling user login."""
    return {"message": "Login endpoint created but not yet implemented!"}

@app.post("/api/gominus/orders")
async def place_order(request: Request):
    """Stub for handling new orders."""
    return {"message": "Order endpoint created but not yet implemented!"}

@app.get("/api/gominus/orders/{username}")
async def get_orders(username: str):
    """Stub for retrieving a user's order history."""
    return {"orders": [], "message": f"Order history endpoint for {username} not yet implemented!"}


if __name__ == "__main__":
    import uvicorn
    # When run directly, start the Uvicorn server on port 8000
    uvicorn.run("main:app", host="127.0.0.1", port=8000, reload=True)
