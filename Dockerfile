FROM httpd:alpine3.15
ARG domain="{SERVER}"
ARG prefix="http://"
ENV domain=$domain prefix=$prefix
COPY . /usr/local/apache2/htdocs/
CMD sed -i -e "s|{domain}|$domain|" -e "s|{PREFIX}|$prefix|" htdocs/msx/start.json && exec httpd-foreground
