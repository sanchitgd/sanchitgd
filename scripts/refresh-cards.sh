#!/usr/bin/env bash
# Downloads the cards used in README.md into assets/.
# If a card service is down or answers with an error card, the old copy stays.
set -u

user="sanchitgd"
theme="theme=tokyonight&hide_border=true"
stats="https://github-readme-stats.vercel.app/api"
typing_lines="Java+21+%C2%B7+Spring+Boot+%C2%B7+Microservices;React+%C2%B7+TypeScript+%C2%B7+Next.js+%C2%B7+Angular;Kafka+%C2%B7+RabbitMQ+%C2%B7+GraphQL+%C2%B7+Docker;5.5%2B+years+building+microservices+and+web+apps"

cards=(
  "header|https://capsule-render.vercel.app/api?type=waving&color=0:1a1b27,100:70a5fd&height=170&section=header&text=Sanchit%20Dahatonde&fontColor=ffffff&fontSize=46&fontAlignY=36&desc=Senior%20Java%20Full%20Stack%20Developer&descAlignY=58&descSize=18"
  "footer|https://capsule-render.vercel.app/api?type=waving&color=0:70a5fd,100:1a1b27&height=100&section=footer"
  "typing|https://readme-typing-svg.demolab.com?font=Fira+Code&weight=500&size=20&pause=1200&color=70A5FD&center=true&vCenter=true&width=640&lines=$typing_lines"
  "top-langs|$stats/top-langs/?username=$user&layout=compact&langs_count=6&exclude_repo=p5js_sketch,AGE&card_width=360&$theme"
  "streak|https://streak-stats.demolab.com?user=$user&date_format=M%20j%5B%2C%20Y%5D&$theme"
  "pin-sorting-visualizer|$stats/pin/?username=$user&repo=sorting-visualizer&description_lines_count=3&$theme"
  "pin-tic-tac-toe|$stats/pin/?username=$user&repo=tic-tac-toe&description_lines_count=3&$theme"
  "pin-crumb-orders|$stats/pin/?username=$user&repo=crumb-orders&description_lines_count=3&$theme"
  "pin-daily-leetcode-practise|$stats/pin/?username=$user&repo=daily-leetcode-practise&description_lines_count=3&$theme"
)

mkdir -p assets
for card in "${cards[@]}"; do
  name="${card%%|*}"
  url="${card#*|}"
  tmp="$(mktemp)"
  code="$(curl -s -L --max-time 30 -o "$tmp" -w '%{http_code}' "$url")"
  if [ "$code" = "200" ] && grep -q '<svg' "$tmp" \
    && ! grep -qiE 'something went wrong|could not|rate limit|maximum retries' "$tmp"; then
    mv "$tmp" "assets/$name.svg"
    echo "updated $name"
  else
    rm -f "$tmp"
    echo "kept old $name (HTTP $code)"
  fi
done
