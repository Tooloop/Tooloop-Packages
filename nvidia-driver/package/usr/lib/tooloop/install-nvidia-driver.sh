#!/bin/bash
set -u

TAG="tooloop-nvidia-driver"
export DEBIAN_FRONTEND=noninteractive

logger -t "$TAG" "checking for NVIDIA hardware"

# Any NVIDIA PCI device at all? (vendor 10de: VGA, 3D controller, display, ...)
DEVICES="$(lspci -nd 10de: 2>/dev/null || true)"
if [ -z "$DEVICES" ]; then
    logger -t "$TAG" "no NVIDIA hardware found, nothing to do"
    exit 0
fi
logger -t "$TAG" "NVIDIA hardware found: $DEVICES"

# Let Ubuntu do the driver selection: it maps the present GPU to the right
# metapackage (current, legacy or open kernel module variant) and installs
# everything the setup needs (DKMS, firmware, nvidia-prime for Optimus).
logger -t "$TAG" "running ubuntu-drivers install"
if ubuntu-drivers install; then
    logger -t "$TAG" "driver installed, a reboot is required"
else
    logger -t "$TAG" "ubuntu-drivers install failed"
    exit 1
fi

exit 0
