FROM node:20-alpine

WORKDIR /usr/src/app

# Copiamos solo los archivos de dependencias
COPY products-back/package*.json ./

# Instalamos dependencias dentro de la imagen
RUN npm install

# Comando por defecto: npm run dev
CMD ["npm", "run", "dev"]
