#!/bin/bash

###########################################################
# Open5GS 5G Core Network Lab
# NRF Registration & Service Discovery
###########################################################

# Check Ubuntu Version
lsb_release -a

# Update Packages
sudo apt update

# Install MongoDB (if required)
sudo apt install -y mongodb

# Verify MongoDB
sudo systemctl status mongod

# Install Open5GS
sudo add-apt-repository ppa:open5gs/latest
sudo apt update
sudo apt install -y open5gs

# Verify Installation
dpkg -l | grep open5gs

# Check Open5GS Services
systemctl --type=service | grep open5gs

# Verify SBI Port
ss -ltnp | grep 7777

# Start Packet Capture
sudo tcpdump -i lo -w sbi_capture.pcap port 7777

# Restart AMF
sudo systemctl restart open5gs-amfd

# Restart SMF
sudo systemctl restart open5gs-smfd

# Stop tcpdump manually using Ctrl + C

# Generate Log Files
sudo journalctl -u open5gs-amfd > amf.log
sudo journalctl -u open5gs-smfd > smf.log
sudo journalctl -u open5gs-nrfd > nrf.log

# View Configuration Files
ls /etc/open5gs

# Copy Configuration Files
sudo cp /etc/open5gs/amf.yaml ~/
sudo cp /etc/open5gs/smf.yaml ~/
sudo cp /etc/open5gs/nrf.yaml ~/

# Verify Output Files
ls -lh ~/sbi_capture.pcap
ls -lh ~/amf.log
ls -lh ~/smf.log
ls -lh ~/nrf.log

echo "Experiment Completed Successfully"
