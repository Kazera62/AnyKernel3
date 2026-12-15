# NOCTURNE AnyKernel3 — SDM450

AnyKernel3 installer for the NOCTURNE kernel on the Samsung Galaxy M11 and Galaxy A11 (Snapdragon 450).

## Supported devices

`m11q`, `m11`, `m11nsxx`, `m11ltn`, `m11ins`, `m11tn`, `m11ns`, `a11q`, `sdm450`

## Kernel variant selection

A ZIP can contain a Non-root and a Root kernel. When both are present, the installer waits for a volume key:

- **Volume Up**: Non-root
- **Volume Down**: Root

If the ZIP contains only one kernel, it is installed without asking. If key input is not available, the Root kernel is installed.

## Credits and license

Based on **AnyKernel3 by osm0sis**. See `LICENSE`.
