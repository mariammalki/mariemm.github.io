# Utiliser l'image officielle Nginx légère
FROM nginx:alpine
# Supprimer la page par défaut de Nginx
RUN rm -rf /usr/share/nginx/html/*

# Copier ton CV  dans le dossier web de Nginx
COPY . /usr/share/nginx/html

# Exposer le port 80 (port par défaut Nginx)
EXPOSE 80

# Démarrer Nginx
CMD ["nginx", "-g", "daemon off;"]