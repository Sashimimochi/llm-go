#!/bin/bash

download_model () {
    wget --no-clobber $1?download=true -O ollama/$2.gguf
}

docker-compose up -d
download_model https://huggingface.co/mmnga/alfredplpl-Llama-3-8B-Instruct-Ja-gguf/resolve/main/alfredplpl-Llama-3-8B-Instruct-Ja-Q5_K_M.gguf llama3-8b-instruct-ja
download_model https://huggingface.co/TheBloke/Llama-2-7B-GGUF/resolve/main/llama-2-7b.Q4_K_M.gguf llama2-GGUF
download_model https://huggingface.co/TheBloke/calm2-7B-chat-GGUF/resolve/main/calm2-7b-chat.Q4_K_M.gguf calm2-7b-chat-GGUF

#docker-compose exec ollama ollama create llma2-GGUF -f Modelfile-llama2
#docker-compose exec ollama ollama pull llama2
docker-compose exec ollama ollama pull microai/calm2-7b-chat
docker-compose exec ollama ollama create calm2-7b-chat-GGUF -f Modelfile-calm2
