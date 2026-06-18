FROM alpine:3.22.4

RUN apk update && apk upgrade && apk add --no-cache hugo git

COPY conf/site /site

RUN git clone https://github.com/janraasch/hugo-bearblog.git /site/themes/hugo-bearblog

RUN hugo --source /site --destination /var/www/static

EXPOSE 1313

CMD ["hugo", "server", "--source", "/site", "--bind", "0.0.0.0", "port", "1313", "appendPort=false"]