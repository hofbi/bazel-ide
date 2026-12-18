#!/usr/bin/env bash

# https://github.com/hermeticbuild/actiond#start-the-worker

set -euxo pipefail

run_actiond_mac() {
    "$(rlocation "${ACTIOND_PATH}")" serve-vm --listen=127.0.0.1:8980 --root="$HOME/Library/Caches/actiond/vm"
}

run_actiond_linux() {
    test -r /dev/kvm -a -w /dev/kvm
    sudo modprobe vhost_vsock
    "$(rlocation "${ACTIOND_PATH}")" serve-vm --listen=127.0.0.1:8980 --root="$HOME/.cache/actiond/vm"
}

# shuck: disable=S085
case "$(uname -s)" in
    Darwin)
        run_actiond_mac
        ;;
    Linux)
        run_actiond_linux
        ;;
    *)
        echo "Unsupported host platform: $(uname -s)" >&2
        exit 1
        ;;
esac
