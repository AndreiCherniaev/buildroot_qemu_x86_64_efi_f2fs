#!/bin/sh
# Configures the target Linux filesystem so that QEMU's graphical window displays a login prompt instead of just a blank screen after booting

set -u
set -e

# Add a console on tty1
if [ -e "${TARGET_DIR}/etc/inittab" ]; then
# Ensures a tty1 entry isn't already present, preventing duplicate lines if you rebuild the image multiple times
    grep -qE '^tty1::' "${TARGET_DIR}/etc/inittab" || \
	sed -i '/GENERIC_SERIAL/a\
tty1::respawn:/sbin/getty -L  tty1 0 vt100 # QEMU graphical window' "${TARGET_DIR}/etc/inittab"
fi
