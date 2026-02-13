## Проект `dockeroyu` — PostgreSQL в Docker

Этот проект поднимает контейнер с PostgreSQL с помощью Docker и `docker-compose`.

### Файлы проекта

- `Dockerfile` — образ на основе `postgres:16-alpine`.
- `.env` — настройки порта, БД, пользователя и пароля, а также дополнительные `ACCESS_KEY` и `SECRET_KEY`.
- `docker-compose.yml` — конфигурация сервиса PostgreSQL для деплоя.

### Настройка

Отредактируйте значения в `.env`, если нужно:

- `POSTGRES_PORT` — внешний порт на хосте (по умолчанию `5433`).
- `POSTGRES_DB` — имя базы данных.
- `POSTGRES_USER` — пользователь БД.
- `POSTGRES_PASSWORD` — пароль пользователя.
- `ACCESS_KEY` и `SECRET_KEY` — дополнительные ключи, которые вы можете использовать в своих сервисах.

### Запуск (деплой локально / на сервере)

1. Перейдите в папку проекта:
   ```bash
   cd dockeroyu
   ```
2. Соберите образ и поднимите контейнер в фоне:
   ```bash
   docker-compose up -d --build
   ```
3. Подключение к базе:
   - Хост: `localhost` (или IP/домен сервера)
   - Порт: значение из `POSTGRES_PORT` (по умолчанию `5433`)
   - БД: `POSTGRES_DB`
   - Пользователь: `POSTGRES_USER`
   - Пароль: `POSTGRES_PASSWORD`

Чтобы остановить контейнер:

```bash
docker-compose down
```

