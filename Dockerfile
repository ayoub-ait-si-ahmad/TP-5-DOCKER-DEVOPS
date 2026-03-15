# TP4 - Dockerfile
# Serves index.html via nginx web server

FROM nginx:latest

# Remove default nginx welcome page
RUN rm -rf /usr/share/nginx/html/*

# Copy our app into nginx's html directory
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start nginx in foreground
CMD ["nginx", "-g", "daemon off;"]
