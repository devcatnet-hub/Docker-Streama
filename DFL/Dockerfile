FROM deathwalker66/zulu-jre8

LABEL Maintainer="CatDEV <dev.catnet@gmail.com>"

### ENV
ENV STREAMA_VER=1.11.0

### COPY
COPY ./PRC/profile /etc/profile
COPY SCP /SCP

### [ RUN ]
### [!]: Replace \ + && with ;\
RUN set -eux ;\  
### Download and Install Streama
	mkdir /opt/Streama ;\
	cd /opt/Streama ;\
    wget https://github.com/streamaserver/streama/releases/download/v$STREAMA_VER/streama-$STREAMA_VER.jar ;\
	mv streama-$STREAMA_VER.jar streama.jar ;\
	chmod +x streama.jar ;\
### Make Streama Folders
	mkdir /opt/Streama/Videos ;\
	chmod -R 777 /opt/Streama/Videos ;\
### Set Scripts Dirs
    chmod -R 777 /COM /SCP ;\
### Clean [!]
    /SCP/clean.sh

### [ EXPOSE ]
EXPOSE 22 8080

### [ ENTRYPOINT ]
ENTRYPOINT ["/usr/bin/dumb-init", "--"]

### [ CMD ]
CMD ["/SCP/entrypoint.sh"]
