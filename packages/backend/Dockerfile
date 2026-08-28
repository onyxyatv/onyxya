FROM node:22-alpine AS build

WORKDIR /home/onyxya/

COPY --chown=node:node ./package.json ./package-lock.json ./
RUN mkdir /home/onyxya/packages

COPY --chown=node:node ./packages/backend /home/onyxya/packages/backend
COPY --chown=node:node ./packages/common /home/onyxya/packages/common
COPY --chown=node:node ./packages/frontend/package.json /home/onyxya/packages/frontend/package.json

RUN chown -R node:node /home/onyxya

USER node

RUN npm ci -w @onyxyatv/backend -w @onyxyatv/common --include-workspace-root

RUN cd /home/onyxya/packages/backend && npm run build

FROM node:22-alpine AS production

USER node
WORKDIR /home/onyxya/backend

COPY --from=build /home/onyxya/packages/backend/dist ./dist
COPY --from=build /home/onyxya/node_modules ./node_modules

RUN apk update && apk add --no-cache ffmpeg

RUN mkdir -p /home/onyxya/media/output

EXPOSE 3000

CMD ["node", "dist/backend/src/main"]