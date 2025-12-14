# Use a smaller Node.js base image (slim variant)
FROM node:24-slim

# Set the working directory
WORKDIR /app

# Copy only package.json and package-lock.json (if available) for caching npm install layer
COPY package*.json ./

# Install dependencies
RUN npm install --production --legacy-peer-deps

# Copy the rest of the application files
COPY . .

# Expose the port your app will run on
EXPOSE 3000

# Start the application
CMD ["node", "server.js"]
