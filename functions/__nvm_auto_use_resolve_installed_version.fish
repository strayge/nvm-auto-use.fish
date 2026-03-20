function __nvm_auto_use_resolve_installed_version --argument-names requested
    test -n "$requested" || return 1

    if test "$requested" = default
        set --query nvm_default_version || return 1
        set requested $nvm_default_version
    end

    _nvm_list | string match --entire --regex -- (_nvm_version_match $requested) | read --local resolved __

    test -n "$resolved" || return 1
    echo "$resolved"
end
