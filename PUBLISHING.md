# Publishing boxes

HCP Vagrant (Vagrant Cloud) is discontinued, so boxes are self-hosted:

- Box files are assets of the GitHub Release (`devbox-<provider>.box` + `.sha256`).
- A Vagrant metadata file, `catalog.json`, is served by GitHub Pages (`gh-pages` branch) at
  https://m13tlabs.github.io/linux-devbox/catalog.json

## Automated

[release.yml](.github/workflows/release.yml) runs on manual dispatch and weekly (Mondays 06:00 UTC, patch release,
skipped when `develop` has no commits since the latest tag):

1. Calls the shared `github-release.yml` from `m13tLabs/gh-actions-templates`
   (bump `config.json`, changelog, GitHub Release as a **draft**).
2. Builds the VirtualBox and libvirt boxes and a WSL2 rootfs (`devbox-wsl.tar.gz`, Windows runner) and uploads
   them to the draft.
3. Only when all builds succeeded, publishes the release (this creates the `vX.Y.Z` tag).
4. Regenerates `catalog.json` on `gh-pages` from all published releases.

If a build fails, the release stays a draft and no tag or catalog entry is created. The version bump and changelog
commits stay on `develop`; delete the draft and re-run.

Needs the `CI_PRIVATE_KEY` secret and the `CI_CLIENT_ID` variable of the org GitHub App.
The WSL rootfs is not part of the Vagrant catalog. Hyper-V boxes must be built manually on Windows (`vagrant package`) and attached with
`.github/scripts/upload-asset.sh vX.Y.Z devbox-hyperv.box devbox-hyperv.box.sha256` (with `GH_TOKEN` and `GITHUB_REPOSITORY` set); re-run the `catalog` job afterwards.

## Manual

```sh
vagrant up --provider virtualbox
vagrant package --output devbox-virtualbox.box
sha256sum devbox-virtualbox.box | cut -d' ' -f1 > devbox-virtualbox.box.sha256
gh release upload vX.Y.Z devbox-virtualbox.box devbox-virtualbox.box.sha256
```
