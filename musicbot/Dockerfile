FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# Download the latest pre-built JMusicBot JAR from GitHub Releases
RUN apt-get update && apt-get install -y curl && \
    curl -L \
    $(curl -s https://api.github.com/repos/jagrosh/MusicBot/releases/latest \
      | grep "browser_download_url.*JMusicBot.*jar" \
      | cut -d '"' -f 4) \
    -o JMusicBot.jar

COPY start.sh .
RUN chmod +x start.sh

CMD ["./start.sh"]
