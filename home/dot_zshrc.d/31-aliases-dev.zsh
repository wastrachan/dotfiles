# Dev folder selection. Will use $DEV_FOLDER as the base if it is set in the environment.
DEV=${DEV_FOLDER:-"$HOME/Development"}
dev() {
    # Work Projects
    if [[ "$1" == bu* ]]; then
        cd $DEV/Phobio/buzzsaw/
    elif [[ "$1" == ter* ]]; then
        cd $DEV/Phobio/terraform-google-buzzsaw/
    elif [[ "$1" == cha* ]]; then
        cd $DEV/Phobio/buzzsaw-charts/
    elif [[ "$1" == sky* ]]; then
        cd $DEV/Phobio/skyscraper/

    # Personal Projects
    elif [[ "$1" == ho* ]]; then
        cd $DEV/Other/homeserver

    # General Folders
    elif [[ "$1" == "p" ]]; then
        cd $DEV/Phobio/
    elif [[ "$1" == "o" ]]; then
        cd $DEV/Other/
    elif [[ "$1" == "g" ]]; then
        cd $DEV/GamersOutreach/
    elif [[ "$1" == "pu" ]]; then
        cd $DEV/PUCKHATE/
    else
        cd $DEV
    fi
}

# Zed. Open provided directory or current directory if none provided.
zed() {
    if [[ -z "$1" ]]; then
        command zed .
    else
        command zed $1
    fi
}
alias z="zed"

# Kubernetes
alias k="kubectl"
alias kctx="kubectx"
alias kns="kubens"
alias kexec-prod="kubectx gke_buzzsaw-prod_us-east4_prod-cluster; kubectl exec -it deployments/buzzsaw-backend --"
alias kshell-prod="kexec-prod python -u manage.py shell"
alias kexec-staging="kubectx gke_buzzsaw-staging_us-east4_staging-cluster; kubectl exec -it deployments/buzzsaw-staging-backend --"
alias kshell-staging="kexec-staging python -u manage.py shell"
alias kplay-prod="kubectx gke_buzzsaw-prod_us-east4_prod-cluster; kubectl exec -it deployments/buzzsaw-playground -- /bin/bash"
