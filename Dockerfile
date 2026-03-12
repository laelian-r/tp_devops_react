FROM node:20-alpine

WORKDIR /app

COPY package.json package-lock.json /app/

RUN npm ci

COPY . .

RUN npm run build

EXPOSE 3005

CMD ["npm", "run", "start"]