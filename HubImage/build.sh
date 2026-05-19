docker image rm hub-cima:latest
dos2unix ./Dockerfile
dos2unix ./jupyterhub_config.py
dos2unix ./run.sh
docker build -t hub-cima . 