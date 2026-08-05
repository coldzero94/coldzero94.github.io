#!/bin/bash
# 콘텐츠 수정 후 PDF 재생성: ./build-pdfs.sh
cd "$(dirname "$0")"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
gen() { "$CHROME" --headless --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 --print-to-pdf="$PWD/$2" "file://$PWD/$1" 2>/dev/null && echo "✓ $2"; }
gen resume.html     chanyoung-lee-resume-ko.pdf
gen resume-en.html  chanyoung-lee-resume-en.pdf
gen portfolio.html  chanyoung-lee-portfolio-ko.pdf
gen en.html         chanyoung-lee-portfolio-en.pdf
