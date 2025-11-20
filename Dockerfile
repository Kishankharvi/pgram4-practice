#stage 1 build stage

FROM node:18 AS build 
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

#stage 2 Runtime stage

FROM node:18-slim 
WORKDIR /app
copy --from=build /app /app
EXPOSE 3000
CMD ["node","index.js"]
