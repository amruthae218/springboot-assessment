# Spring Boot Webhook Application


## Project Structure

```
webhookapp/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── example/
│       │           └── webhookapp/
│       │               ├── WebhookApp.java
│       │               ├── StartupRunner.java
│       │               └── SqlTestService.java
│       └── resources/
│           ├── application.properties
│           ├── schema.sql
│           └── data.sql
├── pom.xml
├── init.sql
├── run.sh
└── README.md
```

## Features

- **Webhook Generation**: Automatically generates a webhook URL and access token
- **SQL Query Solution**: Implements the solution for Question 2 (counting younger department colleagues)
- **Local Database Testing**: Includes H2 database with sample data for testing SQL queries locally
- **Automatic Submission**: Submits the solution to the test endpoint

## Prerequisites

- Java 17 or higher
- Maven 3.6 or higher

## Database Setup

The application includes an embedded H2 database for local testing:

- **Schema**: `src/main/resources/schema.sql` - Creates EMPLOYEE and DEPARTMENT tables
- **Data**: `src/main/resources/data.sql` - Populates tables with sample data
- **Complete Script**: `init.sql` - Full database initialization script
- **H2 Console**: Available at `http://localhost:8080/h2-console` when running
  - JDBC URL: `jdbc:h2:mem:testdb`
  - Username: `sa`
  - Password: `password`

## Building and Running

### Option 1: Using Maven (Recommended)

1. **Run the application:**
   ```bash
   mvn spring-boot:run
   ```

2. **Build the JAR file:**
   ```bash
   mvn clean package
   ```

3. **Run the JAR file:**
   ```bash
   ./run.sh
   ```
   or manually:
   ```bash
   /opt/homebrew/Cellar/openjdk/24.0.2/libexec/openjdk.jdk/Contents/Home/bin/java -jar target/webhookapp-0.0.1-SNAPSHOT.jar
   ```

### Option 2: Using the provided script

Simply run:
```bash
./run.sh
```

This script will automatically use the correct Java path and run the application.

## How it Works

1. **Startup**: When the application starts, `StartupRunner` automatically executes
2. **Database Initialization**: H2 database is created with sample data from SQL scripts
3. **Local SQL Testing**: The SQL query is tested locally against the sample data
4. **Webhook Generation**: Sends a POST request to generate webhook URL and access token
5. **SQL Solution**: Uses the provided SQL query for Question 2
6. **Submission**: Submits the solution with the access token



