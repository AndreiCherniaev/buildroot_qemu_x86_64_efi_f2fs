#!/usr/bin/env bash

set -euo pipefail

BOARD_DIR="$(dirname "$0")"

PARTUUID=$(dumpe2fs "${BINARIES_DIR}/rootfs.ext2" 2>/dev/null | sed -n 's/^Filesystem UUID: *\(.*\)/\1/p')
if [[ -n "$PARTUUID" ]]; then
    echo "my BINARIES_DIR $BINARIES_DIR PARTUUID $PARTUUID"
    sed "s/%PARTUUID%/$PARTUUID/g" "${BOARD_DIR}/grub.cfg.in" > "${BINARIES_DIR}/efi-part/EFI/BOOT/grub.cfg"
    sed "s/%PARTUUID%/$PARTUUID/g" "${BOARD_DIR}/genimage.cfg.in" > "${BINARIES_DIR}/genimage.cfg"
    support/scripts/genimage.sh -c "${BINARIES_DIR}/genimage.cfg"
else
    echo "Error: PARTUUID is empty. Perhaps you use not ext2/ext3/ext4 file system" >&2
    exit 1
fi
