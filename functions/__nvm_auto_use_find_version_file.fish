function __nvm_auto_use_find_version_file --argument-names dir
    set -l search_dir $dir

    while true
        for candidate in $nvm_auto_use_files
            if test -f "$search_dir/$candidate"
                echo "$search_dir/$candidate"
                return 0
            end
        end

        set -l parent (path dirname -- "$search_dir")
        if test -z "$parent" -o "$parent" = "$search_dir"
            return 1
        end

        set search_dir $parent
    end
end
