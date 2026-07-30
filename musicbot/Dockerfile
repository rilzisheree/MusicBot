FROM maven:3.9-eclipse-temurin-17 AS builder

WORKDIR /build

# Copy the source code (assumes this Dockerfile is in the repo root)
COPY . .

# Build the fat JAR, skip tests
RUN mvn -B -DskipTests clean package

# ---- Runtime image ----
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Copy the built JAR from the builder stage
COPY --from=builder /build/target/JMusicBot-Snapshot.jar JMusicBot.jar

COPY start.sh .
RUN chmod +x start.sh

CMD ["./start.sh"]
