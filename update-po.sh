#!/bin/bash

if [ ! -d "anki" ]
then
    echo "Please run this from the anki-i18n project root directory"
    exit
fi

if [ "$1" = "" ]; then
    echo "provide lang name to update po file (eg 'ja')"
    exit 1
fi

echo "updating $1.po"
msgmerge --no-wrap -U --backup off "anki/$1.po" anki/anki.pot
