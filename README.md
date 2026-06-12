# PrivStation EFI

Secure Boot and signed UKI workspace for building a controlled VM appliance boot path.

## Goal

- Boot through signed UKI images instead of an interactive GRUB path.
- Keep product boot and recovery boot as separate EFI images.
- Use Secure Boot trust state to allow only company-signed EFI binaries.
- Keep private signing keys outside the repository and outside shipped VMs.
- Preserve a company-controlled recovery path for offline customer environments.

## Layout

- `docs/`: architecture and operating notes.
- `keys/`: public certificates and public recovery keys only.
- `uki/product/`: product UKI build inputs.
- `uki/recovery/`: recovery UKI build inputs.
- `initramfs/recovery/`: recovery initramfs source tree.
- `src/recovery/`: recovery menu/challenge-response source code.
- `scripts/`: repo checks and future build/enrollment helpers.

## Development

Run basic checks:

```bash
./scripts/check.sh
```

If `make` is available:

```bash
make check
```

## Security Notes

Do not commit:

- Secure Boot private keys.
- Recovery private keys.
- LUKS passphrases or header backups.
- Generated `.auth` update files unless they are intentionally release artifacts.

