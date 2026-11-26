trim_spaces() {
    local text="$1"
    text="${text#"${text%%[![:space:]]*}"}"
    text="${text%"${text##*[![:space:]]}"}"
    echo "$text"
}

swap_vars() {
    local text="$1"
    echo "$text" | sed -E 's/\{([a-zA-Z_][a-zA-Z0-9_]*)\}/${\1}/g'
}
