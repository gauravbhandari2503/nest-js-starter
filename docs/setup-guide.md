# Setup Guide

## Prerequisites

- Docker and Docker Compose installed.
- Node.js (optional, if running locally without Docker).

## Running with Docker

1. Clone the repository.
2. Run the following command to start the application and database:
   ```bash
   docker compose up --build
   ```
3. The API will be available at `http://localhost:3000`.

## Running Locally

1. Install dependencies:
   ```bash
   npm install
   ```
2. Start MongoDB locally or use a cloud instance.
3. Configure environment variables in `.env` (copy from `.env.example`).
4. Run the application:
   ```bash
   npm run start:dev
   ```

## Environment Variables

- `MONGO_URI`: Connection string for MongoDB.
- `JWT_SECRET`: Secret key for signing JWT tokens.
