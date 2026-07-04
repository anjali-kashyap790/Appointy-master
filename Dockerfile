FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy root package files
COPY package.json package-lock.json* ./

# Copy package files for all sub-projects
COPY backend/package.json backend/
COPY frontend/package.json frontend/
COPY admin/package.json admin/

# Install root dependencies (concurrently)
RUN npm install

# Install dependencies for all sub-projects
RUN npm run install-all

# Copy the rest of the application code
COPY . .

# Expose ports for backend (4000), frontend (5173), and admin (5174)
EXPOSE 4000 5173 5174

# Start the application using the root concurrently script
CMD ["npm", "start"]
