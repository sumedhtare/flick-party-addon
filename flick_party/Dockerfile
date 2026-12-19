ARG BUILD_FROM
FROM ${BUILD_FROM}

ENV LANG=C.UTF-8

# jq is used by run.sh to read the add-on options
RUN apk add --no-cache jq

WORKDIR /app

# Install only runtime deps (the server uses `ws`); web is prebuilt into ./public
COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY server.mjs ./server.mjs
COPY public ./public
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
