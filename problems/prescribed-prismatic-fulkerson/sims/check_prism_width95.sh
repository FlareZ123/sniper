#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
cp PrismWidth95Core.lean prism_width95_cert.py "$work/"
cd "$work"
{
  printf 'import PrismWidth95Core\n\nnamespace PrismWidth95\n\n'
  python3 prism_width95_cert.py
  cat <<'EOF'
def rows : Array Row := specs.map mkRow

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem certificate_checked : certOK rows = true := by native_decide

theorem widthOne (word : List Nat) (hl : Legal 0 word)
    (hn : word.length >= 5) (ho : word.length % 2 = 1) :
    ∃ x ∈ start, ∃ y, Run 0 x word y ∧ closed y = true :=
  cert_sound rows certificate_checked word hl hn ho

#print axioms widthOne
end PrismWidth95
EOF
} > PrismWidth95.lean
lean -o PrismWidth95Core.olean PrismWidth95Core.lean
LEAN_PATH=. lean PrismWidth95.lean
