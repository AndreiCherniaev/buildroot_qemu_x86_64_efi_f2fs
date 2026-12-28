How to build Linux image. Works similar to qemu_x86_64_efi_defconfig but with f2fs filesystem.
## Compare with qemu_x86_64_efi_defconfig
Config [qemu_x86_64_efi_f2fs_defconfig](my_external_tree/configs/qemu_x86_64_efi_f2fs_defconfig) is based on [qemu_x86_64_efi_defconfig](https://gitlab.com/buildroot.org/buildroot/-/blob/master/configs/qemu_x86_64_efi_defconfig?ref_type=heads). f2fs is enabled in Linux kernel, also CONFIG_TMPFS is Yes. f2fs is enabled in GNU GRUB (BR2_TARGET_GRUB2_BUILTIN_MODULES_PC now contains f2fs).

## Clone
```
git clone --remote-submodules --recurse-submodules -j8 https://github.com/AndreiCherniaev/buildroot_f2fs_qemu_x86_64.git
cd buildroot_f2fs_qemu_x86_64
```
## Make image
```
make clean -C buildroot
make BR2_EXTERNAL=$PWD/my_external_tree -C $PWD/buildroot qemu_x86_64_efi_f2fs_defconfig
make -C buildroot
```
## Save non-default buildroot .config
To save non-default buildroot's buildroot/.config to $PWD/my_external_tree/configs/qemu_x86_64_efi_f2fs_defconfig
```
make -C $PWD/buildroot savedefconfig BR2_DEFCONFIG=$PWD/my_external_tree/configs/qemu_x86_64_efi_f2fs_defconfig
```
## Tune and rebuild Kernel
Tune Linux kernel
```
make linux-menuconfig -C buildroot
```
Rebuild kernel
```
make linux-dirclean -C buildroot && make linux-rebuild -C buildroot && make -C buildroot
```
## Save non-default Linux .config
In case of Buildroot to save non-default Linux's .config to my_external_tree/board/my_company/my_board/linux_f2fs.config
```
make -C $PWD/buildroot/ linux-update-defconfig BR2_LINUX_KERNEL_CUSTOM_CONFIG_FILE=$PWD/my_external_tree/board/my_company/my_board/linux_f2fs.config
```
## Start in QEMU
```
a@Linux:~/buildroot_qemu_x86_64_efi_f2fs$ buildroot/output/images/start-qemu.sh
```
Check the filesystem
```
# df -PT /
Filesystem           Type       1024-blocks    Used Available Capacity Mounted on
/dev/root            f2fs          202752    106164     96588  52% /
```
