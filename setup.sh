mkdir /tmp/shell
printf 'FROM archlinux:latest\nRUN yes | pacman -Syu\nRUN yes | pacman -S sudo nano vim\nCMD ["/bin/bash"]' >> /tmp/shell/Dockerfile && printf 'sudo docker run --rm -it --hostname foo arch' >> /tmp/shell/run
chmod +x /tmp/shell/run
cd /tmp/shell && docker build -t arch . || sudo docker build -t arch .
printf 'Temporary portable shell setup finished, run: sudo /tmp/shell/run'
