# Secure Boot Appliance Architecture

## Target Boot Chain

```text
UEFI Secure Boot
  -> signed product.efi
      -> systemd-stub + kernel + initrd + fixed cmdline
          -> TPM PCR policy matches
              -> LUKS data volume unlocks
```

Recovery is separate:

```text
UEFI Secure Boot
  -> signed recovery.efi
      -> recovery initramfs
          -> C recovery menu
          -> company challenge-response
          -> controlled maintenance actions
```

## Directory Plan

```text
privstation-efi/
  keys/
    secureboot/
      PK.crt
      KEK.crt
      db.crt
      dbx.esl
    recovery/
      company-recovery.pub

  uki/
    product/
      cmdline.txt
      ukify.conf
      build-product-uki.sh
    recovery/
      cmdline.txt
      ukify.conf
      build-recovery-uki.sh

  initramfs/
    recovery/
      init
      bin/
      etc/
      usr/

  src/
    recovery/
      main.c

  scripts/
    check.sh

  out/
    EFI/Linux/product.efi
    EFI/Linux/recovery.efi
```

## Key Rules

- `PK.key`, `KEK.key`, `db.key`, and recovery private keys stay outside this repository.
- The shipped VM should contain public trust state and signed EFI artifacts only.
- The product boot path should not depend on an interactive GRUB command line.
- Recovery must not auto-unlock product data without a company-controlled secret.

## Boot Policy

For appliance delivery:

```text
ESP:
  /EFI/Linux/product.efi
  /EFI/Linux/recovery.efi

UEFI BootOrder:
  Product Linux

UEFI db:
  company EFI signing certificate

LUKS TPM:
  PCR 7+11+12, adjusted after real measurement tests
```

Old shim/GRUB paths should not remain trusted boot entries.

