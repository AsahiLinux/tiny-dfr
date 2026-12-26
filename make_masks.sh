#!/bin/bash
set -e

pkgcfg="${PKG_CONFIG:-pkg-config}"

if "${pkgcfg}" --exists systemd; then
    unitdir=$("${pkgcfg}" --variable=systemdsystemunitdir systemd) || exit 1
else
    unitdir="/usr/lib/systemd/system"
fi

echo '' >"${unitdir}/systemd-backlight@backlight:228200000.display-pipe.0.service"
echo '' >"${unitdir}/systemd-backlight@backlight:appletb_backlight.service"
