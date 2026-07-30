FROM openjdk:17-jdk-slim

WORKDIR /app

RUN apt-get update && apt-get install -y curl && \
    curl -L https://github.com/jagrosh/MusicBot/releases/latest/download/JMusicBot.jar -o JMusicBot.jar

COPY start.sh .
RUN chmod +x start.sh

CMD ["./start.sh"]
