#!/bin/bash
#
# update translation files
#

if [ ! -d "libanki" ]
then
    echo "Please run this from the anki-i18n project root directory"
    exit
fi

all=libanki.files
echo "Updating libanki template..."
for i in ../libanki/anki/{*.py,importing/*.py}
do
    echo $i >> $all
done
xgettext -s --no-wrap --files-from=$all --output=libanki/libanki.pot
rm $all

all=ankiqt.files
echo "Updating ankiqt template..."
for i in ../ankiqt/ankiqt/{*.py,ui/*.py,forms/*.py}
do
    echo $i >> $all
done
xgettext -s --no-wrap --files-from=$all --output=ankiqt/ankiqt.pot
rm $all
