# TEST ONLY: Intentionally outdated base image with known CRITICAL/HIGH CVEs
FROM alpine:3.14.0

RUN apk add --no-cache curl=7.77.0-r1 || apk add --no-cache curl

CMD ["sh", "-c", "echo 'Testing Trivy vulnerability scan'"]
