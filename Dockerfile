FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    chromium \
    xvfb \
    x11vnc \
    novnc \
    websockify \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -m -u 1000 -s /bin/bash browser

USER browser
WORKDIR /home/browser

ENV DISPLAY=:99
ENV RESOLUTION=1280x720x24

COPY --chown=browser:browser entrypoint.sh /home/browser/entrypoint.sh
RUN chmod +x /home/browser/entrypoint.sh

EXPOSE 6080

ENTRYPOINT ["/home/browser/entrypoint.sh"]
