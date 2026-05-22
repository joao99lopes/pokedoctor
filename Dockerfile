FROM nginx:alpine

# Copy all site files
COPY index.html    /usr/share/nginx/html/index.html
COPY pokedex.json  /usr/share/nginx/html/pokedex.json
COPY assets  /usr/share/nginx/html/assets

# Expose port 8000
EXPOSE 8000

# Custom nginx config to serve on port 8000
RUN printf 'server {\n\
    listen 8000;\n\
    server_name _;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
    location / {\n\
        try_files $uri $uri/ /index.html;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

CMD ["nginx", "-g", "daemon off;"]
