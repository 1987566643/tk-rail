# Xray VLESS+WS node image for Crane Cloud
# Listens on 8080 (the port declared in the Crane Cloud app form);
# Crane Cloud terminates TLS on 443 in front of it.
# Xray is downloaded at build time (no binaries live in this repo).
FROM alpine:3.21

ARG XRAY_VERSION=26.11.9

RUN apk add --no-cache ca-certificates curl unzip \
 && curl -fsSL -o /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip" \
 && unzip -o /tmp/xray.zip -d /tmp/xray \
 && install -m 755 /tmp/xray/xray /usr/local/bin/xray \
 && mkdir -p /usr/local/share/xray \
 && install -m 644 /tmp/xray/geoip.dat /tmp/xray/geosite.dat /usr/local/share/xray/ \
 && rm -rf /tmp/xray /tmp/xray.zip

COPY config.template.json /etc/xray/config.template.json
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
