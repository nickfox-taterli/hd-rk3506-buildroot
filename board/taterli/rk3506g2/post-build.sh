#!/bin/sh
# Dropbear -R creates the host key in writable UBIFS at first use.
set -eu
target=${1:?Buildroot target directory required}
install -d -m 755 "$target/data" "$target/var/lib"
# Never put an SSH client private key in an image.
rm -f "$target/root/.ssh/id_ed25519"
# The external toolchain ships Fortran and OpenMP runtimes; nothing on
# the target links them, and the UBI image must stay inside the RAM
# rescue window.
rm -f "$target"/usr/lib/libgfortran.so* "$target"/usr/lib/libgomp.so*
