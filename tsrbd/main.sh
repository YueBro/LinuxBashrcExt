#!/bin/bash


function tsrbd()
{
    if [[ $# != 1 ]]; then
        echo -e "\e[31;1mOnly 1 arg allowed, but $# provided.\e[0m"
        return 1
    fi
    HOST_IP=$(ip route show default | awk '{print $9}')
    echo -e "Remote accessible: \033[1;32mhttp://$HOST_IP:6006\033[0m"

    tensorboard --logdir $1 --host 0.0.0.0 --port 6006
}
