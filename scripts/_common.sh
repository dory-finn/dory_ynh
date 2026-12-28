#!/bin/bash

install_dory() {
    ynh_setup_source --dest_dir="$install_dir/image" --full_replace

    # Keep the standalone server and its matching Node binary, without a container runtime.
    test -f "$install_dir/image/app/apps/web/server.js"
    test -x "$install_dir/image/usr/local/bin/node"
    if [ -d "$install_dir/app" ]; then
        ynh_safe_rm "$install_dir/app"
    fi
    mv "$install_dir/image/app" "$install_dir/app"
    mv "$install_dir/image/usr/local/bin/node" "$install_dir/node"
    ynh_safe_rm "$install_dir/image"
    chown -R root:"$app" "$install_dir/app" "$install_dir/node"
    chmod -R u=rwX,g=rX,o= "$install_dir/app" "$install_dir/node"
}

configure_dory() {
    ynh_config_add --template="dory.env" --destination="$install_dir/dory.env"
    chmod 600 "$install_dir/dory.env"
    chown root:root "$install_dir/dory.env"
}
