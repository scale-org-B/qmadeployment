# Use Java 17 (matches your pom.xml)
FROM eclipse-temurin:17-jdk-alpine

# Set working directory inside container
WORKDIR /app

# Copy the JAR file from target folder
COPY target/*.jar app.jar

# Expose port (Render will map it)
EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "app.jar"]