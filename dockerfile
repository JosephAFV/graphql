FROM node:22-alpine

WORKDIR /app

# Copia primero package.json y lockfile para aprovechar la caché de capas
COPY package*.json ./

# Instala solo dependencias de producción
RUN npm ci --omit=dev

# Copia el resto del código de la aplicación
COPY index.js ./

EXPOSE 4000

CMD ["npm", "start"]