#!/bin/bash
set -e

pkgcfg="${PKG_CONFIG:-pkg-config}"
destdir="${DESTDIR:-}"

if "${pkgcfg}" --exists systemd; then
    unitdir=$("${pkgcfg}" --variable=systemdsystemunitdir systemd) || exit 1
else
    unitdir="/usr/lib/systemd/system"
fi

mkdir -p "${destdir}${unitdir}"
echo '' >"${destdir}${unitdir}/systemd-backlight@backlight:228200000.display-pipe.0.service"
echo '' >"${destdir}${unitdir}/systemd-backlight@backlight:appletb_backlight.service"
