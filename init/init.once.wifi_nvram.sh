#!/vendor/bin/sh
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#
# The stock Wi-Fi board nvram carries a placeholder MAC address shared by
# every unit. Write this unit's copy with the address the bootloader passes,
# for brcmfmac to load through the vendor firmware symlink.

src=/vendor/etc/wifi/buildin/nvram_ap6255.txt
dst=/data/vendor/wifi/brcmfmac43455-sdio.txt
mac=$(getprop ro.boot.wifimac)

case "$mac" in
    [0-9a-fA-F][0-9a-fA-F]:[0-9a-fA-F][0-9a-fA-F]:[0-9a-fA-F][0-9a-fA-F]:[0-9a-fA-F][0-9a-fA-F]:[0-9a-fA-F][0-9a-fA-F]:[0-9a-fA-F][0-9a-fA-F])
        sed "s/^macaddr=.*/macaddr=$mac/" "$src" > "$dst.tmp"
        ;;
    *)
        cp "$src" "$dst.tmp"
        ;;
esac

chmod 0644 "$dst.tmp"
mv "$dst.tmp" "$dst"
