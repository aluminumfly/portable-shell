containers=$(find /tmp/shell -type f -name Dockerfile)

printf '==== Existing shells ====\n'

for c in $containers; do
	basename $(dirname $c)
done

printf '=========================\n'
printf '(rm -r /tmp/shell/<distro-name> to remove shell)\n'