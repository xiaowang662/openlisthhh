FROM alpine:latest

RUN apk add --no-cache curl

WORKDIR /app

RUN curl -L -o openlist https://github.com/OpenListTeam/OpenList/releases/latest/download/openlist-linux-amd64 \
    && chmod +x openlist

EXPOSE 8080

CMD ["./openlist", "server", "--host", "0.0.0.0", "--port", "8080"]
