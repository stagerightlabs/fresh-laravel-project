FROM node:26-alpine

LABEL authors="Ryan Durham <ryan@stagerightlabs.com>"

# Node 26+ images no longer ship with Yarn
RUN npm install -g yarn@1.22.22

USER node

WORKDIR /var/www

CMD [ "yarn", "dev" ]
