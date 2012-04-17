all:
	bzr merge
	./update-template.sh
	./update-mos.sh
	sed -i.bak 's/Strg/Ctrl/g' ankiqt/de.po
	rm ankiqt/de.po.bak
	bzr commit -m update
	bzr push
	cp -av /Developer/Applications/Qt/translations/qt_* ../qt/aqt/locale/
	rm  ../qt/aqt/locale/qt_help*
