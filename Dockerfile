# Use an official Node.js runtime as a parent image
FROM node:18

# Set the working directory inside the container
WORKDIR /app

# Copy package.json and package-lock.json if they exist
COPY package*.json ./

# Install dependencies
RUN npm install || echo "No package.json found, skipping npm install"

# Copy the rest of your app code
COPY . .

# Expose the port (change 3000 if your server.js uses another)
EXPOSE 3000

# Command to run your app
CMD ["node", "server.js"]
