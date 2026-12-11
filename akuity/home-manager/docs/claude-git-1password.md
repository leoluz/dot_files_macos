# Claude Code: git without 1Password

## Problem

Git signs commits with `op-ssh-sign` and talks to GitHub over SSH through the
1Password agent (`modules/git.nix`, `modules/ssh.nix`). When the laptop is
locked (e.g. driving Claude remotely through Rex), 1Password is locked too and
waits for Touch ID, so `git commit` / `git push` run by Claude hang
indefinitely.

## Fix (Claude sessions only)

`modules/claude-code.nix` sets `GIT_CONFIG_*` env vars in Claude's settings.
Git reads `GIT_CONFIG_COUNT` numbered key/value pairs as config overrides, so
they apply only to commands Claude runs; your own terminal is unchanged.

| Override | Effect |
|---|---|
| `gpg.ssh.program` → `git-sign-fallback` | Try `op-ssh-sign` for 15s; if 1Password doesn't answer, sign with `~/.ssh/claude_signing` |
| `url.https://github.com/.insteadOf = git@github.com:` | `git@github.com:` remotes use HTTPS instead of SSH |
| `credential.https://github.com.helper = !gh auth git-credential` | HTTPS auth with the `gh` token (keychain), not 1Password |

## Setup

- Key is created by hand, never in the nix store:
  `ssh-keygen -t ed25519 -N "" -C "claude-code signing" -f ~/.ssh/claude_signing`
- Register it on GitHub as a **signing** key so fallback-signed commits show
  "Verified": `gh auth refresh -s admin:ssh_signing_key`, then
  `gh ssh-key add ~/.ssh/claude_signing.pub --type signing --title claude-code`.

## Caveats

- `~/.ssh/claude_signing` is unencrypted; anything running as the user can
  sign commits with it (signing only, no push access).
- The global `url."git@github.com:".insteadOf = "https://github.com/"` rule
  (kept so tools like kustomize use SSH for private repos) wins over Claude's
  reverse rule for `https://github.com/` URLs. So HTTPS URLs used by such tools
  still go over SSH and can still hang while locked.
- Changes take effect after restarting Claude.
