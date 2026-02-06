# syntax=docker/dockerfile:1
# Service: recommendations-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:21 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:21.0.4-alpine3.20
WORKDIR /opt/app
COPY --from=build /src/target/recommendations-service.jar /opt/app/recommendations-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/recommendations-service.jar"]
