#!/usr/bin/env bash
# Configures the target Linux filesystem to use only the serial console (ttyS0)
# for headless QEMU execution (-nographic).

set -euo pipefail

inittab="${TARGET_DIR:?TARGET_DIR is not set}/etc/inittab"

if [[ -f "${inittab}" ]]; then
    # Remove tty1 (QEMU graphical window) if present
    sed -i '/^tty1::/d' "${inittab}"

    # Add login prompt on ttyS0 (QEMU -nographic) if not already present
    if ! grep -qE '^ttyS0::' "${inittab}"; then
        sed -i '/# Put a getty on the serial port/a ttyS0::respawn:/sbin/getty -L ttyS0 115200 vt100 # QEMU serial console' "${inittab}"
    fi
fi

