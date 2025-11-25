# -----------------------------
# Build Stage
# -----------------------------
FROM maven:3.8.6-eclipse-temurin-11 AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn package -DskipTests

# -----------------------------
# Runtime Stage
# -----------------------------
FROM eclipse-temurin:11-jre
WORKDIR /app

# Copy the WAR and webapp-runner from build output
COPY --from=build /app/target/dependency/webapp-runner.jar /app/webapp-runner.jar
COPY --from=build /app/target/*.war /app/app.war

EXPOSE 8080

CMD ["java", "-jar", "/app/webapp-runner.jar", "--port", "8088", "/app/app.war"]
