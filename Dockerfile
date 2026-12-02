# The tag MUST match playwright==<version> in requirements.txt
FROM mcr.microsoft.com/playwright/python:v1.64.1-noble

ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    TZ=Asia/Manila

# Tools to watch the browser from your PC (VNC server + web viewer)
RUN apt-get update \
    && apt-get install -y --no-install-recommends x11vnc novnc websockify \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Dependencies first so Docker caches this layer
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Your code (login.py, form1.py, form2.py, form3.py, part_index.py, checklist.py, document.py ...)
COPY . .

# Windows editors can save start.sh with CRLF line endings, which Linux can't run; this fixes that
RUN sed -i 's/\r$//' /app/start.sh && chmod +x /app/start.sh

CMD ["bash", "/app/start.sh"]