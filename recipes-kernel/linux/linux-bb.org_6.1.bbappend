FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-Add-nunchuk-driver.patch"
SRC_URI += "file://0002-Add-i2c1-and-nunchuk-nodes-in-dts.patch"
SRC_URI += "file://usb-gadget-dts.patch"
SRC_URI += "file://defconfig"
SRC_URI += "file://bismih.dts"


do_configure:prepend() {
    cp ${WORKDIR}/bismih.dts ${S}/arch/arm64/boot/dts/ti/k3-am67a-bismih.dts
    # if ! grep -q "k3-am67a-bismih.dtb" ${S}/arch/arm64/boot/dts/ti/Makefile; then
    #     echo "dtb-\$(CONFIG_ARCH_K3) += k3-am67a-bismih.dtb" >> ${S}/arch/arm64/boot/dts/ti/Makefile
    # fi
}
