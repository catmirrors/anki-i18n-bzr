all:
	# fetch changes from translators
	bzr merge --pull

	# check the translations are valid
	python check-po-files.py

	# regen translation catalog from source files
	./update-pot.sh

	# upload the updated catalog
	bzr commit -m update
	bzr push

	# update translations in anki folder
	./update-mos.sh
	cp -av qt59/* ../dtop/locale/
