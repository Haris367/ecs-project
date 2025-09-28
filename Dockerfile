# Use Node.js official image
FROM node:current-alpine3.21

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and install dependencies
COPY package*.json ./
RUN npm install --only=production

# Copy app files
COPY . .

# Expose app port
EXPOSE 3000

# Run app
CMD ["node", "index.js"]

# docker pull node:current-alpine3.21