FROM docker.io/alpine:3.22.1
LABEL maintainer="Patrick Fournier p_fournier@hushmail.com"

RUN apk add --no-cache postgresql17-client aws-cli tzdata

ARG user="backup"
ARG uid=1000

RUN adduser --uid $uid --disabled-password $user && passwd -d $user

USER $user
