#!/usr/bin/env bash

translate_text_cmd() {
    local line="$1"

    case "$line" in
        "write "*" into "*)
            local args="${line#write }"
            echo "echo ${args%% into *} > ${args#* into }"
            ;;
        "append "*" to "*)
            local args="${line#append }"
            echo "echo ${args%% to *} >> ${args#* to }"
            ;;
        "read top "*" lines of "*)
            local args="${line#read top }"
            echo "head -n ${args%% lines of *} ${args#* lines of }"
            ;;
        "read bottom "*" lines of "*)
            local args="${line#read bottom }"
            echo "tail -n ${args%% lines of *} ${args#* lines of }"
            ;;
        "read "*)
            echo "cat ${line#read }"
            ;;
        "find "*" in "*)
            local args="${line#find }"
            echo "grep -rn --color=always ${args%% in *} ${args#* in }"
            ;;
        "count lines in "*)
            echo "wc -l < ${line#count lines in }"
            ;;
        "sort "*)
            echo "sort ${line#sort }"
            ;;
        "unique lines in "*)
            echo "sort -u ${line#unique lines in }"
            ;;
        "replace "*" with "*" in "*)
            local rest="${line#replace }"
            local old="${rest%% with *}"
            rest="${rest#* with }"
            local new="${rest%% in *}"
            local file="${rest#* in }"
            old="${old#\"}" ; old="${old%\"}"
            new="${new#\"}" ; new="${new%\"}"
            echo "sed -i 's|$old|$new|g' $file"
            ;;
        *)
            return 1
            ;;
    esac
}
