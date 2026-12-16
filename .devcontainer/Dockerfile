# Service: recommendations-service
# Owner: team-growth
# Base image updates are tracked in the platform changelog
FROM eclipse-temurin:21.0.13.1_2-jdk-noble
LABEL org.opencontainers.image.title="recommendations-service-dev"
ENV JAVA_TOOL_OPTIONS="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
ENV SPRING_PROFILES_ACTIVE=local
WORKDIR /workspace
COPY . /workspace
RUN mkdir -p /workspace/.m2
EXPOSE 8080 5005
CMD ["sh","-c","./mvnw spring-boot:run"]
