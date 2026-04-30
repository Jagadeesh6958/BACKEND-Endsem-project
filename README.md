# LearnHub Backend

This is the Spring Boot backend for the LearnHub application. 
It provides the REST API for the frontend, specifically managing User profiles right now.

## Prerequisites

1. **Java 17 or higher**: Spring Boot 3 requires Java 17+. Please make sure to install JDK 17 or later, and ensure `java` and `javac` are available in your system path.
2. **MySQL Database**: A running MySQL server.

## Configuration

1. Open `src/main/resources/application.properties`.
2. Update the `spring.datasource.username` and `spring.datasource.password` properties with your MySQL database credentials.
3. Ensure a database named `learnhub_db` exists, or create it in your MySQL server:
   ```sql
   CREATE DATABASE learnhub_db;
   ```

## Running the Application

In your terminal, navigate to the `backend` directory and execute:

```bash
# On Windows
.\mvnw.cmd spring-boot:run

# On Mac/Linux
./mvnw spring-boot:run
```

The server will start on `http://localhost:8080`.

## API Endpoints

- `GET /api/users/{id}`: Retrieves a user profile by ID
- `PUT /api/users/{id}`: Updates a user profile
"# BACKEND-project-Review" 
