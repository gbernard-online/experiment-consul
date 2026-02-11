#!/bin/bash

function die {
	[ $# -eq 1 ] && echo "died at stdin line $1" >&2
	exit 1
}

set -e -o pipefail -u || die $LINENO
shopt -s lastpipe || die $LINENO

{ [ $# -eq 0 ] && [ $UID -eq 0 ]; } || die $LINENO

#

[ -d /etc/consul.d.default ] ||
	install --directory --group=consul --owner=consul --verbose /etc/consul.d.default || die $LINENO

[ -r /etc/consul.d.default/consul.hcl ] ||
	cp --archive --verbose /etc/consul.d{,.default}/consul.hcl || die $LINENO

echo '388df37dabb089509ab3f12549693088 /etc/consul.d.default/consul.hcl' | md5sum --check --quiet ||
	die $LINENO
