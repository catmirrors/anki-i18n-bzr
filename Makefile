all:
	bzr merge
	./update-template.sh
	./update-mos.sh
	bzr commit -m update
	bzr push
	cp -av /usr/local/Trolltech/Qt-4.8.1/translations/qt_* ../qt/aqt/locale/
	rm  ../qt/aqt/locale/qt_help*
