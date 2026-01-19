FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    make \
    m4 \
    bash \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

COPY . .

# CMD ["./entrypoint.sh"]