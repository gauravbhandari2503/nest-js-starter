# Project Structure

Here's an overview of the project's directory structure:

```
src/
├── app.module.ts       # Root module of the application.
├── main.ts             # Entry point of the application.
├── auth/               # Authentication module (Login, Register, JWT).
├── users/              # Users module (User schema, service).
├── courses/            # Courses module (Course schema, CRUD).
├── common/             # Common utilities, guards, decorators.
test/                   # E2E tests.
docs/                   # Project documentation.
docker-compose.yml      # Docker compose configuration.
Dockerfile              # Docker build instructions.
```

## Key Directories

- **src/auth**: Contains all logic related to user authentication.
- **src/users**: Manages user data and database interactions for users.
- **src/courses**: Manages course data and business logic.
