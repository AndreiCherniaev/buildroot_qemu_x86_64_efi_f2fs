#!/bin/sh

set -e

# We could replace "$0" with BR2_ROOTFS_POST_BUILD_SCRIPT, but BR2_ROOTFS_POST_BUILD_SCRIPT may contain a list of scripts
BOARD_DIR=$(dirname "$0") # for example, BOARD_DIR = "buildroot_f2fs_qemu_x86_64/buildroot_f2fs_qemu_x86_64/my_external_tree/board/my_company/my_board"

# Detected boot strategy is BIOS
    cp -f "$BOARD_DIR/grub-bios.cfg" "$TARGET_DIR/boot/grub/grub.cfg"
    # Copy grub 1st stage to binaries, required for genimage
    cp -f "$TARGET_DIR/lib/grub/i386-pc/boot.img" "$BINARIES_DIR"

# if I set BR2_TARGET_GRUB2_BUILTIN_CONFIG_PC="/mnt/ramdisk/my_external_tree/board/my_company/my_board/grub-bios.cfg"
# in
# pc_x86_bios_defconfig
# I get error while loading grub2:
# no menuentry definition.
