# SSH on a new Mac

Keep keys, account names and the Sirius address outside Git. 
From the repository root, create a private directory and copy the template only if there is no config. 
For an existing file merge just the missing blocks above any broad defaults. Check for duplicate Host entries.

```sh
mkdir -p -m 700 ~/.ssh
cp -n ssh/config.example ~/.ssh/config
chmod 600 ~/.ssh/config
```

Replace NERSC_USER, SIRIUS_USER and SIRIUS_HOST using the corresponding
User and HostName fields on the Pro. Sirius uses port 2222. Both systems
use direct connections with agent forwarding off. Check the resolved
settings before connecting. Verify first-use host fingerprints against
the provider or administrator.

```sh
for host in github.com nersc sirius; do
  ssh -G "$host" | grep -E '^(hostname|user|port|identityfile|forwardagent) '
done
```

## GitHub and Sirius

For each missing key pair, run the corresponding command and set a
passphrase. Decline any overwrite prompt.

```sh
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_github
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_sirius
```

Add only the GitHub public key (.pub) to [GitHub SSH settings](https://github.com/settings/keys).
Test with `ssh -T git@github.com` and look for your account name (success
returns status 1). For Sirius, use the existing Pro session or the site
administrator to authorize the Air's Sirius public key. Keep the Pro key.
Test with `ssh sirius hostname`.

## NERSC

Keep the legacy NERSC v1.2.2 script in `bin/sshproxy` as a fallback only.

Install the macOS universal sshproxy package from
[NERSC](https://portal.nersc.gov/cfs/mfa/). Check `type -a sshproxy` for
an old script masking /usr/local/bin/sshproxy. Run the following after
setting the account name in the config. Complete MFA interactively.

```sh
sshproxy -u "$(ssh -G nersc | awk '$1=="user" {print $2; exit}')"
ssh-keygen -L -f ~/.ssh/nersc-cert.pub
ssh nersc hostname
```

Repeat sshproxy at expiry (normally 24 hours). See the
[MFA guide](https://docs.nersc.gov/connect/mfa/#sshproxy).
