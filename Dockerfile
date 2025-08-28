# --------------------------- Build Stage ---------------------------
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /workspace
COPY . .
RUN mvn clean package -DskipTests

# --------------------------- Runtime Stage ---------------------------
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /workspace/target/ecommerce-backend-*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]