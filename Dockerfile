FROM nginx:1.28-alpine

# Remove default files
RUN rm -rf /usr/share/nginx/html/*

# Copy site contents
COPY . /usr/share/nginx/html/

# Optional custom nginx configuration
# COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK CMD wget --spider -q http://localhost || exit 1

CMD ["nginx", "-g", "daemon off;"]