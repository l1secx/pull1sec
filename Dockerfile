# Vercel container service image for Pull1sec.
FROM python:3.12-slim

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_NO_CACHE_DIR=1 \
    PULL1SEC_STATE_DIR=/tmp/pull1sec/state \
    PULL1SEC_DOWNLOAD_DIR=/tmp/pull1sec/downloads

RUN apt-get update \
 && apt-get install -y --no-install-recommends ffmpeg ca-certificates \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY pull1sec ./pull1sec
COPY deploy/vercel-entrypoint.sh /usr/local/bin/vercel-entrypoint.sh
RUN chmod +x /usr/local/bin/vercel-entrypoint.sh

EXPOSE 8000
ENTRYPOINT ["/usr/local/bin/vercel-entrypoint.sh"]
CMD ["sh", "-c", "exec uvicorn pull1sec.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
