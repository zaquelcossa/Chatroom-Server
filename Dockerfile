# Build stage
FROM rust:slim AS builder

WORKDIR /app

COPY . .

RUN cargo build --release --bin Chatroom-Server

# Runtime stage
FROM debian:bookworm-slim

COPY --from=builder /app/target/release/Chatroom-Server /usr/local/bin/chatroom

EXPOSE 3500

CMD ["chatroom"]