function __nvm_auto_use_requested_version --argument-names version_file
    test -n "$version_file" || return 1

    read --local requested < "$version_file"
    set requested (string trim -- "$requested")

    test -n "$requested" || return 1
    echo "$requested"
end
