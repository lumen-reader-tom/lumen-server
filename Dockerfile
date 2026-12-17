FROM python:3.12-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends curl unzip ca-certificates && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://lumenread.kdns.fr/assets/servers/lumen-server.zip -o /tmp/lumen-server.zip && unzip -o /tmp/lumen-server.zip -d /app && rm /tmp/lumen-server.zip
RUN find /app -name requirements.txt -exec pip install --no-cache-dir -r {} + || true
ENV PYTHONUNBUFFERED=1
CMD ["sh", "-c", "cd \"$(dirname \"$(find /app -name server.py | head -n 1)\" )\" && exec python server.py"]
