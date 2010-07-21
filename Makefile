all:
	bzr merge
	./update-template.sh
	./update-mos.sh
	sed -i 's/Strg/Ctrl/g' ankiqt/de.po
	bzr commit -m update
	bzr push
