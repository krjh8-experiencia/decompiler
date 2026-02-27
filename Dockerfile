FROM node:18

# instalar Java para ejecutar CFR
RUN apt-get update && apt-get install -y default-jre

# crear directorio de la app
WORKDIR /app

# copiar archivos
COPY package*.json ./

# instalar dependencias
RUN npm install

# copiar todo el proyecto
COPY . .

# crear carpetas necesarias
RUN mkdir uploads output

# puerto que usa la app
EXPOSE 3000

# iniciar servidor
CMD ["node", "app.js"]
