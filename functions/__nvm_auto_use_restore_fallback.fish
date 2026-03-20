function __nvm_auto_use_restore_fallback
    set -l had_managed_version 0
    if set --query __nvm_auto_use_applied_version
        set had_managed_version 1
    end

    __nvm_auto_use_sync_state

    if not set --query __nvm_auto_use_managed
        set --erase __nvm_auto_use_last_warning_key
        return 0
    end

    if test "$__nvm_auto_use_managed" != 1
        set --erase __nvm_auto_use_last_warning_key
        return 0
    end

    if not set --query __nvm_auto_use_applied_version
        set --erase __nvm_auto_use_managed __nvm_auto_use_last_warning_key
        return 0
    end

    set -l current (__nvm_auto_use_current_version)
    if test "$current" = none
        set -l current "$__nvm_auto_use_applied_version"
    end

    if test "$current" != "$__nvm_auto_use_applied_version"
        set --erase __nvm_auto_use_managed __nvm_auto_use_applied_version __nvm_auto_use_last_warning_key
        return 0
    end

    switch "$nvm_auto_use_fallback"
        case none
            set --query __nvm_auto_use_last_version &&
                __nvm_auto_use_note_transition deactivate system ""
            set --erase __nvm_auto_use_managed __nvm_auto_use_applied_version __nvm_auto_use_last_warning_key
            return 0
        case default
            if set --query nvm_default_version
                set -l default_version (__nvm_auto_use_resolve_installed_version default)
                if test -n "$default_version"
                    if test "$current" != "$default_version"
                        nvm use --silent default || return 1
                    end
                    __nvm_auto_use_note_transition restore "$default_version" ""
                    set --global __nvm_auto_use_last_version "$default_version"
                    set --erase __nvm_auto_use_managed __nvm_auto_use_applied_version __nvm_auto_use_last_warning_key
                    return 0
                end
            end
    end

    if test "$had_managed_version" = 1
        if set --query nvm_current_version
            _nvm_version_deactivate "$nvm_current_version"
        end
        __nvm_auto_use_note_transition deactivate system ""
        set --erase nvm_current_version
    end

    set --global __nvm_auto_use_last_version system

    set --erase __nvm_auto_use_managed __nvm_auto_use_applied_version __nvm_auto_use_last_warning_key
end
