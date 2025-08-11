FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SUMMARY = "BeagleBoard.org U-Boot"

COMPATIBLE_MACHINE = "bismih.*"


PV = "2023.04"

BRANCH:bismih = "v2023.04-ti-09.02.00.009-BeagleY-AI-Production"
BRANCH:bismih-k3r5 = "v2023.04-ti-09.02.00.009-BeagleY-AI-Production"
SRCREV:bismih = "93735daa6fe024304934d5a5e93ab05a06abf1a8"
SRCREV:bismih-k3r5 = "93735daa6fe024304934d5a5e93ab05a06abf1a8"


SRC_URI += "file://am67a_bismih_a53.config"
SRC_URI += "file://am67a_bismih_r5.config"

SRC_URI += "file://k3-am67a-bismih.dts"
SRC_URI += "file://k3-am67a-r5-bismih.dts"
SRC_URI += "file://k3-am67a-bismih-u-boot.dtsi"

do_configure:prepend() {
    cp ${WORKDIR}/k3-am67a-bismih.dts ${S}/arch/arm/dts/k3-am67a-bismih.dts
    cp ${WORKDIR}/k3-am67a-r5-bismih.dts ${S}/arch/arm/dts/k3-am67a-r5-bismih.dts
    cp ${WORKDIR}/k3-am67a-bismih-u-boot.dtsi ${S}/arch/arm/dts/k3-am67a-bismih-u-boot.dtsi

    cp ${WORKDIR}/am67a_bismih_a53.config ${S}/configs/am67a_bismih_a53.config
    cp ${WORKDIR}/am67a_bismih_r5.config ${S}/configs/am67a_bismih_r5.config


}