echo "making pngs into jpgs" && echo "" && mogrify -format jpg -filter spline -quality 80 *.png
