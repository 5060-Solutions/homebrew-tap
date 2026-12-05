# 5060 Solutions Homebrew tap

Homebrew tap for 5060 Solutions apps.

## Aria

Aria is a SIP softphone. It is proprietary software, free for non-commercial use. See https://aria-softphone.com.

```sh
brew install --cask 5060-solutions/tap/aria
```

Or tap first:

```sh
brew tap 5060-solutions/tap
brew install --cask aria
```

Support: support@5060solutions.com

## Maintenance

`scripts/bump-cask.sh` updates the cask `version` and `sha256` from the latest Aria GitHub release. Requires `gh` and `curl`.
