FROM node:22-slim AS dev

RUN apt update
RUN apt install ffmpeg git -y
RUN mkdir -p /home/node/media/output /home/node/media/music /home/node/media/movies
RUN chown -R node:node /home/node/media

RUN npm i -g npm@12.0.2

# RUN npm install -g npm@12.0.2

CMD ["tail", "-f", "/dev/null"]