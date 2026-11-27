#!/usr/bin/env bash

translate_sys_cmd() {
    local line="$1"

    case "$line" in
        "show processes")
            echo "ps aux"
            ;;
        "find process "*)
            echo "ps aux | grep -i ${line#find process } | grep -v grep"
            ;;
        "stop process "*)
            echo "pkill -f ${line#stop process }"
            ;;
        "run "*" in background")
            local cmd="${line#run }"
            cmd="${cmd% in background}"
            cmd="${cmd#\"}" ; cmd="${cmd%\"}"
            echo "$cmd &"
            ;;
        "run "*)
            local cmd="${line#run }"
            cmd="${cmd#\"}" ; cmd="${cmd%\"}"
            echo "$cmd"
            ;;

        "check disk")
            echo "df -h"
            ;;
        "check memory")
            echo "free -h"
            ;;
        "make executable "*)
            echo "chmod +x ${line#make executable }"
            ;;
        "wait "*" seconds" | "wait "*" second")
            local sec
            sec=$(echo "$line" | awk '{print $2}')
            echo "sleep $sec"
            ;;

        "install package "*)
            echo "sudo dnf install -y ${line#install package }"
            ;;
        "remove package "*)
            echo "sudo dnf remove -y ${line#remove package }"
            ;;
        "update system")
            echo "sudo dnf upgrade --refresh -y"
            ;;
        "start service "*)
            echo "sudo systemctl start ${line#start service }"
            ;;
        "stop service "*)
            echo "sudo systemctl stop ${line#stop service }"
            ;;
        "restart service "*)
            echo "sudo systemctl restart ${line#restart service }"
            ;;

        "download "*" as "*)
            local args="${line#download }"
            echo "curl -L ${args%% as *} -o ${args#* as }"
            ;;
        "fetch "*)
            echo "curl -s ${line#fetch }"
            ;;
        "ping "*)
            echo "ping -c 4 ${line#ping }"
            ;;
        "show open ports")
            echo "ss -tulpn"
            ;;

        "pack "*" into "*)
            local args="${line#pack }"
            echo "tar -czf ${args#* into } ${args%% into *}"
            ;;
        "unpack "*)
            echo "tar -xzf ${line#unpack }"
            ;;

        *)
            return 1
            ;;
    esac
}
