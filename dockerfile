FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive \
    DISPLAY=:1 \
    RESOLUTION=1280x800x24

RUN apt-get update && apt-get install -y \
    xvfb \
    python3 \
    x11vnc \
    fluxbox \
    firefox-esr \
    wget \
    && rm -rf /var/lib/apt/lists/*

COPY src/* .
RUN chmod +x /start.sh

EXPOSE 6768

CMD ["./start.sh"]
