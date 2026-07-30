#!/bin/sh
cat > config.txt << EOF
token = ${token}
owner = ${owner}
prefix = ${prefix}
EOF

java -jar JMusicBot.jar
