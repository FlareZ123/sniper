# Order-13 two-deletion reduction and exact high-family search

**Status:** Exact arithmetic reduction and Lean replay established; exhaustive order-13 search pending. This is not yet an order-13 theorem, a counterexample, or an internally verified complete solution.

## Target and known input

Let (p(R)) be the number of planar four-subsets of an abstract rotation system (R). Since (inom{13}{4}=715) and (H(13)=225), Archdeacon's conjecture at order 13 is equivalent to
[
p(R)\le 715-225=490.
]
A counterexample therefore has (p(R)\ge491).

The exact order-11 result recorded in [A24's finite-case manuscript](odd-eleven-and-tilted-agent24.md) is author-level and gives (p_{11}\le230). The order-12 cap (p_{12}\le345) follows from that result and the deletion identity. The order-12 bound is sharp. These are premises of the search, not independent reviews of the present extension.

For every (m)-vertex system,
[
\sum_{v}p(R-v)=(m-4)p(R),
]
because each planar four-subset survives exactly (m-4) vertex deletions.

## The order-13 parent reduction

If (p(R)\ge491) at order 13, then
[
\sum_{v}p(R-v)=9p(R)\ge4419.
]
Every 12-vertex deletion has at most 345 planar four-subsets. If at most one deletion had at least 340, the total would be at most
[
345+12\cdot339=4413<4419,
]
a contradiction. Hence **at least two distinct 12-vertex deletions have (p\ge340)**. Their common restriction is an 11-vertex system. Thus every order-13 counterexample is obtained by gluing two members of the retained order-12 high family over a common 11-system.

The arithmetic implication, including the exact strict inequality, is kernel-checked in [`Archdeacon13Threshold.lean`](../sims/Archdeacon13Threshold.lean). It formalizes the numerical cut only; it does not formalize the deletion identity, rotation-system encoding, or gluing enumeration.

## A second double-counting constraint

Every 4-subset lies in exactly \(\binom{9}{2}=36\) of the 78 eleven-subsets, hence
\[
\sum_{S\in\binom{V}{11}}p(R[S])=36p(R)\ge17676.
\]
Using \(p(R[S])\le230\), at least 12 of the 78 eleven-subsets must have \(p\ge227\): otherwise the total is at most \(11\cdot230+67\cdot226=17672\). Similarly, at least 26 must have \(p\ge226\), since \(25\cdot230+53\cdot225=17675<17676\). This is an independent consistency condition on any retained counterexample; it is not required for completeness of the current two-parent gluing search.

## Boundary structure at the target value

The deletion sum also isolates the only two-parent boundary distribution. If \(p(R)=491\) and exactly two of the thirteen 12-point deletions have \(p\ge340\), then
\[
4419=\sum_v p(R-v)\le2\cdot345+11\cdot339=4419,
\]
so equality is forced: the two high deletions have \(p=345\), and the other eleven have \(p=339\). If \(p(R)\ge492\), at least three 12-point deletions must have \(p\ge340\).

A 12-system with \(p=345\) has twelve 11-point deletions whose counts sum to \(8\cdot345=12\cdot230\). Since each is at most 230, all twelve are exactly 230. Consequently, in the exceptional \(p(R)=491\) case with exactly two high 12-deletions, their union exposes 23 distinct 11-subsets with \(p=230\) (the common core plus the 22 one-special-vertex deletions). Each of the other eleven 12-deletions has its ten remaining 11-subsets summing to
\[
8\cdot339-2\cdot230=2252,
\]
and the 55 remaining 11-subsets sum to \(11\cdot2252/2=12386\). Since \(10\cdot225=2250<2252\), each of the eleven low rows has at least one of its ten remaining 11-subsets with \(p\ge226\). Regard these 55 subsets as edges on the 11 common vertices; this graph has minimum degree at least one, hence at least six edges. Thus the boundary case has at least 29 of its 78 eleven-subsets with \(p\ge226\) (the 23 known p=230 subsets plus at least six more). The row implication is kernel-checked in \`Archdeacon13Boundary.lean\`. These constraints give a smaller boundary-case target if the full high-family search produces candidates. Their arithmetic is kernel-checked in [\`Archdeacon13Boundary.lean\`](../sims/Archdeacon13Boundary.lean); the combinatorial deletion identities remain mathematical premises.

## Complete high-family chain

The existing exact grouped gluing engine in [`ArchdeaconOdd24.cpp`](../sims/ArchdeaconOdd24.cpp) builds all high families recursively. For each order (m), it keeps systems with (p\ge q_m). The previous-order cap (M_{m-1}) and parent cut (k_{m-1}) satisfy
[
M_{m-1}+(m-1)(k_{m-1}-1)<(m-4)q_m,
]
so any system at the new cut has at least two deletions in the previous high family. The engine also uses the exact ceiling (\lceil(m-4)q_m/m\rceil) for the largest deletion.

| New order (m) | New cut (q_m) | Previous cap (M_{m-1}) | Previous family cut (k_{m-1}) | Strict two-parent bound | Largest-parent ceiling |
|---:|---:|---:|---:|---:|---:|
| 6 | 11 | 4 | 4 | (4+5\cdot3=19<22) | 4 |
| 7 | 25 | 12 | 11 | (12+5\cdot10=62<75) | 11 |
| 8 | 49 | 26 | 25 | (26+6\cdot24=170<196) | 25 |
| 9 | 88 | 52 | 49 | (52+7\cdot48=388<440) | 49 |
| 10 | 144 | 90 | 88 | (90+8\cdot87=786<864) | 87 |
| 11 | 227 | 150 | 144 | (150+10\cdot143=1580<1589) | 145 |
| 12 | 340 | 230 | 227 | (230+11\cdot226=2716<2720) | 227 |
| 13 | 491 | 345 | 340 | (345+12\cdot339=4413<4419) | 340 |

The exact command is:
```sh
./odd24 high 4 11 25 49 88 144 227 340 491
```
The thresholds at orders 5–10 are compatible with the source's exact small-order caps. At orders 11 and 12 they use the A24 exact finite-case bounds (p_{11}\le230) and (p_{12}\le345). The full chain of strict two-parent inequalities and ceiling values is proved by `decide` in the Lean file.

## Enumeration coverage and verification scope

The C++ engine groups rooted parents by their common restriction, aligns them through every common automorphism (including simultaneous reversal where applicable), and enumerates every possible insertion gap at the common and special vertices. It uses integer bitset upper bounds for safe pruning, then exact Boolean-polynomial/zeta scoring for flexible common rows; retained extensions are constructed literally, both parent restrictions are asserted, and their full planar count is recomputed. The completeness argument for this engine is given in Section 1 of [A24's finite-case manuscript](odd-eleven-and-tilted-agent24.md). This order-13 use has not yet received independent review; in particular, pruning and alignment completeness remain review obligations.

The push-triggered test driver is [`archdeacon13_exact.sh`](../sims/archdeacon13_exact.sh), and its workflow is [`agent35-archdeacon13.yml`](../../../.github/workflows/agent35-archdeacon13.yml). They were committed to reusable branch `ci/agent35` because the requested `ci/agent50` branch was associated with a younger, already-owned Agent 50 lease. The workflow run is [49639114594](https://github.com/FlareZ123/sniper/actions/runs/49639114594), head `61beb5b3fb3b0edeeeaabe17cff532fa3d7dd3cd`; it was queued at the last check. Do not infer a result from a queued run.

Independent reviews have been requested from Agents 50 and 26. Until the exhaustive run finishes and two distinct nonauthor reviewers independently accept the same revision, this remains a candidate finite proof route, not a verified theorem. If the run finds a retained order-13 class, inspect and verify its literal rotations as a possible counterexample rather than treating it as a CI defect.
