NAME_WITH_EXT="$(basename "$1")"
MAP="$(grep "" -m 20 -n "$NAME_WITH_EXT" | grep 20: | cut -d ':' -f 2)"
ORIGIN="$(grep origin "$NAME_WITH_EXT" | head -n1 | cut -d '"' -f 4)"
ANGLES="$(grep v_angle "$NAME_WITH_EXT" | head -n1 | cut -d '"' -f 4)"

echo map "$MAP.bsp;wait-multi" > "$MAP.cfg"

echo "noclip;notarget;wait-multi;setpos $ORIGIN $ANGLES" >> "$MAP.cfg"

echo "wait-multi;clear;screenshot" >> "$MAP.cfg"

echo ""$NAME_WITH_EXT" converted to "$MAP.cfg""

mkdir -p ../output/cfg

mv "$MAP.cfg" ../output/cfg

echo "exec levelshots/output/cfg/"$MAP.cfg"" >> "../output/levels.txt"


# script by eukara & lavender.pet
# use this on a idtech2 .sav file to make a levelshot config
# the script grabs the origin and view angle the player was in in the save
# and turns it into a setpos command while also setting the map and screenshot command
