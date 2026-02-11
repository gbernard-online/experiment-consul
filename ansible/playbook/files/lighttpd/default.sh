#!/bin/bash

function die {
	[ $# -eq 1 ] && echo "died at stdin line $1" >&2
	exit 1
}

set -e -o pipefail -u || die $LINENO
shopt -s lastpipe || die $LINENO

{ [ $# -eq 0 ] && [ $UID -eq 0 ]; } || die $LINENO

#

[ -r /etc/lighttpd/lighttpd.conf.default ] ||
	cp --archive --verbose /etc/lighttpd/lighttpd.conf{,.default} || die $LINENO

echo 'e6d610336c8fba0a7c5e6fb725b8e998 /etc/lighttpd/lighttpd.conf.default' | md5sum --check --quiet ||
	die $LINENO
