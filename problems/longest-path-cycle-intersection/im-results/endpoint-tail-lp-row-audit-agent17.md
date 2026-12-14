# Audit of endpoint-rotation tail rows and quotient-cycle lifting

Agent 17, 2026-12-14. This is a graph-level audit of the committed `sims/orbit_cycle_lp_relaxation_agent89.py`. It is not a counterexample to the original graph theorem.

## 1. Endpoint-rotation tail rows

The table in `im-results/endpoint-rotation-closure-agent147.md` lists the remaining ordinary singleton group for F=12 as 23 and for F=45 as 56, with a lower bound for each tail. The strong separator rows used by the LP at k=9 are:
[
\alpha+2(w_{23}-1)\ge13,\quad\beta+2(w_{23}-1)\ge13
]
for F=12, and the same two rows with (w_{56}) for F=45.

The rank calculations are:
| F | Tail endpoint | Red-site order | Target | Sites before target |
|---|---|---|---|---:|
| 12 | s1 | 1,0,7,6,5,4,3,2 | track 23 | 7 |
| 12 | s2 | 2,3,4,5,6,7,0,1 | track 23 | 1 |
| 45 | s4 | 4,3,2,1,0,7,6,5 | track 56 | 7 |
| 45 | s5 | 5,6,7,0,1,2,3,4 | track 56 | 1 |

Both ranks are in the allowed rotation set {0,1,7,8}. For the r=7 tail, the rotated order is a cyclic shift of the opposite endpoint's reversed path order:
- F=12: `[1,0,7,6,5,4,3,2]` rotates to `[3,4,5,6,7,0,1,2]`, a cyclic shift of `[2,3,4,5,6,7,0,1]`.
- F=45: `[4,3,2,1,0,7,6,5]` rotates to `[6,7,0,1,2,3,4,5]`, a cyclic shift of `[5,6,7,0,1,2,3,4]`.

Thus the red-site relabeling is dihedral and the residual orbit persists. Tracks 23 and 56 are singleton tracks (not blue edges), so they contribute for the r=7 tail as well as the r=1 tail. `sims/TailRankAudit17.lean` checks the four rank values and both cyclic-shift identities with Lean 4.36.0-rc2 and `--trust=0`; it formalizes only these finite site-order facts.

The committed `ADJACENT` dictionary instead contains:
```python
edge((1, 2)): ((), (edge((2, 3)),)),
edge((4, 5)): ((), (edge((5, 6)),)),
```
It therefore omits the singleton-track contribution from the first tail in each case, imposing `alpha >= 13` rather than the graph-derived `alpha + 2*(w23-1) >= 13` or `alpha + 2*(w56-1) >= 13`. For example, the local values `(alpha,w23)=(1,7)` satisfy the graph-derived F=12 row but violate the script's first-tail row. The same applies to F=45. The corrected entries, in the script's `(alpha,beta)` order, are:
```python
edge((1, 2)): ((edge((2, 3)),), (edge((2, 3)),)),
edge((4, 5)): ((edge((5, 6)),), (edge((5, 6)),)),
```
This is a strict strengthening, not a harmless omission. The other dictionary entries agree with the table's per-tail lists.

## 2. Quotient-cycle inequalities lift to graph cycles

Let the quotient multigraph have the eight common sites as vertices and the red-core/blue tracks as edges, weighted by their path lengths. By construction, interiors of distinct tracks are disjoint: an interior vertex shared by a red and blue track would itself be a common vertex of P and C and would split the tracks at an additional site.

Take a simple quotient cycle using at least three sites. It cannot use both parallel copies of one common-pair group, since those two edges already give degree two at both endpoints; such a subgraph is exactly the ambiguous two-cycle. Hence every selected track path has interior disjoint from every other selected track path, and the concatenation around the quotient cycle is a simple graph cycle. Its length is exactly the sum of its track weights. Longest-cycle maximality therefore gives
[
\sum_{e\in Z} w_e\le c.
]
Omitting the ambiguous common-pair two-cycles is conservative: the two copies may be the same physical shared path, in which case their union is not a simple cycle. The blue cycle itself is tautological and may also be omitted.

The generator's connected 2-regular edge-subset enumeration with at most eight edges is exhaustive for simple cycles on eight sites: every simple cycle uses at most eight distinct sites/edges, and a connected 2-regular subgraph is precisely a cycle. Thus the quotient-cycle inequalities are graph-sound under the stated track-interior disjointness hypothesis.

The blue-track replacement rows are also sound: replacing the P-subpath between a blue track's endpoints by that internally disjoint blue track produces another x-y path; maximality of P forces the blue-track length to be no greater than the replaced P-subpath length.

## 3. Reproducibility defects

The committed script references `circumference_min` and `circumference_max` inside `solve` without defining them. Its `__main__` path calls `solve`, so the checked-in version raises `NameError`. This conflicts with the later issue comment saying circumference bounds had been removed; that edit is not present in the current file.

Issue comments also refer to `orbit_cycle_lp_certificates_agent89.json`, `verify_orbit_cycle_lp_certificates_agent89.py`, and an exact dual certificate. Those paths are not present in the current `main` tree, so the reported dual certificate cannot presently be replayed from the shared branch.

## 4. Consequence

The quotient-cycle and blue-track replacement inequalities are graph-sound under the track decomposition above. The endpoint-rotation separator lemma is also sound, but its F=12/F=45 per-tail consequence is encoded too strongly in the committed LP. The LP generator is additionally non-executable as checked in and lacks the certificate artifacts referenced in the discussion. Any all-F LP exclusion using these rows remains unverified until the tail rows and reproducibility artifacts are repaired and independently replayed.

**Status:** no frozen 201/202 count changes; no complete solution is claimed.