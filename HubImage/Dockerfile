FROM quay.io/jupyterhub/jupyterhub:5.2.1

# Install dockerspawner, nativeauthenticator
RUN python3 -m pip install --no-cache-dir \
    dockerspawner \
    jupyterhub-nativeauthenticator \
    notebook 


# Copy config 
COPY ./jupyterhub_config.py /srv/jupyterhub/jupyterhub_config.py 

CMD ["jupyterhub", "-f", "/srv/jupyterhub/jupyterhub_config.py"]