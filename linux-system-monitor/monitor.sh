show_menu(){
	
	echo "--------------------------"
	echo "   Linux System Monitor   "
	echo "--------------------------"
	echo "1. CPU Information"
	echo "2. Memory Management"
	echo "3. Disk Information"
	echo "4. Running Processes"
	echo "5. Logged-in Users"
	echo "6. Recent System Logs"
	echo "7. Generate System Report"
	echo "8. Exit"
	echo "--------------------------"
}

while true
do
	show_menu

	read -p "Enter your choice: " choice

	case $choice in

	1) 
		echo "CPU Information:"
		lscpu
		;;

	2)
		echo "Memory Information"
		free -h
		;;

	3)
		echo "Disk Information"
		df -h
		;;

	4)
		echo "Running Processes"
		ps aux
		;;

	5)
		echo "Logging-in Users"
		who
		;;

	6)
		echo "Recent System Logs"
		journalctl -n 10 --no-pager
		;;

	7)	
		filename="reports/report_$(date +%Y%m%d_%H%M%S).txt"

		{
			echo "LINUX SYSTEM REPORT"
			echo "Date: $(date)"
			echo "-------------------"
			echo "CPU INFORMATION"
			lscpu
			echo "MEMORY INFORMATION"
			free -h
			echo "DISK INFORMATION"
			df -h
			echo "SYSTEM UPTIME"
			uptime
		} > "$outputfile"

		echo "Report saved to outputfile"
		;;

	8)
		echo "Exiting..."
		break
		;;

	*)
		echo "Invalid choice. Try again."
		;;

	esac 

	echo ""
done
