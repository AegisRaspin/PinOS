#!/bin/bash

# PinOS CLI utility

VERSION="0.2.0"

case "$1" in
	
	version|-v|--version)
		echo "PinOS $VERSION"
		;;
	
	""|help|-h|--help)
		echo
		echo "		PinOS command-line utility"
		echo "		    Version: $VERSION"
		echo
		echo "Usage: pinos [command]"
		echo
		echo "Available commands:"
		echo "	version / -v / --version	Show PinOS version"
		echo "	help / -h / --help  		Show this help message"
		echo "	update / -u / --update		Update the system"
		echo "	services / -s / --services 	View system services"
		echo "	clean / -c / --clean		Perform housekeeping"
		echo
		;;

	update|-u|--update)
		set -e
		TIME_START=$(date +%s)
		echo "==> Updating PinOS..."
		sudo pacman -Syu
		paccache -rk3
		TIME_END=$(date +%s)
		ELAPSED=$((TIME_END - TIME_START))
		echo "Update Complete! Duration: ${ELAPSED}s"
		;;


	clean|-c|--clean)
		echo "	PinOS System Cleaning"
		echo "	---------------------"
		echo
		echo "===> Cleaning package cache..."
		sudo paccache -rk3
		echo
		echo "===> Cleaning old journal entries..."
		sudo journalctl --vacuum-time=2weeks
		echo
		echo "Cleanup Complete!"
		;;

	services|-s|--services)
		case "$2" in

			running|-r)
				systemctl list-units --type=service --state=running
				;;

			failed|-f)
				systemctl --failed --type=service
				;;

			all|-a)
				systemctl list-units --type=service
				;;

			""|help|-h)
				echo
				echo " PinOS services help:"
				echo "----------------------"
				echo "Usage: pinos services [option]"
				echo
				echo " running | -r :	 Display running services."
				echo " failed | -f  :	 Display failed services."
				echo " all | -a     :	 Display active services"
				echo " help | -h    :	 Display this help message."
				echo
				;;

			*)
				echo "Error: Invalid Usage: Try: pinos services [running|failed|all]"
				;;
		esac
		;;

	*)
		echo "Unknown Command: Try: pinos help / pinos -h / pinos --help"
		;;

esac
