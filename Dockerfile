FROM python:3.11-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    TZ=Asia/Dhaka

COPY pyproject.toml requirements.txt README.md ./
COPY src ./src
COPY config ./config
COPY prompts ./prompts

RUN pip install --no-cache-dir -r requirements.txt && pip install --no-cache-dir --no-deps -e .

EXPOSE 8787
CMD ["studentosx", "serve", "--host", "0.0.0.0", "--port", "8787"]
