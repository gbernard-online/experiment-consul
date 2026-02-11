#!/bin/bash

function die {
  [ $# -eq 1 ] && echo "died at stdin line $1" >&2
  exit 1
}

set -e -o pipefail -u || die $LINENO
shopt -s lastpipe || die $LINENO

{ [ $# -eq 0 ] && [ $UID -eq 0 ]; } || die $LINENO

#

. /etc/os-release || die $LINENO

#

[ -r /etc/sudo.conf.default ] || cp --archive --verbose /etc/sudo.conf{,.default} ||
  die $LINENO

if [ "$VERSION_CODENAME" == bookworm ]; then
  echo '8c714b777580faea54a2eb6d5f17ad1d /etc/sudo.conf.default' | md5sum --check --quiet ||
    die $LINENO
else
  echo 'b802577e70ce0df065aa94feb3d0566f /etc/sudo.conf.default' | md5sum --check --quiet ||
    die $LINENO
fi

[ -r /etc/sudoers.default ] || cp --archive --verbose /etc/sudoers{,.default} || die $LINENO

echo 'da8bee36494c904ba767f0dd58920878 /etc/sudoers.default' | md5sum --check --quiet ||
  die $LINENO
