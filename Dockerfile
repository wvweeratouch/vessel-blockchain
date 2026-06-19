FROM ghcr.io/foundry-rs/foundry:latest

WORKDIR /app

COPY . .

RUN forge build 2>/dev/null || true

CMD ["bash"]
