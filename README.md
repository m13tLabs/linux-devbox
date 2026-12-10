# linux-devbox

Small Debian based developer VM, managed with Vagrant.

Included: vim, git, kubectl, helm, Java (default OpenJDK), Node.js, Ansible.

## Prebuilt box

VirtualBox and libvirt boxes are published with each release:

```sh
vagrant init m13tLabs/linux-devbox https://m13tlabs.github.io/linux-devbox/catalog.json
vagrant up
```

Update with `vagrant box outdated` / `vagrant box update`.

### WSL2

Each release also has a `devbox-wsl.tar.gz` rootfs (no Vagrant needed):

```powershell
wsl --import linux-devbox C:\WSL\linux-devbox devbox-wsl.tar.gz
wsl -d linux-devbox
```

## Build from source

```sh
vagrant up --provider virtualbox   # or hyperv | libvirt | docker | wsl2
vagrant ssh
```

Override the base box with `DEVBOX_BOX=...`. Tool versions live in [provision/playbook.yml](provision/playbook.yml).

| Provider | Requirement |
|---|---|
| VirtualBox | VirtualBox |
| Hyper-V | Windows, admin shell |
| KVM | `vagrant plugin install vagrant-libvirt` |
| Docker | Docker; uses `jrei/systemd-debian:12` |
| WSL2 | `vagrant plugin install vagrant-wsl2` (experimental) |

## Publishing

See [PUBLISHING.md](PUBLISHING.md).
