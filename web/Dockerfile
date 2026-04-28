# Basado en imagen ligera Alpine
FROM nginx:alpine

# Eliminar firmas del servidor (server tokens)
RUN sed -i 's/http {/http {\n    server_tokens off;/g' /etc/nginx/nginx.conf

# Copiamos nuestra página web personalizada al contenedor
COPY index.html /usr/share/nginx/html/index.html

# Ajustar permisos para ejecutar con usuario no administrativo
RUN touch /var/run/nginx.pid && \
    chown -R nginx:nginx /var/run/nginx.pid /usr/share/nginx/html /var/cache/nginx /var/log/nginx /etc/nginx/conf.d

# Cambiamos al usuario no administrativo
USER nginx

EXPOSE 80