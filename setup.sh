mkdir /tmp/shell
printf 'sudo docker run --rm -it --hostname foo arch' >> /tmp/shell/run

cp arch/Dockerfile /tmp/shell/
chmod +x /tmp/shell/run
cd /tmp/shell && docker build -t arch . || sudo docker build -t arch .

printf 'Temporary portable shell setup finished, run: sudo /tmp/shell/run'
