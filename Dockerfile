FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY build/libs/*.war app.war
ENTRYPOINT ["java", "-Xmx256m", "-XX:TieredStopAtLevel=1", "-jar", "app.war"]
