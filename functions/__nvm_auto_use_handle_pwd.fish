function __nvm_auto_use_handle_pwd
    status is-interactive || return 0
    test "$nvm_auto_use_enabled" = yes || return 0
    type --query nvm || return 0

    __nvm_auto_use_sync_state

    set -l version_file (__nvm_auto_use_find_version_file "$PWD")
    if test -z "$version_file"
        __nvm_auto_use_restore_fallback
        return $status
    end

    set -l requested (__nvm_auto_use_requested_version "$version_file")
    if test -z "$requested"
        set --erase __nvm_auto_use_last_warning_key
        return 0
    end

    set -l resolved (__nvm_auto_use_resolve_installed_version "$requested")
    if test -z "$resolved"
        __nvm_auto_use_warn_missing_version "$version_file" "$requested"
        return 0
    end

    set -l current (__nvm_auto_use_current_version)
    if test "$current" = "$resolved"
        set --global __nvm_auto_use_last_version "$resolved"
        set --erase __nvm_auto_use_last_warning_key
        return 0
    end

    if nvm use --silent "$requested"
        set -l action activate
        if test -n "$current" -a "$current" != none -a "$current" != system
            set action switch
            set --global __nvm_auto_use_last_version "$current"
        end

        set --global __nvm_auto_use_managed 1
        set --global __nvm_auto_use_applied_version "$resolved"
        set --erase __nvm_auto_use_last_warning_key
        __nvm_auto_use_note_transition "$action" "$resolved" "$version_file"
        set --global __nvm_auto_use_last_version "$resolved"
    end
end
