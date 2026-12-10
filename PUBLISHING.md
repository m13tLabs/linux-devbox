# Publishing boxes

HCP Vagrant (Vagrant Cloud) is discontinued, so boxes are self-hosted:

- Box files are assets of the GitHub Release (`devbox-<provider>.box` + `.sha256`).
- A Vagrant metadata file, `catalog.json`, is served by GitHub Pages (`gh-pages` branch) at
  https://m13tlabs.github.io/linux-devbox/catalog.json

## Automated

[release.yml](.github/workflows/release.yml) runs on manual dispatch and weekly (Mondays 06:00 UTC, patch release,
skipped when `develop` has no commits since the latest tag):

1. Calls the shared `github-release.yml` from `m13tLabs/gh-actions-templates`
   (bump `config.json`, changelog, tag, GitHub Release).
2. Builds the VirtualBox and libvirt boxes and uploads them to the Release.
3. Builds a WSL2 rootfs (`devbox-wsl.tar.gz`) on a Windows runner and uploads it to the Release.
4. Regenerates `catalog.json` on `gh-pages` from all published releases.

Needs the `CI_PRIVATE_KEY` secret and the `CI_CLIENT_ID` variable of the org GitHub App.
The WSL rootfs is not part of the Vagrant catalog. Hyper-V boxes must be built manually on Windows (`vagrant package`) and attached with
`gh release upload vX.Y.Z devbox-hyperv.box devbox-hyperv.box.sha256`; re-run the `catalog` job afterwards.

## Manual

```sh
vagrant up --provider virtualbox
vagrant package --output devbox-virtualbox.box
sha256sum devbox-virtualbox.box | cut -d' ' -f1 > devbox-virtualbox.box.sha256
gh release upload vX.Y.Z devbox-virtualbox.box devbox-virtualbox.box.sha256
```
