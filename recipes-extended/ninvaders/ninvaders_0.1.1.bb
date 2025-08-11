require ninvaders.inc
LICENSE = "GPLv1"
LIC_FILES_CHKSUM = "file://gpl.txt;md5=393a5ca445f6965873eca0259a17f833"
SRC_URI[md5sum] = "97b2c3fb082241ab5c56ab728522622b"
DEPENDS = "ncurses (>= 5.2)"

SRC_URI += "file://joystick-support.patch"