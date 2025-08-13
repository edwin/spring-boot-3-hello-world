FROM gcr.io/distroless/java21:latest

WORKDIR /app

COPY target/*.jar app.jar

EXPOSE 8080

USER nonroot:nonroot

ENTRYPOINT ["java", "-jar", "app.jar"]