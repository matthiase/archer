# Archer

## Install Arch Linux

If you are planning on using Wifi during the installation process, you will first need to establish a connection to your access point. If you already know your device and network name, simply issue the following command: `iwctl station <DEVICE_NAME> connect <NETWORK_NAME>`.

If you don't know the device and/or network name, you can use the following commands to find them:

```
# List the available wireless devices (e.g. wlan0)
iwctl device list

# Uses the specified device to scan for networks
iwctl station <DEVICE_NAME> scan

# Lists the available networks
iwctl station <DEVICE_NAME> get-networks
```

Once a connection to the internet has been established, run the `archinstall` script to begin the installation.The installation process will guide you through installing Arch Linux. The details of the installation are up to you but the goal is to create a minimal Arch Linux install. However, be sure to install the `iwd` and `dhcpcd` packages in order to configure a wireless connection after rebooting.

## Post-installation

Enable and start the dhcpcd and iwd services in order
to be able to connect to your wireless network
```
sudo systemctl enable --now dhcpcd.service
sudo systemctl enable --now iwd.service
```
Connect your wireless device to the network
```
iwctl station wlan0 connect Mixalot
```
Update the system
```
sudo pacman -Syu
```

## Systemctl

```
# All services with their current running state
systemctl list-units --type=service --all

# Just enabled services
systemctl list-unit-files --type=service --state=enabled

# Just disabled services
systemctl list-unit-files --type=service --state=disabled
```

```
systemctl start service-name
systemctl stop service-name
systemctl enable service-name    # start at boot
sudo systemctl enable --now      # start automatically at boot as well as the current session
systemctl disable service-name
systemctl status service-name
systemctl restart service-name
```



bash <(curl -sL https://raw.githubusercontent.com/username/repository/branch/path/to/script.sh)
