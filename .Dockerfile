FROM node:20.19-alpine

WORKDIR /app

COPY /dist ./dist
COPY package.json .

RUN yarn install

EXPOSE 80

CMD ["serve", "-s", "dist", "-l", "80"]
