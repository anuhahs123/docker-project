
# 1. Base image
FROM python:3.12-slim

# 2. Build-time argument
ARG APP_PORT=8080

# 3. Image metadata
LABEL application="My Docker Application"
LABEL version="1.0"
LABEL maintainer="DevOps Team"

# 4. Maintainer information (deprecated)
MAINTAINER DevOps Team

# 5. Environment variables
ENV APP_ENV=production
ENV PORT=${APP_PORT}

# 6. Set working directory
WORKDIR /app

# 7. Install required system packages and create user
RUN apt-get update && \
    apt-get install -y --no-install-recommends curl && \
    rm -rf /var/lib/apt/lists/* && \
    groupadd --system appgroup && \
    useradd --system --gid appgroup appuser && \
    mkdir -p /app/data && \
    chown -R appuser:appgroup /app

# 8. Copy application file
COPY app.py /app/app.py

# 9. Copy README file
COPY README.txt /app/README.txt

# 10. Add and automatically extract archive
ADD static.tar.gz /app/static/

# 11. Define persistent storage location
VOLUME ["/app/data"]

# 12. Document application port
EXPOSE ${PORT}

# 13. Run application as non-root user
USER appuser

# 14. Define main executable
ENTRYPOINT ["python"]

# 15. Define default command
CMD ["app.py"]

