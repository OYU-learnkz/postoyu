FROM postgres:16-alpine

# Переменные окружения для БД (читаются из docker-compose через env_file)
ENV POSTGRES_DB=${POSTGRES_DB}
ENV POSTGRES_USER=${POSTGRES_USER}
ENV POSTGRES_PASSWORD=${POSTGRES_PASSWORD}

# Открываем стандартный порт PostgreSQL внутри контейнера
EXPOSE 5432

# Используем стандартную команду запуска Postgres
CMD ["postgres"]
