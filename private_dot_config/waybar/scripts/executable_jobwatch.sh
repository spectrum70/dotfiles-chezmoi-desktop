#!/bin/zsh
# A. Dureghello - angelo@kernel-space.org

fpath="/tmp/jw"

if [ $# -ne 0 ]; then
	read -r state < "${fpath}/status"
	if [ ${state} -eq 0 ]; then
		state=1
	else
		state=0
	fi
	echo ${state} > "${fpath}/status"
	sync
	return 0
fi

if [ ! -e "${fpath}/hrs" ]; then
	mkdir -p ${fpath}
	echo "08" > "${fpath}/hrs"
	echo "00" > "${fpath}/min"
	echo "00" > "${fpath}/sec"
	echo "0" > "${fpath}/status"
fi

read -r hrs < "${fpath}/hrs"
read -r min < "${fpath}/min"
read -r sec < "${fpath}/sec"
printf "%02d:%02d:%02d" $hrs $min $sec

read -r state < "${fpath}/status"
if [ ${state} -eq 0 ]; then
	exit 0
fi

if [ $sec -eq 0 ];  then
	sec=59
	if [ $min -eq 0 ]; then
		min=59
		if [ $hrs -eq 0 ]; then
			# do the end
			exit 0
		else
			hrs=$(($hrs - 1))
		fi
		echo $hrs > "${fpath}/hrs"
	else
		min=$(($min - 1))
	fi
	echo $min > "${fpath}/min"
else
	sec=$(($sec - 1))
fi
echo $sec > "${fpath}/sec"
