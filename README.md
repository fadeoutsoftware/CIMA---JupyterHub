## Jupyter Hub - docker Spawner for Continuum trainings
This project has as main objective the creation of a Jupiter Hub instance 
to allows users to launch Jupyterlabs with an already setup environment. 
The technology used to create such instances in the Jupyter context is the so 
called Spawner , and in particular the [Docker spawner](https://github.com/jupyterhub/dockerspawner). 
This approach allows to serve to each user a ready environment for the trainings and, 
by installing it on a powerful machine, supports more users during the training, simplifying the 
computational resource management.

## Project organization
The project has 2 main artifacts and relative directories: 
 - Hub Image 
 This folder contains the assets required to create and configure the Jupyterhub configuration.
 The Jupyter hub configuration must point out the IP (or host) on which Jupyter

## Config & Setup
To make the HUB reachable an IP (or host) must be assigned to it. 
In the example we laveraged on a docker network created for the tests by using the following command:
> docker network create --subnet=10.0.0.0/16 jupyter-hub-net 

This can be done by editing the file in \[PROJECT_ROOT/HubImage/jupyterhub_config.py\]
### Crucial point in config
> c.JupyterHub.hub_ip = '10.0.1.4' 

> c.JupyterHub.hub_port = 54321


## Build & Run 
Execute \[PROJECT_ROOT/LabImage/build.sh\] to create and tag the continuum user image. 

Execute \[PROJECT_ROOT/HubImage/build.sh\] to create the Hub image.

Execute \[PROJECT_ROOT/HubImage/run.sh\] to launch the project. 

Connect then to localhost:8000 to launch a docjer instance of the Lab.
Note: the credentials are temporary and should handled in the final environment.

## TODOs (for sysadmins)
- Define Users management policy and implement it [ref](https://jupyterhub.readthedocs.io/en/stable/tutorial/getting-started/authenticators-users-basics.html)
- Define project resource management (data for the trainings): ATM the resources are copied directly in the resulting image.

## Working config for Jupyter Hub 
### Creation of docker network 
docker network create --subnet=10.0.0.0/16 jupyter-hub-net
