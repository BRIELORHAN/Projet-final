
#image officielle de base php:8.4-apache
FROM php:8.4-apache
#copie du site dans le conteneur destinataire avec l'image
COPY site/ /var/www/html/
#sur le port 80
EXPOSE 80
