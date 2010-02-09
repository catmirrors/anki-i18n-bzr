all:
	bzr merge
	./update-template.sh
	./update-mos.sh
	bzr commit -m update
	bzr push
