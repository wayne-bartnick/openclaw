#!/bin/bash

# Start Ollama in the background
ollama serve &

# Wait for server to start
until curl -s http://localhost:11434/api/tags > /dev/null; do
  echo "Waiting for Ollama server..."
  sleep 2
done

# Pull models only if they aren't already present
models=("qwen3:8b", "llama3.1:8b" "deepseek-r1:7b")
for model in "${models[@]}"; do
    if ! ollama list | grep -q "$model"; then
        echo "Pulling $model..."
        ollama pull "$model"
    else
        echo "$model already exists, skipping pull."
    fi
done

# Keep the container alive by waiting on the original process
wait $!
