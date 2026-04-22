FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY agent.py .
ENV HUB_URL=http://127.0.0.1:8000
ENV NODE_NAME=node-default
ENV OWNER_ID=default
ENV GPU_TIER=cpu
ENV POLL_INTERVAL=10
CMD ["python", "agent.py"]