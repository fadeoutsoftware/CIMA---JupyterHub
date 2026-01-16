## Working config for Jupyter Hub 
### Creation of docker network 
docker network create --subnet=10.0.0.0/16 jupyter-hub-net
### Crucial point in config !
c.JupyterHub.hub_ip = '10.0.1.4'
c.JupyterHub.hub_port = 54321