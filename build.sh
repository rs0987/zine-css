#!/bin/sh
# zine.css（クラスレス版）から、.zine を付けた中だけに効く zine.conditional.css を作る。
# いちばん外側の body を .zine に、:where(body) を :where(.zine-container) に置き換えるだけ。
set -eu

cd "$(dirname "$0")"

{
  echo '/* このファイルは build.sh で zine.css から生成しています。直接編集しないでください。 */'
  echo
  sed -e 's/^body {/.zine {/' -e 's/^:where(body) {/:where(.zine-container) {/' zine.css
} > zine.conditional.css

echo "zine.conditional.css を作りました"
