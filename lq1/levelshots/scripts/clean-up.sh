EXTENSION=png

mkdir -p ./output
echo "cleaning up files"

ls | grep \.$EXTENSION | while read LINE
do
	mv "$LINE" "output/"
done

rm -r output/

rm render-levelshots.cfg

cd ../

rm pak0.pak

cd ../

rm id1

