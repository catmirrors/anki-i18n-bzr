all:
	bzr merge --pull
	./update-pot.sh
	./update-mos.sh
	bzr commit -m update
	bzr push
	cp -av qt59/* ../dtop/locale/
