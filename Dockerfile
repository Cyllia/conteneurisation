FROM mongodb/mongodb-community-server:7.0-ubi9

COPY init.js /docker-entrypoint-initdb.d/

USER root
RUN chown -R 999:0 /data/db /docker-entrypoint-initdb.d && chmod -R 775 /data/db /docker-entrypoint-initdb.d

USER 999