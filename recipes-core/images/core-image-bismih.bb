SUMMARY = "A small bismih image just capable of allowing a device to boot."

IMAGE_INSTALL = "packagegroup-core-boot ${CORE_IMAGE_EXTRA_INSTALL}"
IMAGE_INSTALL += "packagegroup-bootlinlabs-games"
IMAGE_INSTALL += "packagegroup-core-ssh-openssh"
IMAGE_INSTALL += "openssl"

IMAGE_INSTALL += "usb-gadget-setup"
IMAGE_INSTALL += "kernel-modules"
IMAGE_INSTALL += "iproute2"

IMAGE_FSTYPES = "tar.xz wic.xz"

EXTRA_IMAGE_FEATURES += "nfs-server"
IMAGE_INSTALL:append = " nfs-utils"

LICENSE = "MIT"

# INCOMPATIBLE_LICENSE = "GPLv1" # istenmeyen lisans
inherit extrausers
# PASSWD = "123"
EXTRA_USERS_PARAMS = "\
    useradd -m -p '\$6\$BhypXvUfD5POJBYO\$iD69P/MTxgT/YpKBkX6RDyneKR2ffrvYzxEzlL596/Wt8kexwT6Gi1LTTVNGdTO9L6wAmHFQ5ubUm7oqwfgWW.' bis; \
    useradd -m -p '\$6\$BhypXvUfD5POJBYO\$iD69P/MTxgT/YpKBkX6RDyneKR2ffrvYzxEzlL596/Wt8kexwT6Gi1LTTVNGdTO9L6wAmHFQ5ubUm7oqwfgWW.' tester; \
"
inherit core-image
