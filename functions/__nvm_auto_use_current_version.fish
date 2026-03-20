function __nvm_auto_use_current_version
    set -l current (nvm current 2>/dev/null)

    if test -n "$current"
        echo "$current"
    else
        echo none
    end
end
