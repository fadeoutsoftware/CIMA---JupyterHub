docker rm -f hub-cima-container
docker run -p 8000:8000 -p 8081:8081 -v /var/run/docker.sock:/var/run/docker.sock -d --name hub-cima-container \
--net jupyter-hub-net --ip 10.0.1.4 hub-cima