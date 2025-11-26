#!/bin/sh
set -e

# Default email if not set
CONTACT_EMAIL="${CONTACT_EMAIL:-kontakt@kretschmer-leander.de}"
ANIM_COLOR="${ANIM_COLOR:-#7c4dff}"
ANIM_SPEED="${ANIM_SPEED:-1}"
export CONTACT_EMAIL ANIM_COLOR ANIM_SPEED

# Substitute environment variables into template
if [ -f /usr/share/nginx/html/index.html.template ]; then
  echo "[entrypoint] Generating index.html using CONTACT_EMAIL='${CONTACT_EMAIL}', ANIM_COLOR='${ANIM_COLOR}', ANIM_SPEED='${ANIM_SPEED}'"
  envsubst '${CONTACT_EMAIL} ${ANIM_COLOR} ${ANIM_SPEED}' < /usr/share/nginx/html/index.html.template > /usr/share/nginx/html/index.html
else
  echo "[entrypoint] Template not found; using existing index.html"
fi

# Start nginx in foreground
exec nginx -g 'daemon off;'