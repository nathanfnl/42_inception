FROM alpine:3.22.4

RUN apk update && apk upgrade
RUN apk add --no-cache curl

RUN curl -L --max-time 3000 -o portainer.tar.gz \
    https://github.com/portainer/portainer/releases/download/2.39.3/portainer-2.39.3-linux-amd64.tar.gz && \
    tar -xzf portainer.tar.gz -C / && \
    rm portainer.tar.gz

EXPOSE 9000

CMD ["/portainer/portainer", "--trusted-origins", "portainer.nfenollo.42.fr"]
