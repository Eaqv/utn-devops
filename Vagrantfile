Vagrant.configure("2") do |config|
  config.vm.box = "ubuntu/focal64" # Ubuntu 20.04 (podés usar "ubuntu/bionic64" si preferís)

  # Redirección de puertos: host 8080 -> guest 80 (Apache)
  config.vm.network "forwarded_port", guest: 80, host: 8080, auto_correct: true

  # Carpeta del proyecto en host -> /vagrant en la VM
  config.vm.synced_folder ".", "/vagrant"

  # Provisioning: instalamos y dejamos sirviendo tu index.html
  config.vm.provision "shell", path: "Vagrant.bootstrap.sh"
end
