function __nvm_auto_use_display_version_file --argument-names version_file
    if test -z "$version_file"
        return 1
    end

    path basename -- "$version_file"
end
