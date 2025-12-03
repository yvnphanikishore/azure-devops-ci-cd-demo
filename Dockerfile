# Stage 1: Use a reliable Node.js LTS base image (Alpine is smaller)
FROM node:20-alpine AS final

# Set the working directory inside the container
WORKDIR /usr/src/app

# Copy the dependency definitions (package.json and package-lock.json)
# This step is placed early to leverage Docker layer caching.
COPY package*.json ./

# Install application dependencies
# We use 'npm ci' for clean, fast, and repeatable installs, and '--omit=dev' 
# to keep the final image small by excluding development dependencies.
RUN npm ci --omit=dev

# Copy the rest of the application source code
COPY . .

# Expose the port the app runs on (Azure App Service often defaults to 8080 for containers)
EXPOSE 8080

# Define the command to run the application when the container starts
CMD [ "npm", "start" ]