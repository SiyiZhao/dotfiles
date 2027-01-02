# SSH

Run all commands below from the repository root (`~/Mars/dotfiles`).

Use a separate key pair or certificate on each machine.
Never commit private keys, certificates or authentication tokens.
Review and back up any existing `~/.ssh/config`, then link:

```sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
ln -s "$PWD/ssh/config" "$HOME/.ssh/config"
```

## Authentication

| Host | Identity file | Connect |
| --- | --- | --- |
| GitHub | `~/.ssh/id_ed25519_github` | `ssh -T git@github.com` |
| NERSC | `~/.ssh/nersc` | `ssh nersc` |
| Sirius | `~/.ssh/id_ed25519_sirius` | `ssh sirius` |
| Ceres | `~/.ssh/id_ed25519_ceres` | `ssh ceres` |

Generate any missing Ed25519 keys, without overwriting existing ones.
Choose a passphrase; the shared macOS agent/Keychain settings can remember it.

```sh
ssh-keygen -t ed25519 -C "github-$(hostname -s)" -f ~/.ssh/id_ed25519_github
ssh-keygen -t ed25519 -C "sirius-$(hostname -s)" -f ~/.ssh/id_ed25519_sirius
ssh-keygen -t ed25519 -C "ceres-$(hostname -s)" -f ~/.ssh/id_ed25519_ceres
```

### GitHub

Copy the public key with `pbcopy < ~/.ssh/id_ed25519_github.pub` and register it as an Authentication Key in [SSH settings](https://github.com/settings/keys).
Verify the [host fingerprint](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) on the first connection.
The test greeting reports successful authentication and that GitHub does not provide shell access.

### NERSC

Install the official macOS universal [sshproxy package](https://portal.nersc.gov/cfs/mfa/).
Obtain or renew a short-lived certificate with `sshproxy -u siyizhao` and enter Password+OTP when prompted.
Inspect validity with `ssh-keygen -L -f ~/.ssh/nersc-cert.pub`.
No separate key generation is needed.
See [NERSC MFA](https://docs.nersc.gov/connect/mfa/).

### Sirius and Ceres

These servers use public-key authentication.
Transfer only the matching `.pub` file to an already authorized machine, log in to the corresponding server, and append the new public key to `~/.ssh/authorized_keys` on its own line.
Do not replace existing keys.
Ensure the server's `~/.ssh` is mode 700 and `authorized_keys` is mode 600.
Verify each host fingerprint against a trusted existing record before accepting it on the new machine.

## Diagnostics

Use `ssh -G <host>` to inspect effective settings, `ssh-add -l` to list agent keys, and `ssh -v <host>` to diagnose connection problems.
