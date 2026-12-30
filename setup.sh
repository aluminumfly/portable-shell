mkdir -p /tmp/shell

distros=(
    "arch"
    "ubuntu"
    "debian"
    "kali"
)

if (( $# != 1 )); then
    printf "Usage: setup.sh <distro-name>\n"
    printf "Available distros:\n"
    for d in ${distros[@]}; do
        printf " - %s\n" $d
    done
fi

for d in ${distros[@]}; do
    if [[ ${1} == $d ]]; then
        cp -r ${1} /tmp/shell/

        printf "sudo docker run --rm -it --hostname ${1} ${1}" >> /tmp/shell/${1}/run

        chmod +x /tmp/shell/${1}/run
	    cd /tmp/shell/${1} && docker build -t arch . || sudo docker build -t arch .

	    printf "Temporary portable shell setup finished\nrun: sudo /tmp/shell/${1}/run\n"
    fi
done