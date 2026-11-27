# NetBox (netbox-docker image) with Varun's plugins baked in.
# NetBox only loads plugins installed in its own virtualenv, so they have to be part of the image.
ARG NETBOX_VERSION
FROM netboxcommunity/netbox:${NETBOX_VERSION}

COPY plugin_requirements.txt /opt/netbox/plugin_requirements.txt
RUN /usr/local/bin/uv pip install --no-cache -r /opt/netbox/plugin_requirements.txt

# Loaded by netbox-docker's configuration.py, which reads every *.py in /etc/netbox/config
COPY configuration/plugins.py /etc/netbox/config/plugins.py

# Plugins ship their own static files; collect them now so the container doesn't do it at start.
# SECRET_KEY only satisfies Django's settings check here; the real one comes from the stack's env.
RUN SECRET_KEY="build-only-not-a-secret-build-only-not-a-secret-xx" \
    /opt/netbox/venv/bin/python /opt/netbox/netbox/manage.py collectstatic --no-input

LABEL org.opencontainers.image.source="https://github.com/arhue/netbox-image" \
      org.opencontainers.image.description="NetBox with netbox-proxbox, netbox-pbs, netbox-bgp, netbox-kea and netbox-plugin-prometheus-sd"
