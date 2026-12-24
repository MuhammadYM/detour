#!/bin/bash
set -e

echo "🛰️ Detour Dev Setup"

# Python setup
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
pip install langchain-core langchain-openai langgraph

# Frontend setup
cd frontend
npm install
cd ..

# Create .env if missing
if [ ! -f .env ]; then
    cat > .env << EOF
NEMOTRON_BASE_URL=https://api.openai.com/v1
NEMOTRON_API_KEY=sk-your-key-here
NEMOTRON_MODEL=gpt-4o-mini
EOF
    echo "⚠️  Edit .env with your OpenAI API key"
fi

echo "✅ Done! Run commands:"
echo "  Backend:  source .venv/bin/activate && uvicorn api.app:app --reload --port 8000"
echo "  Frontend: cd frontend && npm run dev"
echo "  Agents:   source .venv/bin/activate && python -m agents.run 'Scan for threats' --demo"