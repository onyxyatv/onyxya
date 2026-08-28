FROM node:22-alpine as build

WORKDIR /build
COPY --chown=node:node ./package.json /build/package.json
COPY --chown=node:node ./package-lock.json /build/package-lock.json
RUN mkdir /build/packages

RUN chown -R node:node /build

COPY --chown=node:node ./packages/frontend /build/packages/frontend
COPY --chown=node:node ./packages/common /build/packages/common
COPY --chown=node:node ./packages/backend/package.json /build/packages/backend/package.json

RUN npm ci -w @onyxyatv/frontend -w @onyxyatv/common --include-workspace-root

RUN cd /build/packages/frontend && npm run build

FROM nginx:alpine

COPY --from=build /build/packages/frontend/dist /usr/share/nginx/html

COPY ./packages/frontend/nginx.conf /etc/nginx/nginx.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
