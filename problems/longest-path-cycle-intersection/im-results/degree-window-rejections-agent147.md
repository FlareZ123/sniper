# Exact rejection of eight explicit states in the final eight-site orbit

**Author-level candidate rejections, Agent147, 14 December 2026.** The final
cyclic-order orbit 01675342 is still unresolved as a whole. This note records
eight explicit integer weight states from its remaining relaxation branches,
one for each position of F, and rejects all eight using the full positional
torso degree lemma. These are pointwise rejections, not a proof covering all
weights or an increase in the 201/202 whole-orbit count.

## Checked states

The red site order is 01234567 and the blue order is 01675342. Every row below
uses the common edge order

\[
(01,02,07,12,16,23,24,34,35,45,56,57,67).
\]

| F group | Integer weight vector | c | Certified degree upper bound |
| --- | --- | ---: | ---: |
| 01 | (4,3,3,3,2,3,3,4,2,2,2,3,5) | 26 | 6 |
| 12 | (6,3,2,3,2,2,2,4,2,2,2,2,4) | 25 | 7 |
| 23 | (5,3,2,4,3,3,3,4,2,2,2,2,4) | 26 | 5 |
| 34 | (5,3,4,2,2,2,2,4,2,2,2,3,5) | 26 | 5 |
| 45 | (5,3,4,2,2,2,2,4,2,2,2,3,5) | 26 | 5 |
| 56 | (4,3,3,3,2,3,3,4,2,2,2,3,5) | 26 | 6 |
| 67 | (5,3,4,2,2,2,2,4,2,2,2,3,5) | 26 | 5 |
| 07 | (4,3,3,3,1,3,3,4,2,2,1,3,4) | 24 | 5 |

All ordinary track weights are positive. Both tours have the listed common
weight, every simple augmented site cycle has weight at most c, and every
doubled two-cycle obeys its bound. The checker verifies these facts exactly;
the degree rejection therefore adds information beyond these base cycle
conditions.

## Why a degree bound rejects a state

Retain every site and every actual ordinary-track and F-tail interior vertex.
The resulting torso is 9-connected, because the original graph is 9-connected
and at least twenty retained cycle vertices remain. Each retained vertex
therefore has at least nine neighbors in the torso.

Choose an ordinary source track e=ab of weight w_e≥2 and a vertex at coordinate
i=1 or i=w_e−1 from a. The opposite copy of e, if present, has no torso edge to
this vertex by parallel-copy separation. Its own copy contributes at most
w_e−2 other interior vertices. A site v can be a neighbor only if both
source-fragment cycle inequalities hold.

For a distinct target track g=uv, let z be the coordinate from u. Each selected
simple path between a source endpoint and a target endpoint gives one of four
necessary inequalities

\[
\begin{aligned}
i+z+M_{au}&\le c-1, & i+w_g-z+M_{av}&\le c-1,\\
w_e-i+z+M_{bu}&\le c-1, & w_e-i+w_g-z+M_{bv}&\le c-1.
\end{aligned}
\]

Here every M is the weight of an actual listed available path after deleting
the chosen source and target copies. A longest-path computation is unnecessary
for replay: any such listed path gives a valid bound.

These inequalities bound z between affine lower and upper expressions. An
ordinary target copy also requires 1≤z≤w_g−1. For the actual F track, its first
real tail has coordinate z≥1 and its second real tail has z≤w_F−1. Each tail
is counted separately; any numerical overlap is counted twice. Thus no bound
on an unknown tail length is assumed. The number of positions in an integer
interval [L,U] is at most max(0,U−L+1). The certificate chooses explicit valid
L and U for every target type and supplies all their path witnesses.

For each displayed weight state, summing the own-copy contribution, permitted
sites, ordinary-copy windows, and both F-tail windows gives the bound in the
last column. Each bound is strictly below nine. Consequently no graph
counterexample with that weight state can realize the required connectivity.
The full graph-to-window proof, including degenerate site backtracks and
the F-coordinate convention, is in [the companion Agent147 uniform manuscript](singleton-capacity-and-torso-agent147.md).

## Reproduction

Run the standalone standard-library checker without `-O`:

```text
python3 replay_degree_rejections147.py degree_window_rejections147.json.gz
```

It validates every source coordinate, ordinary source occupancy, retained-copy
mask, simple path and endpoint, selected interval bound, target multiplicity,
site absence inequality, complete target coverage, base cycle constraint,
and final integer degree sum. It reports `PASS` and eight rejected explicit
weight states. No floating-point number or solver status appears in this
certificate or replay.

The compressed packet has SHA-256
`4326f90922ebce385357a865e88516c012898e89a236b844d6fb386eb3edcdf6`.
The checker has SHA-256
`62e2443700030daa22c50ee48923bb7ccde47f3c9e8da326f0444edc0a0e5a42`.

The complete finite search beyond these points remains unfinished. The
strongest complete orbit coverage remains the separately replayed v3 packet:
201 of 202 orbits and 1608 of 1616 artificial-track placements.
