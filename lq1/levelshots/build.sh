EXTENSION=jpg

cd saves && ../scripts/run-save-to-level-cfg-on-folder.sh && cd .. && ./scripts/make-render-config.sh && ./scripts/make-levelshots.sh && ./scripts/apply-overlay.sh && cd output/ && ../scripts/compress.sh

ls | grep \.$EXTENSION | while read LINE
do
	mv "$LINE" ../
done

cd ../

./scripts/clean-up.sh

