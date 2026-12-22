# Etapa 1: compila o projeto e gera o JAR
FROM eclipse-temurin:21-jdk-alpine AS build
WORKDIR /app

# Dependências em uma camada própria: só são baixadas de novo se o pom.xml mudar
COPY mvnw pom.xml ./
COPY .mvn .mvn
RUN ./mvnw -B -q dependency:go-offline

# Os testes rodam fora daqui (./mvnw test), pois o Testcontainers precisa do Docker
COPY src src
RUN ./mvnw -B -q package -Dmaven.test.skip=true

# Etapa 2: imagem final, só com o JRE e o JAR
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

RUN addgroup -S app && adduser -S app -G app
USER app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
