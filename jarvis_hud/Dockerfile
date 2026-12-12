FROM alpine:3.20

RUN apk add --no-cache nginx jq

COPY nginx.conf.template /etc/nginx/nginx.conf.template
COPY offline.html /usr/share/nginx/html/offline.html
COPY run.sh /run.sh
RUN chmod +x /run.sh

CMD ["/run.sh"]
