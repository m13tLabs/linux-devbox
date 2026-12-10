# -*- mode: ruby -*-
# Debian based developer VM. Providers: virtualbox, hyperv, libvirt (KVM), docker, wsl2
BOX = ENV.fetch("DEVBOX_BOX", "debian/bookworm64")

Vagrant.configure("2") do |config|
  config.vm.box = BOX
  config.vm.hostname = "devbox"
  config.vm.synced_folder ".", "/vagrant", disabled: true
  config.vm.synced_folder "workspace", "/home/vagrant/workspace", create: true, type: ENV["DEVBOX_SYNC"] || nil

  config.vm.provider "virtualbox" do |vb|
    vb.name = "linux-devbox"
    vb.cpus = 2
    vb.memory = 4096
  end

  config.vm.provider "hyperv" do |hv|
    hv.vmname = "linux-devbox"
    hv.cpus = 2
    hv.memory = 4096
    hv.maxmemory = 4096
    hv.enable_virtualization_extensions = true
    hv.linked_clone = true
  end

  config.vm.provider "libvirt" do |lv|
    lv.driver = "kvm"
    lv.cpus = 2
    lv.memory = 4096
  end

  # Container flavour (no kernel/VM). Needs an SSH+systemd capable image.
  config.vm.provider "docker" do |d, override|
    override.vm.box = nil
    d.image = "jrei/systemd-debian:12"
    d.has_ssh = true
    d.privileged = true
    d.create_args = ["--cgroupns=host", "-v", "/sys/fs/cgroup:/sys/fs/cgroup:rw"]
  end

  # WSL2 flavour: requires `vagrant plugin install vagrant-wsl2` (see README)
  config.vm.provider "wsl2" do |wsl, override|
    override.vm.box = "generic/debian12"
  end

  # /vagrant sync is disabled (not available on every provider), so upload the playbook instead.
  config.vm.provision "file", source: "provision", destination: "/tmp/devbox-provision"
  config.vm.provision "shell", path: "provision/bootstrap.sh"
  config.vm.provision "ansible_local" do |a|
    a.provisioning_path = "/tmp/devbox-provision"
    a.playbook = "playbook.yml"
    a.compatibility_mode = "2.0"
  end
end
