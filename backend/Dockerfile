FROM python:3.11-alpine

WORKDIR /app

RUN adduser -D appuser

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN chmod +x wait-for-db.sh

USER appuser

CMD ["sh", "-c", "./wait-for-db.sh && python app.py"]