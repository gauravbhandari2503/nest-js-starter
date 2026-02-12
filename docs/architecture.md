# Architecture Overview

## Modular Design

The application is structured into feature modules:

- **AuthModule**: Handles authentication strategies and guards.
- **UsersModule**: Manages user entities.
- **CoursesModule**: Manages course entities.

## Database

MongoDB is used as the data store, accessed via Mongoose. Schemas are defined in `src/*/schemas/*.schema.ts`.

## Authentication Flow

1. User logs in with credentials.
2. Server verifies credentials and issues a JWT.
3. Client includes JWT in `Authorization` header for protected routes.
4. `JwtStrategy` validates the token and attaches user info to the request.
5. `RolesGuard` checks if the user has the required role (e.g., 'admin').

## Error Handling

Global exception filters and validation pipes are used to ensure consistent error responses.
