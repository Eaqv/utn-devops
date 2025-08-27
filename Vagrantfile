Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/jammy64"   # Ubuntu 22.04
  config.vm.hostname = "utn-devops-vm"

  # 80 (VM) -> 8080 (Host)
  config.vm.network "forwarded_port", guest: 80, host: 8080, auto_correct: true

  # Mapear la carpeta del proyecto al /vagrant dentro de la VM
  config.vm.synced_folder ".", "/vagrant"

  # Aprovisionamiento con tu script
  config.vm.provision "shell", path: "vagrant.bootstrap.sh"
end
