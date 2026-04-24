singularity

#!/bin/bash


if [ "$EUID" -ne 0 ]; then
  echo "needs sudo rights to run"
  exit 1
fi

if ! command -v apt &> /dev/null; then
  echo "Error: This script needs access to  the 'apt' package manager (Ubuntu/Debian)."
  exit 1
fi


SOFTWARE="Singularity (Apptainer)"
echo "This script will install $SOFTWARE  "
read -p "Do you wish tocontinue yes/no" choice

if [[ ! "$choice" =~ ^[Yy]$ ]]; then
  echo "Installation was cancelled"
  exit 0
fi

if command -v singularity &> /dev/null || command -v apptainer &> /dev/null; then
  echo "Error: A command named 'singularity' or 'apptainer' already exists."
  echo "Installation aborted to prevent conflicts."
  exit 1
fi


echo "Installing dependenciesas well as   $SOFTWARE... please wait."


apt update -y -qq
apt install -y -qq software-properties-common wget curl > /dev/null 2>&1


add-apt-repository --yes ppa:apptainer/ppa > /dev/null 2>&1
apt update -y -qq


apt install -y -qq apptainer > /dev/null 2>&1


if command -v apptainer &> /dev/null; then
  echo "------------------------------------------------"
  echo "Installation succesful!"
  echo "Note: Singularity is now provided via the Apptainer package."
  echo "To try running it, run: apptainer --version or singularity --version"
  echo "------------------------------------------------"
else
  echo "Installationhas  failed. Please check your internet connection"
  exit 1
fi


