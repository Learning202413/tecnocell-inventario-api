# Etapa 1: Construcción
FROM maven:3.9-eclipse-temurin-21-alpine AS builder
WORKDIR /app
COPY pom.xml .
# Descargar dependencias offline para acelerar futuras construcciones
RUN mvn dependency:go-offline -B
COPY src ./src
# Compilar el proyecto saltándose los tests para mayor velocidad
RUN mvn package -DskipTests

# Etapa 2: Imagen final de ejecución
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
