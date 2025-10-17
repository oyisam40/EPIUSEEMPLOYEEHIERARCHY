# syntax=docker/dockerfile:1

# ---- Build stage ----
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app

# cache maven deps
COPY .mvn/ .mvn
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -q -B -DskipTests dependency:go-offline

# build app
COPY src ./src
RUN ./mvnw -q -B -DskipTests clean package

# ---- Runtime stage ----
FROM eclipse-temurin:21-jre
WORKDIR /app

# run as non-root
RUN groupadd -r spring && useradd -r -g spring spring

# copy fat jar
COPY --from=build /app/target/*.jar /app/app.jar
RUN chown spring:spring /app/app.jar

ENV SPRING_PROFILES_ACTIVE=prod
ENV JAVA_OPTS="-XX:MaxRAMPercentage=75"
ENV PORT=8080
EXPOSE 8080

USER spring:spring
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /app/app.jar"]
