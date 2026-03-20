function __nvm_auto_use_sync_state
    if not set --query nvm_current_version
        return 0
    end

    set -l active_bin "$nvm_data/$nvm_current_version/bin"
    if not contains -- "$active_bin" $PATH
        set --erase nvm_current_version
    end
end
