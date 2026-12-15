# NOCTURNE AnyKernel3 — SDM450

AnyKernel3 installer for the NOCTURNE kernel on the Samsung Galaxy M11 and Galaxy A11 (Snapdragon 450). One ZIP can carry a Non-root and a Root (BakaSU + SUSFS) kernel and lets you choose between them during installation.

## Supported devices

The installer checks these product identifiers:

- `m11q`
- `m11`
- `m11nsxx`
- `m11ltn`
- `m11ins`
- `m11tn`
- `m11ns`
- `a11q`
- `sdm450`

## Kernel variant selection

The variant is picked from the kernel images present in the ZIP:

| Images in the ZIP | Behavior |
|---|---|
| `Image.gz-dtb.nonroot` and `Image.gz-dtb.root` | Asks which kernel to install |
| One of them | Installs it without asking |
| `Image.gz-dtb` | Installs it without asking |

When both variants are present, the installer shows a menu and waits for a volume key:

- **Volume Up**: Non-root
- **Volume Down**: Root (BakaSU + SUSFS)

If key input is not available (`getevent` is missing, or it fails 3 times in a row), the installer installs the Root kernel.

## Installer configuration

`anykernel.sh` is configured for this device family:

- `BLOCK=/dev/block/bootdevice/by-name/boot` for the boot partition.
- `IS_SLOT_DEVICE=0` for the non-A/B layout.
- Device verification is enabled (`do.devicecheck=1`).
- The existing ramdisk is kept; no device-specific ramdisk changes are applied.
- Kernel modules are not installed (`do.modules=0`).

## Packaging

The NOCTURNE GitHub Actions workflow clones this repository at build time and adds the compiled images to it. The resulting ZIP contains:

- `META-INF`, `tools` and `anykernel.sh`
- `LICENSE` and `README.md`
- `Image.gz-dtb.nonroot` and/or `Image.gz-dtb.root`
- `dtb`, when the build produces one

The installer is maintained here, not patched by the kernel build workflow.

## Credits and license

Based on **AnyKernel3 by osm0sis**. The upstream license and framework files are retained; see `LICENSE`.
