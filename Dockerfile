# Lightweight Nginx serving the static React page; runtime env substitution for email
FROM nginx:alpine

# Install envsubst for runtime substitution
RUN apk add --no-cache gettext

# Copy template into the default nginx html directory
COPY index.html.template /usr/share/nginx/html/index.html.template

# Copy custom entrypoint to perform env substitution before starting nginx
COPY docker-entrypoint.sh /docker-entrypoint.sh
RUN chmod +x /docker-entrypoint.sh

EXPOSE 80

ENV CONTACT_EMAIL="kontakt@kretschmer-leander.de"
ENV ANIM_COLOR="#7c4dff"
ENV ANIM_SPEED="1"

ENTRYPOINT ["/docker-entrypoint.sh"]