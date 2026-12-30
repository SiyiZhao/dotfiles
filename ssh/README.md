# SSH

Shared SSH configuration is managed in `ssh/config` and linked to `~/.ssh/config` by `link.zsh`.

SSH keys and certificates are generated independently on each
machine and kept outside this repository.

| Host | Authentication | Identity file |
| --- | --- | --- |
| NERSC | Short-lived SSH certificate | `~/.ssh/nersc` |
| Sirius | Ed25519 key | `~/.ssh/id_ed25519_sirius` |
| GitHub | Ed25519 key | `~/.ssh/id_ed25519_github` |

## 1. Configuration

Run from the repository root:

```sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
zsh link.zsh --apply
```

If `~/.ssh/config` already exists, review and back it up
before replacing it.

Verify the configuration:

```sh
ls -l ~/.ssh/config
```

## 2. NERSC

### Install sshproxy

Download and install the macOS universal package from [NERSC](https://portal.nersc.gov/cfs/mfa/).

The installer places `sshproxy` in `/usr/local/bin`.

Verify the installation:

```sh
which sshproxy
sshproxy --help
```

### Obtain an SSH certificate

```sh
sshproxy -u siyizhao
```

When prompted for `Password+OTP`, enter the NERSC password immediately followed by the one-time password, without spaces.

The client automatically generates the following files:

- `~/.ssh/nersc` — private key
- `~/.ssh/nersc-cert.pub` — SSH certificate

No manual key generation is required.

Check certificate validity:

```sh
ssh-keygen -L -f ~/.ssh/nersc-cert.pub
```

### Connect

```sh
ssh nersc
```

On first connection, verify the host fingerprint against
the [NERSC documentation](https://docs.nersc.gov/connect/).

### Renew

Certificates are valid for 24 hours by default.
Request a new certificate when the current one expires:

```sh
sshproxy -u siyizhao
```

Reference: [NERSC Multi-Factor Authentication](https://docs.nersc.gov/connect/mfa/).

## 3. Sirius

### Generate a key pair

```sh
ssh-keygen -t ed25519 \
  -C "sirius-$(hostname -s)" \
  -f ~/.ssh/id_ed25519_sirius
```

Choose a passphrase when prompted.
Do not overwrite an existing key pair.

### Add the key to macOS Keychain

```sh
/usr/bin/ssh-add --apple-use-keychain ~/.ssh/id_ed25519_sirius
```

### Register the public key

Copy the public key on the new machine:

```sh
pbcopy < ~/.ssh/id_ed25519_sirius.pub
```

Log in to Sirius from an existing authorized machine
and run the following commands on Sirius:

```sh
mkdir -p ~/.ssh
chmod 700 ~/.ssh
touch ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys
nano ~/.ssh/authorized_keys
```

Append the new public key on a separate line.
Preserve all existing authorized keys.

### Connect

Verify the host fingerprint on first connection.

```sh
ssh sirius
```

## 4. GitHub

### Generate a key pair

```sh
ssh-keygen -t ed25519 \
  -C "github-$(hostname -s)" \
  -f ~/.ssh/id_ed25519_github
```

Choose a passphrase when prompted.
Do not overwrite an existing key pair.

### Add the key to macOS Keychain

```sh
/usr/bin/ssh-add --apple-use-keychain ~/.ssh/id_ed25519_github
```

### Register the public key

```sh
pbcopy < ~/.ssh/id_ed25519_github.pub
```

Go to [GitHub SSH settings](https://github.com/settings/keys).

1. Select **New SSH key**.
2. Enter the machine name as the title.
3. Select **Authentication Key**.
4. Paste the public key and save.

### Test the connection

```sh
ssh -T git@github.com
```

On first connection, verify the host fingerprint against
[GitHub's published fingerprints](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints).

Expected output:

```text
Hi SiyiZhao! You've successfully authenticated, but GitHub does not provide shell access.
```

## 5. Diagnostics

Inspect the effective SSH configuration:

```sh
ssh -G nersc
ssh -G sirius
ssh -G github.com
```

List keys loaded in the SSH agent:

```sh
ssh-add -l
```

Enable verbose output when troubleshooting:

```sh
ssh -v nersc
```
