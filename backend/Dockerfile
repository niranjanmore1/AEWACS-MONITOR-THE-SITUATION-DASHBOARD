# Build stage
FROM golang:1.25-alpine AS builder
WORKDIR /app

# Install git/ca-certificates in case modules need them
RUN apk add --no-cache git ca-certificates

# Copy go.mod / go.sum and download deps
COPY backend/go.mod backend/go.sum ./
RUN go mod download

# Copy backend source code
COPY backend/ ./

# Build the main server binary (adjust ./cmd/... if your main package is in a subfolder)
RUN CGO_ENABLED=0 GOOS=linux go build -o /app/server ./cmd/api

# Runtime stage
FROM alpine:3.21
WORKDIR /app
RUN apk add --no-cache ca-certificates tzdata

COPY --from=builder /app/server /app/server
COPY --from=builder /app/config.yaml /app/config.yaml
COPY --from=builder /app/migrations /app/migrations

# Render sets PORT automatically
EXPOSE 8080
CMD ["/app/server"]
