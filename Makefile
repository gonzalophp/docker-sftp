DOCKER_REGISTRY=gonzalophp
container=docker-sftp
SFTP_USER=sftpuser
SFTP_PASSWORD=sftppass

build:
	docker build --compress -t ${DOCKER_REGISTRY}/$(container) -f Dockerfile .

remove: stop
	docker rm $(container) ||:

stop:
	docker stop $(container) ||:
	docker wait $(container) ||:

start: remove
	docker run -d --name $(container) -d -p 2222:22 -e SFTP_USER=$(SFTP_USER) -e SFTP_PASSWORD=$(SFTP_PASSWORD) \
		-w /home/sftpuser ${DOCKER_REGISTRY}/$(container) ||:

exec:
	docker exec -it $(container) bash

