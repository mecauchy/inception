FROM debian:bullseye

RUN	apt-get update && apt-get install -y nginx openssl

COPY	./conf/nginx.conf /etc/nginx/nginx.conf

RUN nginx -v

RUN	mkdir -p /etc/nginx/ssl && \
	openssl req -x509 -nodes -days 365 \
	-subj "/C=FR/ST=IDF/L=Paris/0=42/OU=42/CN=mcauchy-.42.fr" \
	-newkey rsa:2048 -keyout /etc/nginx/ssl/inception.key \
	-out /etc/nginx/ssl/inception.crt

RUN mkdir -p /var/run/nginx
#EXPOSE	443

ENTRYPOINT ["nginx", "-g", "daemon off;"]

#CMD	["nginx", "-g", "daemon off;"]
