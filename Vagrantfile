Vagrant.configure("2") do |config|
  # Only configure vbguest options if the plugin is installed
  if Vagrant.has_plugin?("vagrant-vbguest")
    config.vbguest.auto_update = false
    config.vbguest.no_install = true
  end

  config.vm.boot_timeout = 900

  # Use method call syntax (no '=') and a relative host path. Adjust host path if needed.
  config.vm.synced_folder "DevVM_Shared_Folder", "/home/dev/Desktop/DevVM_Shared_Folder", type: "virtualbox", automount: true

  config.vm.box = "ubuntu/jammy64"

  # Configure disksize only if the vagrant-disksize plugin is available
  if Vagrant.has_plugin?("vagrant-disksize")
    config.disksize.size = '50GB'
  end

  # Install required packages before Ansible runs
  config.vm.provision "shell", inline: <<-SHELL
    sudo apt-get update
    sudo apt-get install -y python3-pip
    sudo pip3 install passlib
  SHELL

  # Add Ansible provisioner
  config.vm.provision "ansible_local" do |ansible|
    ansible.playbook = "provisioning/playbook.yml"
    ansible.install = true
    ansible.install_mode = "pip"
    ansible.version = "latest"
  end

  config.vm.provider :virtualbox do |vb|
    vb.gui = true
    vb.name = "UBUNTU_VM"
    vb.memory = 8192
    vb.cpus = 4
    vb.customize ["modifyvm", :id, "--vram", "128"]  # 128MB VRAM
    vb.customize ["modifyvm", :id, "--graphicscontroller", "vmsvga"]
    vb.customize ["modifyvm", :id, "--accelerate3d", "on"]
    vb.customize ["modifyvm", :id, "--clipboard-mode", "bidirectional"]
    vb.customize ["modifyvm", :id, "--monitorcount", "1"]
    vb.customize ["modifyvm", :id, "--mouse", "usbtablet"]
    # USB options: these flags may vary by VirtualBox version/host. Keep them if they work for you.
    vb.customize ["modifyvm", :id, "--usb-ehci", "on"]
    vb.customize ["modifyvm", :id, "--usb-ohci", "on"]
  end
end
