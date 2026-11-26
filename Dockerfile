FROM nginx AS production-stage


RUN apt-get update && apt-get install -y npm
COPY ./backend /code/
WORKDIR /code
RUN chmod 775 package.json

RUN npm cache clean --force
RUN npm cache verify
RUN npm uninstall @sequelize/cli
RUN npm uninstall -g @sequelize/cli
RUN npm install

CMD node ./db/initDb.js; node api.js