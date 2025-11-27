FROM nginx:stable

# Supprimer la config Nginx par défaut
RUN rm /etc/nginx/conf.d/default.conf

# Copier notre config personnalisée
COPY default.conf /etc/nginx/conf.d/

# Copier notre page dans le container
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
