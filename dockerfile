# Указание базового образа
FROM ubuntu:20.04

# Установка метаданных
LABEL maintainer="user@example.com"

# Установка рабочей директории
WORKDIR /app

# Копирование файлов
COPY . .

# Установка зависимостей
RUN apt-get update && apt-get install -y python3

# Определение портов
EXPOSE 8080

# Переменные окружения
ENV NODE_ENV=production

# Команда запуска
CMD ["python3", "app.py"]