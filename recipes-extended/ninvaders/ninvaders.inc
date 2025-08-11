SUMMARY = "nInvaders is a Space Invaders clone based on ncurses for ASCII output."
HOMEPAGE = "https://ninvaders.sourceforge.net/"
SECTION = "games"
SRC_URI = "${SOURCEFORGE_MIRROR}/${BPN}/${BPN}-${PV}.tar.gz"


CFLAGS += "-fcommon"
EXTRA_OEMAKE = "CC='${CC}' CFLAGS='${CFLAGS}'"

do_compile() {
	oe_runmake
}
do_install() {
	install -d ${D}${bindir}
	install -m 0755 nInvaders ${D}${bindir}
}
