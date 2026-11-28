# Enabled plugins. Each must also be pinned in plugin_requirements.txt.
# Proxmox/PBS endpoints, Kea servers and BGP data are configured in NetBox itself, not here.
PLUGINS = [
    "netbox_proxbox",
    # "netbox_pbs",  # left out until it supports NetBox 4.7
    "netbox_bgp",
    "netbox_kea",
    "netbox_prometheus_sd",
]

PLUGINS_CONFIG = {}
