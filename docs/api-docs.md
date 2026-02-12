# API Documentation

## Authentication

### Register

- **Endpoint**: `POST /auth/register`
- **Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "password123",
    "role": "student" // or "admin"
  }
  ```

### Login

- **Endpoint**: `POST /auth/login`
- **Body**:
  ```json
  {
    "email": "user@example.com",
    "password": "password123"
  }
  ```
- **Response**:
  ```json
  {
    "access_token": "eyJhbGciOiJIUz..."
  }
  ```

### Change Password

- **Endpoint**: `POST /auth/change-password`
- **Headers**: `Authorization: Bearer <token>`
- **Body**:
  ```json
  {
    "oldPassword": "password123",
    "newPassword": "newpassword123"
  }
  ```

## Courses

### Get All Courses

- **Endpoint**: `GET /courses`
- **Access**: Public / Student

### Create Course

- **Endpoint**: `POST /courses`
- **Access**: Admin only
- **Headers**: `Authorization: Bearer <token>`
- **Body**:
  ```json
  {
    "title": "NestJS Fundamentals",
    "description": "Learn the basics...",
    "content": "Course content here..."
  }
  ```

### Update Course

- **Endpoint**: `PUT /courses/:id`
- **Access**: Admin only

### Delete Course

- **Endpoint**: `DELETE /courses/:id`
- **Access**: Admin only
