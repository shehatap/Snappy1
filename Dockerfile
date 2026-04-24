FROM node:20-slim

# Install Python, pip, and PDF rendering deps
RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-venv \
    poppler-utils \
    libglib2.0-0 libsm6 libxrender1 libxext6 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python deps
COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt --break-system-packages

# Install Node deps
COPY package*.json ./
RUN npm ci

# Copy all source
COPY . .

# Build frontend + backend
RUN npm run build

# Expose port
EXPOSE 5000

ENV NODE_ENV=production
ENV PYTHON_CMD=python3

CMD ["node", "dist/index.cjs"]
