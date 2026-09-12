#!/bin/bash
# Setting strict error handling
set -euo pipefail

# set -e --------- Exit on error
# set -u --------- Treat unset variables as error
# set -o --------- Catch errors in pipeline

# Infinite loop
while true; do
  echo ""
  echo "===== Installer Menu ====="
  echo "1) Full install"
  echo "2) Show all scripts"
  echo "3) Exit"
  echo "=========================="

# Waiting for input
  read -r choice
  echo ""

  case "$choice" in
    1)
      echo "Starting full installation..."
      ./pokeget.sh
      ./fortune.sh
      ./neofetch.sh
      ./zed.sh
      echo "Full installation completed."
      ;;
    2)
      echo "Showing all scripts:"
      echo "11) pokeget.sh - Pokeget application are pokemons in shell"
      echo "12) fortune.sh - Fortune application is random quotes in shell"
      echo "13) neofetch.sh - Neofetch application is for OS information"
      echo "14) zed.sh - zed.sh - text editor / IDE"
      ;;
    3)
      echo "Exiting installer."
      break
      ;;
    11)
      echo "Starting installation of pokeget ..."
      ./pokeget.sh
      ;;
    12)
      echo "Starting installation of fortune ..."
      ./fortune.sh
    ;;
    13)
      echo "Starting installation of neofetch ..."
      ./neofetch.sh
    ;;
    14)
     echo "Starting installation of zed ..."
     ./zed.sh
     ;;
    *)
      echo "Invalid option. Please choose again."
      ;;
  esac
done

echo "Installer stopped."
