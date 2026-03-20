if status is-interactive
    set --query nvm_auto_use_enabled || set --global nvm_auto_use_enabled yes
    set --query nvm_auto_use_announce || set --global nvm_auto_use_announce yes
    set --query nvm_auto_use_fallback || set --global nvm_auto_use_fallback system
    set --query nvm_auto_use_files || set --global nvm_auto_use_files .nvmrc .node-version

    function __nvm_auto_use_on_pwd --on-variable PWD --description "Auto activate Node from version files"
        __nvm_auto_use_handle_pwd
    end

    __nvm_auto_use_handle_pwd
end
