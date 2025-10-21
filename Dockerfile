# Imagen base mínima de Docker Compose
FROM docker/compose:1.29.2

# Copia tu archivo docker-compose.yml al contenedor
COPY docker-compose.yml /app/docker-compose.yml

# Define el directorio de trabajo
WORKDIR /app

# Ejecuta docker-compose al iniciar
CMD ["docker-compose", "up"]
