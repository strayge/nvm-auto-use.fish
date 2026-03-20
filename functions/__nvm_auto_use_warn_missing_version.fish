function __nvm_auto_use_warn_missing_version --argument-names version_file requested
    set -l active (__nvm_auto_use_current_version)
    set -l key "$version_file|$requested|$active"

    if set --query __nvm_auto_use_last_warning_key
        if test "$__nvm_auto_use_last_warning_key" = "$key"
            return 0
        end
    end

    printf "nvm-auto-use: requested Node %s in %s is not installed; active version remains %s\n" "$requested" (__nvm_auto_use_display_version_file "$version_file") "$active" >&2
    set --global __nvm_auto_use_last_warning_key "$key"
end
