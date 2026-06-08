#!/usr/bin/env bash

# Progress Bar of Year.
#
# By skalnik (https://skalnik.com), adapted from Mucahit (http://github.com/mucahit)
#
# <xbar.title>Progress Bar of Year</xbar.title>
# <xbar.version>v1</xbar.version>
# <xbar.author>skalnik</xbar.author>
# <xbar.author.github>skalnik</xbar.author.github>
# <xbar.desc>Progress Bar of Year. Watch the year progress and be mindful of the passage of time</xbar.desc>
# <xbar.dependencies>bash</xbar.dependencies>

width=20
fill_char="█"
empty_char="░"

bitbar="size=11 color=white font='Berkeley Mono'"

now=$(date +%s)

Y_start=$(date -j 01010000 +%s)
Y_end=$(date -jr "$Y_start" -v +1y +%s)
Y_progress=$(
    echo "($now - $Y_start) * 100 / ($Y_end - $Y_start)" | bc -l
)

round() { printf %.0f "$1"; }

progress() {
    filled=$(round "$(echo "$1 * $width / 100" | bc -l)")
    empty=$((width - filled))

    # seq will print out start number and default counts to 1, so `0` actually
    # prints out 2 chars, lets skip it if we want 0
    if [ "$filled" -gt "0" ]; then
      printf "$fill_char%0.s" $(seq "$filled")
    fi
    if [ "$empty" -gt "0" ]; then
      printf "$empty_char%0.s" $(seq "$empty")
    fi
}

echo "$(progress "$Y_progress") | $bitbar"
echo ---

echo "Year: $(round "$Y_progress")%"
echo "$(progress "$Y_progress") | $bitbar"
