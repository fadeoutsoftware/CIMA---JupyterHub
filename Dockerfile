
FROM quay.io/jupyterhub/jupyterhub:5.2.1

# Copy config 
COPY ./jupyterhub_config.py /srv/jupyterhub/jupyterhub_config.py 

# Install dockerspawner, nativeauthenticator
RUN python3 -m pip install --no-cache-dir \
    dockerspawner \
    jupyterhub-nativeauthenticator \
    notebook 

RUN useradd -m continuumuser

RUN echo "continuumuser:aaa" | chpasswd

CMD ["jupyterhub", "-f", "/srv/jupyterhub/jupyterhub_config.py"]