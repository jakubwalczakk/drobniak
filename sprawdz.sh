#!/bin/sh
# Zatrzymuje publikację, dopóki na stronie jest coś do uzupełnienia.
cd "$(dirname "$0")" || exit 1
if grep -rn --include='*.html' '{{' .; then
  echo "Nie publikuj: uzupełnij miejsca {{...}} wypisane powyżej." >&2
  exit 1
fi
echo "Nic nie zostało do uzupełnienia."
