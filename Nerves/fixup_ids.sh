#!/bin/sh

if [ ! -z $USER_ID ]; then
  usermod -u "$USER_ID" br-user
fi

if [ ! -z $GROUP_ID ]; then
  groupmod -g "$GROUP_ID" br-user
fi

exec sudo -u br-user "$@"

