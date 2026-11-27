#!/usr/bin/env bash

translate_logic_cmd() {
    local line="$1"

    case "$line" in
        # --- MATH ---
        "add "*" to "*)
            local args="${line#add }"
            echo "((${args#* to } += ${args%% to *}))"
            ;;
        "subtract "*" from "*)
            local args="${line#subtract }"
            echo "((${args#* from } -= ${args%% from *}))"
            ;;
        "multiply "*" by "*)
            local args="${line#multiply }"
            echo "((${args%% by *} *= ${args#* by *}))"
            ;;

        # --- CONDITIONALS (if / otherwise / end) ---
        "if file "*" exists then")
            local target="${line#if file }"
            echo "if [ -f ${target% exists then} ]; then"
            ;;
        "if folder "*" exists then")
            local target="${line#if folder }"
            echo "if [ -d ${target% exists then} ]; then"
            ;;
        "if command "*" is installed then")
            local cmd="${line#if command }"
            echo "if command -v ${cmd% is installed then} >/dev/null 2>&1; then"
            ;;
        "if "*" equals "*" then")
            local cond="${line#if }"
            cond="${cond% then}"
            echo "if [[ \"${cond%% equals *}\" == ${cond#* equals } ]]; then"
            ;;
        "if "*" is greater than "*" then")
            local cond="${line#if }"
            cond="${cond% then}"
            echo "if (( ${cond%% is greater than *} > ${cond#* is greater than *} )); then"
            ;;
        "otherwise")
            echo "else"
            ;;
        "end")
            echo "fi"
            ;;

        # --- LOOPS (repeat / for each / done) ---
        "repeat "*" times")
            local count="${line#repeat }"
            echo "for ((_i=0; _i<${count% times}; _i++)); do"
            ;;
        "for each file in "*" do")
            local dir="${line#for each file in }"
            echo "for file in ${dir% do}/*; do"
            ;;
        "done")
            echo "done"
            ;;

        *)
            return 1
            ;;
    esac
}
