#!/bin/bash


function tsrbd()
{
    if [[ $# != 1 ]]; then
        echo -e "\e[31;1mOnly 1 arg allowed, but $# provided.\e[0m"
        return 1
    fi
    tensorboard --logdir $1
}
