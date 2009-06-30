#!/bin/bash
#
# build mo files for libanki and ankiqt
#

if [ ! -d "libanki" ]
then
    echo "Please run this from the anki-i18n project root directory"
    exit
fi

echo "libanki..."
for file in libanki/*.po
do
    outdir=$(echo $file | \
        perl -pe 's%.*/(.*)\.po%../libanki/anki/locale/\1/LC_MESSAGES%')
    outfile="$outdir/libanki.mo"
    mkdir -p $outdir
    msgfmt $file --output-file=$outfile
done

echo "ankiqt..."
for file in ankiqt/*.po
do
    outdir=$(echo $file | \
        perl -pe 's%.*/(.*)\.po%../ankiqt/ankiqt/locale/\1/LC_MESSAGES%')
    outfile="$outdir/ankiqt.mo"
    mkdir -p $outdir
    msgfmt $file --output-file=$outfile
done
