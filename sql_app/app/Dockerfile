FROM python:3.11-slim

WORKDIR /app

# Установка системных зависимостей для mariadb python-driver
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       libmariadb3 \
       libmariadb-dev \
       gcc \
    && rm -rf /var/lib/apt/lists/*

# Установка Python-зависимостей
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копирование кода приложения
COPY . .

# Запуск приложения
CMD ["python", "visualization.py"]
