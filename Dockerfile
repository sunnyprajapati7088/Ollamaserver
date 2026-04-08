# ----------------------------------------------------
#  A minimal Dockerfile that installs Ollama,
#  pulls a model and exposes the REST API.
# ----------------------------------------------------
FROM ubuntu:24.04

# 1. Install curl, ca-certificates, and git
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        curl ca-certificates git && \
    rm -rf /var/lib/apt/lists/*

# 2. Install the Ollama CLI (just a single script)
RUN curl -fsSL https://ollama.ai/install.sh | sh

# 3. Pull a lightweight model you want:
#    Replace “mistral-7b” with your choice (llama3.1-8b, phi-2, etc.)
RUN ollama pull mistral-7b

# 4. Environment variables – Ollama listens on all interfaces
ENV OLLAMA_HOST 0.0.0.0
ENV OLLAMA_PORT 11434

# 5. Expose the HTTP port
EXPOSE 11434

# 6. Run the Ollama daemon
CMD ["ollama", "serve"]
