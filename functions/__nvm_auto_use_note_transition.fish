function __nvm_auto_use_note_transition --argument-names action node_version version_file
    if test "$nvm_auto_use_announce" != yes
        return 0
    end

    switch "$action"
        case activate
            printf "Activated Node %s" "$node_version"
        case switch
            printf "Switched Node (%s => %s)" "$__nvm_auto_use_last_version" "$node_version"
        case deactivate
            printf "Deactivated Node (%s => system)" "$__nvm_auto_use_last_version"
        case restore
            printf "Restored Node (%s => %s)" "$__nvm_auto_use_last_version" "$node_version"
        case '*'
            return 0
    end

    if test -n "$version_file"
        printf " from %s" (__nvm_auto_use_display_version_file "$version_file")
    end

    printf "\n"
end
