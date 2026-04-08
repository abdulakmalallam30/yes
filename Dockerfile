FROM nginx:alpine

# Copy all website files to nginx
COPY love_for_your_lover/ /usr/share/nginx/html/

# Create nginx config to serve index.html for all routes
RUN echo 'server { \
    listen 10000; \
    server_name _; \
    root /usr/share/nginx/html; \
    index index.html; \
    location / { \
        try_files $uri /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 10000

CMD ["nginx", "-g", "daemon off;"]
