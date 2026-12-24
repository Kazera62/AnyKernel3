### AnyKernel3 Ramdisk Mod Script
## Based on AnyKernel3 by osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string=NOCTURNE // SDM450
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=sdm450
device.name2=m11q
device.name3=m11
device.name4=a11q
device.name5=m11nsxx
device.name6=m11ltn
device.name7=m11ins
device.name8=m11tn
device.name9=m11ns
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties


### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# Samsung Galaxy M11 / A11 use a non-A/B boot partition.
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# Kernel variant selection.
# The ZIP may carry Image.gz.nonroot and Image.gz.root. With both present,
# the installer waits for a volume key: Vol+ selects Non-root, Vol- selects Root.
choose_variant() {
  local ev fails=0;
  command -v getevent >/dev/null 2>&1 || { ui_print "No key input available, using Root."; return 2; };
  ui_print " ";
  ui_print "Select kernel variant:";
  ui_print "  Vol +  : Non-root";
  ui_print "  Vol -  : Root";
  ui_print " ";
  while true; do
    if ev=$(getevent -qlc 1 2>/dev/null); then
      fails=0;
    else
      fails=$((fails + 1));
      [ $fails -ge 3 ] && { ui_print "Key input failed, using Root."; return 2; };
      sleep 1;
    fi;
    case "$ev" in
      *KEY_VOLUMEUP*) return 1;;
      *KEY_VOLUMEDOWN*) return 2;;
    esac;
  done;
}

select_kernel() {
  local nonroot=$AKHOME/Image.gz.nonroot root=$AKHOME/Image.gz.root choice;
  if [ -f "$nonroot" ] && [ -f "$root" ]; then
    choose_variant;
    choice=$?;
    if [ $choice -eq 1 ]; then
      ui_print "Selected: Non-root";
      mv -f "$nonroot" $AKHOME/Image.gz;
      rm -f "$root";
    else
      ui_print "Selected: Root";
      mv -f "$root" $AKHOME/Image.gz;
      rm -f "$nonroot";
    fi;
  elif [ -f "$root" ]; then
    mv -f "$root" $AKHOME/Image.gz;
  elif [ -f "$nonroot" ]; then
    mv -f "$nonroot" $AKHOME/Image.gz;
  fi;
}

# Boot image install.
# No device-specific ramdisk edits are applied.
select_kernel;

dump_boot;

# The ZIP ships its own dtb, so drop the one appended to the installed kernel.
[ -f $AKHOME/dtb ] && rm -f $SPLITIMG/kernel_dtb;

write_boot;
## end boot install
