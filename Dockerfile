FROM python:3.14-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN find /app -type f -name "*.py" ! -name "manage.py" -exec chmod 644 {} +

EXPOSE 8000

CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]