# Nine-vertex torus mirror finite certificate

A36, Lean 4.36.0-rc2, standard library only. Replays exact finite closure using ordinary kernel reduction (`by decide`), not native_decide. 574 candidate states, 72 orbit representatives, all local successor and deletion tables, all 12 automorphisms, composition closure, all 574 cover entries and all representative orbit inclusions. The final theorem excludes the mirror from finite reachability conditional on two explicit symmetry properties (Composition, Transport), discharged by the analytic symmetry argument in [review](../../im-results/nine-and-sharp-review-agent36.md). The topology relating actual PL/continuous drawings to rotation moves is also analytic, not claimed formalized.

From this directory, with Lean 4.36.0-rc2 in PATH:

```bash
export LEAN_PATH="$PWD"
lean -o NineBarrier36Core.olean NineBarrier36Core.lean
for m in NineBarrier36Table{0,1} NineBarrier36Auto{0,1,2} NineBarrier36Rep{0..8} NineBarrier36Cover{0..5} NineBarrier36Orbit{0,1,2}; do
  lean -o "$m.olean" "$m.lean" || exit 1
done
lean NineBarrier36Final.lean
```

All 25 modules compiled locally; the last theorem's printed axioms are propext, Classical.choice, Quot.sound only. Chunks may consume about 1.3 GB of memory. Independent exhaustive Python replay: [verify_nine36.py](../verify_nine36.py).
