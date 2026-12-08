FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOST=0.0.0.0 \
    PORT=5000

COPY requeriments.txt ./
RUN pip install --no-cache-dir -r requeriments.txt

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]
