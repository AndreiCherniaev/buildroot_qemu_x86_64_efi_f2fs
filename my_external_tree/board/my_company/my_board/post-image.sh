#!/usr/bin/env bash

set -euo pipefail

BOARD_DIR="$(dirname "$0")"

PARTUUID=$(blkid -s UUID -o value "${BINARIES_DIR}/rootfs.f2fs")
if [[ -n "$PARTUUID" ]]; then
    echo "my BINARIES_DIR $BINARIES_DIR PARTUUID $PARTUUID"
    sed "s/%PARTUUID%/$PARTUUID/g" "${BOARD_DIR}/grub.cfg.in" > "${BINARIES_DIR}/efi-part/EFI/BOOT/grub.cfg"
    sed "s/%PARTUUID%/$PARTUUID/g" "${BOARD_DIR}/genimage.cfg.in" > "${BINARIES_DIR}/genimage.cfg"
    support/scripts/genimage.sh -c "${BINARIES_DIR}/genimage.cfg"
else
    echo "Error: PARTUUID is empty. Perhaps you use not f2fs file system" >&2
    exit 1
fi
