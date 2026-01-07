import random
import os
from flask import Flask, jsonify

app = Flask(__name__)

# Collection of inspirational quotes
quotes = [
    {
        "id": 1,
        "text": "The only way to do great work is to love what you do.",
        "author": "Steve Jobs"
    },
    {
        "id": 2,
        "text": "Innovation distinguishes between a leader and a follower.",
        "author": "Steve Jobs"
    },
    {
        "id": 3,
        "text": "Stay hungry, stay foolish.",
        "author": "Steve Jobs"
    },
    {
        "id": 4,
        "text": "The best time to plant a tree was 20 years ago. The second best time is now.",
        "author": "Chinese Proverb"
    },
    {
        "id": 5,
        "text": "It does not matter how slowly you go as long as you do not stop.",
        "author": "Confucius"
    },
    {
        "id": 6,
        "text": "Everything you've ever wanted is on the other side of fear.",
        "author": "George Addair"
    },
    {
        "id": 7,
        "text": "Success is not final, failure is not fatal: it is the courage to continue that counts.",
        "author": "Winston Churchill"
    },
    {
        "id": 8,
        "text": "Believe you can and you're halfway there.",
        "author": "Theodore Roosevelt"
    },
    {
        "id": 9,
        "text": "The only impossible journey is the one you never begin.",
        "author": "Tony Robbins"
    },
    {
        "id": 10,
        "text": "Act as if what you do makes a difference. It does.",
        "author": "William James"
    }
]


@app.route('/')
def home():
    """Welcome endpoint"""
    return jsonify({
        "message": "Welcome to Quote API",
        "version": "1.0.0",
        "endpoints": {
            "health": "GET /health",
            "randomQuote": "GET /quote",
            "allQuotes": "GET /quotes",
            "quoteById": "GET /quotes/<id>"
        }
    })


@app.route('/health')
def health():
    """Health check endpoint"""
    return jsonify({
        "status": "healthy",
        "service": "quote-api",
        "version": "1.0.0"
    })


@app.route('/quote')
def random_quote():
    """Get a random quote"""
    quote = random.choice(quotes)
    return jsonify(quote)


@app.route('/quotes')
def all_quotes():
    """Get all quotes"""
    return jsonify({
        "count": len(quotes),
        "quotes": quotes
    })


@app.route('/quotes/<int:quote_id>')
def get_quote(quote_id):
    """Get a specific quote by ID"""
    quote = next((q for q in quotes if q["id"] == quote_id), None)
    if quote is None:
        return jsonify({"error": "Quote not found"}), 404
    return jsonify(quote)


if __name__ == '__main__':
    port = int(os.environ.get('PORT', 5000))
    print(f"🎯 Quote API running on http://localhost:{port}")
    print(f"💚 Health check: http://localhost:{port}/health")
    app.run(host='0.0.0.0', port=port, debug=False)
