#!/bin/bash

SONAR_SCANNER_VERSION=4.5.0.2216

cd /tmp || exit
echo "Downloading sonar-scanner....."

if [ -f "/tmp/sonar-scanner-cli-$SONAR_SCANNER_VERSION-linux.zip" ]; then
    sudo rm /tmp/sonar-scanner-cli-$SONAR_SCANNER_VERSION-linux.zip
fi

wget https://github.com/SonarSource/sonar-scanner-cli/releases/download/$SONAR_SCANNER_VERSION/sonar-scanner-cli-$SONAR_SCANNER_VERSION-linux.zip

echo "Download completed."

echo "Unzipping downloaded file..."
unzip sonar-scanner-cli-$SONAR_SCANNER_VERSION-linux.zip
echo "Unzip completed."
rm sonar-scanner-cli-$SONAR_SCANNER_VERSION-linux.zip

echo "Installing to /var/opt..."
if [ -d "/var/opt/sonar-scanner-$SONAR_SCANNER_VERSION-linux" ]; then
    sudo rm -rf /var/opt/sonar-scanner-$SONAR_SCANNER_VERSION-linux
fi
sudo mv sonar-scanner-$SONAR_SCANNER_VERSION-linux /var/opt

echo "Installation completed successfully."
echo "Add to PATH manually: export PATH=\$PATH:/var/opt/sonar-scanner-$SONAR_SCANNER_VERSION-linux/bin"
