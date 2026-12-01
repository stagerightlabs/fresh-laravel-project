FROM node:26-alpine

LABEL authors="Ryan Durham <ryan@stagerightlabs.com>"

# Keep this version in step with "packageManager" in package.json
RUN npm install -g pnpm@11.29.0

USER node

WORKDIR /var/www

CMD [ "pnpm", "dev" ]
