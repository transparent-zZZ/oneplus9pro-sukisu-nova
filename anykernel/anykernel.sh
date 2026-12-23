### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers
## Configured for OnePlus 9 Pro (LE2120 / lemonadep) - Image-only flash

### AnyKernel setup
# begin properties
properties() { '
kernel.string=OnePlus9Pro-SukiSU-Nova-5.4.254
do.devicecheck=0
do.modules=0
do.systemless=1
do.cleanup=1
do.cleanuponabort=0
device.name1=OnePlus9Pro
device.name2=OnePlus9
device.name3=lemonadep
device.name4=lemonade
supported.versions=
supported.patchlevels=
'; } # end properties

### AnyKernel install
# begin attributes
attributes() {
set_perm_recursive 0 0 755 644 $ramdisk/*;
set_perm_recursive 0 0 750 750 $ramdisk/init* $ramdisk/sbin;
} # end attributes

## boot shell variables
block=/dev/block/bootdevice/by-name/boot;
is_slot_device=1;
ramdisk_compression=auto;
patch_vbmeta_flag=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh && attributes;

# boot install (only replaces kernel Image, keeps stock DTB/DTBO & vendor_boot)
dump_boot;
vbmeta_disable_verification;
write_boot;
## end boot install
