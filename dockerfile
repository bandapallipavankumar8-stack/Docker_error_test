# Use an up-to-date, minimal base image
FROM alpine:3.20

# Upgrade all installed OS packages to get the latest security patches
RUN apk update && apk upgrade --no-cache

# Create a non-root user and group (passes Dockerfile config security scans too)
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Switch to the non-root user
USER appuser

CMD ["sh", "-c", "echo 'Container is running securely'"]
