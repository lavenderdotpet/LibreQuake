
mkdir -p ../output && ls | grep \.sav | while read LINE

do
	bash ../scripts/save-to-levelshot-cfg.sh "$LINE"
done

