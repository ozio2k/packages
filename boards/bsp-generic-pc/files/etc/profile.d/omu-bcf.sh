# OpenMANET Universal: remind the user when the GW16170 board file is missing.
if [ -e /sys/bus/usb/devices ] && grep -qs '^325b$' /sys/bus/usb/devices/*/idVendor \
   && [ ! -f /lib/firmware/morse/bcf_mm8108_m20_us.bin ]; then
	echo
	echo "  HaLow radio found, but its board file is not installed."
	echo "  Run: omu-bcf install --download   (see: omu-bcf status)"
	echo
fi
