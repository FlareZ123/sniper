# Agent147 finite-search handoff — frozen 14 December 2026

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


## Resume from this result

The exact v3 packet proves **201/202 whole cyclic-order orbits and 1608/1616
orbit/F placements**. The only remaining order is blue **01675342**, red
01234567. All eight F placements remain unresolved. Do not rerun the other
201 orbits to resume this investigation.

The standard-library replay completed with 1576 integer Farkas certificates,
245296 proof nodes, and 261765 contextual certificate uses. Packet SHA-256:
`fa52f4f515166e90bddcc22e5d2c3b9047e24c047de2596c09cd26d3201e3f15`.
The v3 manuscript explains every graph-to-row rule and the limited formal
scope. The separate positional-degree packet exactly rejects eight explicit
integer states in the remaining orbit; that is not whole-orbit coverage.

## Minimal runnable discovery package

The archive [discovery-agent147.tar.gz](../sims/discovery-agent147.tar.gz) preserves the dependency layout:
`degree_descriptor147.py` at its root and the discovery modules under `finite/`.
NumPy and SciPy are needed for discovery; the finished certificate replays
use only Python's standard library. Run discovery with `finite/` as the working
directory. The completed partial checkpoint is [discovery_state147.json.gz](../sims/discovery_state147.json.gz).

Useful entry points:

```text
python3 positive_extension147.py --word 01236745 --out selected-positive.jsonl
python3 positive_extension147.py --word 01465723 --out selected-positive.jsonl
python3 side_extension147.py --word 01675342 --out selected-side.jsonl
python3 suffix_extension147.py --word 01675342 --out selected-suffix.jsonl
python3 window_extension147.py --word 01675342 --out selected-window.jsonl
python3 rotation_suffix147.py
```

The first two commands reconstruct the two additional complete v3 orbit
exclusions. The later commands are unfinished discovery routes, not theorem
replays. `window_extension147.py` writes `last_window147_checkpoint.json`
after each completed F placement. The frozen run did not complete its first
F placement, so it produced no such reusable complete proof. Its last reported
progress was F01, 3000 nodes, 28251 LP calls, and 33 algebraic certificates;
these statistics do not constitute a completed F-case proof.

The focused F07 rotation/suffix run completed in about ten seconds but remained
unresolved. Its completed output is preserved in the compressed checkpoint.
No additional placement has been added to the 1608 count.

## Row systems already explored

`model8.py` generates the base tour, cycle, ordinary positivity, and diagonal
connector rows. `refined8.py` supplies exact Farkas reconstruction and masked
switch cases; `deep8.py` supplies heavy-double and singleton-connectivity
branches. `site_extension147.py` adds the endpoint gap and site-inclusive
degree rules. `advanced_extension147.py` adds the actual-F occupation gate,
empty-tail incident-blue rules, and equality-cycle intersection branches.

`positive_extension147.py` adds individual ordinary connector bounds
w(U)≤c−3, ordinary site/track bounds w(U)≤c−2, and the split-attachment F gate
with w_g+w(U)+w(V)≤2c−4. These rows close 01236745 and 01465723 exactly.

`side_extension147.py` adds all adjacent-fragment sums, including the valid
ordinary-source direction when the other track is F. Together with the
individual and opposite-pair sums, these give the full real two-coordinate
projection for an ordinary connector. The final orbit still survives this
relaxation; simply adding more copies of these scalar rows is not a new route.

`suffix_extension147.py` uses a blue track incident to an F attachment to
force a nonempty suffix at position w_blue−1. It bounds possible suffix exits
and branches on the two linear alternatives for the opposite-tail maximum.
The whole-group version remains weak because it counts all interior vertices
of a possible target group. Its later arithmetic threshold splits still left
all eight placements unresolved.

`degree_descriptor147.py` generates the sharper positional degree windows.
Every descriptor contains literal available paths and a selected affine
upper bound on each ordinary-copy or real-F-tail interval. Its
`validate_descriptor` reconstructs all rows without numerical maximization.
`window_extension147.py` fixes source occupancy, site absences, and capacity
signs by exhaustive integer splits, then applies the degree bound. The
standalone v4 replay prototype checks these `L` and `W` rules, but no complete
new F-placement proof was produced to replay. It is not part of the v3 count.

## Constraints that must be preserved

The current counterexample premises are c≥20 and p−c≥2 at k=9,t=8.
An occupied actual F track does **not** imply w_F≥2, including when its group
is doubled. Only its ordinary blue counterpart forces w_F≥1. The F occupation
gate must use raw connector rows plus occupancy of the other ordinary group.

Site or positional capacity arguments must count the two real F tails with
their actual coordinate conventions, never as w_F−1 vertices. The exact
positional checker counts the first tail's coordinates z≥1 and the second
tail's coordinates z≤w_F−1 separately; possible numerical overlap is counted
twice. Ordinary source-group opposite copies are excluded by parallel-copy
separation, while the source's own copy contributes w_e−2.

All discovery infeasibilities must be reconstructed as positive-integer
Farkas certificates and replayed exactly. The discovery code disables HiGHS
presolve after an observed primal/dual status mismatch; do not promote an
unreconstructed floating-point infeasibility verdict to a proof.

## Additional proved information for the next search

The companion rotation closure certificate uses the already complete 201
orbits: endpoint rotations through middle site positions produce excluded
orders. Hence endpoint neighbors in the final orbit are restricted to its
own F tail, first/last ordinary red tracks, and three sites. Ordinary doubled
red tracks and the opposite F tail are additionally forbidden. Both F tails
are nonempty. The source agent's rotation manuscript records explicit linear
tail lower bounds and stronger endpoint-set separator bounds; in particular
F07 forces both tails to have length at least thirteen at k=9. Every suffix
before position thirteen is therefore nonempty, though a separator using
nine or more prefix vertices is insufficient to contradict 9-connectivity.

These endpoint restrictions were not incorporated into the interrupted
general degree-window search. They are a concrete next refinement, along
with jointly enforcing window capacities across multiple source vertices.
The archive preserves completed partial states and runnable generators so
the successor can start from this remaining obligation rather than repeating
the 201 finished orbit exclusions.
