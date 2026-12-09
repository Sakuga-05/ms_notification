FROM python:3.12-slim
WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
COPY requeriments.txt ./
RUN pip install --no-cache-dir -r requeriments.txt
COPY app.py ./
RUN mkdir -p credentials
EXPOSE 5000
CMD ["python", "app.py"]
