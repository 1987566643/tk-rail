#!/bin/sh
# Entrypoint: render the Xray config from the template using the UUID
# passed in as an environment variable, then start Xray.
# Xray itself does not expand env vars in JSON configs, so we do it here.
set -eu

if [ -z "${UUID:-}" ]; then
  echo "error: UUID environment variable is not set" >&2
  exit 1
fi

# UUID contains only hex digits and hyphens, safe for sed substitution.
sed "s/\${UUID}/$UUID/g" /etc/xray/config.template.json > /etc/xray/config.json

exec /usr/local/bin/xray run -config /etc/xray/config.json
