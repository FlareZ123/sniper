#!/bin/sh
# Exact kernel arithmetic replay; split n=22 to avoid monolithic memory growth.
set -eu
src=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
d=$(mktemp -d)
trap 'rm -rf "$d"' EXIT HUP INT TERM
cp "$src/Gessel59.lean" "$d/"
cd "$d"
export LEAN_PATH="$d"
lean --trust=0 -DwarningAsError=true -o Gessel59.olean Gessel59.lean
for n in 17 18 19 20 21; do
  printf 'import Gessel59\nset_option maxRecDepth 10000\nset_option maxHeartbeats 0\ntheorem middle%s : Gessel59.midOK %s = true := by decide +kernel\n#print axioms middle%s\n' "$n" "$n" "$n" > "GesselMid$n.lean"
  lean --trust=0 -DwarningAsError=true "GesselMid$n.lean"
done
for k in 0 5 10 15; do
  printf "import Gessel59\nset_option maxRecDepth 10000\nset_option maxHeartbeats 0\ntheorem middle22_%s : (List.range' %s 5).all (fun k => Gessel59.midBound 22 (k+1) < 1000000) = true := by decide +kernel\n#print axioms middle22_%s\n" "$k" "$k" "$k" > "GesselMid22_$k.lean"
  lean --trust=0 -DwarningAsError=true -o "GesselMid22_$k.olean" "GesselMid22_$k.lean"
done
cat > GesselMid22.lean <<'LEAN'
import GesselMid22_0
import GesselMid22_5
import GesselMid22_10
import GesselMid22_15

theorem middle22 : Gessel59.midOK 22 = true := by
  unfold Gessel59.midOK
  have h : List.range (22-2) = List.range' 0 5 ++ List.range' 5 5 ++ List.range' 10 5 ++ List.range' 15 5 := by decide +kernel
  rw [h]
  simp only [List.all_append, middle22_0, middle22_5, middle22_10, middle22_15, Bool.and_self]
#print axioms middle22
LEAN
lean --trust=0 -DwarningAsError=true GesselMid22.lean
