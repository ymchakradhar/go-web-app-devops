# Build stage
FROM golang:1.22 AS builder

WORKDIR /app
COPY . .

RUN go mod tidy

# IMPORTANT FIX (disable CGO)
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o app .

# Run stage
FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/app .
COPY --from=builder /app/static ./static

EXPOSE 8080

CMD ["./app"]