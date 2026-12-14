#!/usr/bin/env bash

set -euxo pipefail

main() {
    if ! command -v kanata &>/dev/null; then
        echo "kanata is not installed"
        exit 1
    fi

    local -r kanata_path=$(dirname "$(realpath "$0")")
    local -r service_file_path="$kanata_path/$(hostname)/kanata.service"

    if [[ ! -f "$service_file_path" ]]; then
        echo "Service file not found for current host: $service_file_path"
        exit 1
    fi

    sudo cp "$service_file_path" /etc/systemd/system/kanata.service
    sudo systemctl daemon-reload
    sudo systemctl enable kanata.service
    sudo systemctl restart kanata.service
}

main
