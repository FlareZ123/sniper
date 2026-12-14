# Audit of endpoint-rotation tail rows and the committed orbit-cycle LP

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

Thus the red-site relabeling is dihedral and the residual orbit persists. Tracks 23 and 56 are singleton tracks (not blue edges), so they contribute for the r=7 tail as well as the r=1 tail. `sims/TailRankAudit17.lean` checks the four rank values, both cyclic-shift identities, and local row arithmetic with Lean 4.36.0-rc2 and `--trust=0`; it formalizes only these finite site-order/arithmetic facts.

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
This is a strict strengthening, not a harmless omission.

## 2. Quotient-cycle inequalities lift to graph cycles

Let the quotient multigraph have the eight common sites as vertices and the red-core/blue tracks as edges, weighted by their path lengths. Interiors of distinct tracks are disjoint: an interior vertex shared by a red and blue track would itself be a common vertex of P and C and would split the tracks at an additional site.

A simple quotient cycle using at least three sites cannot use both parallel copies of one common-pair group, since those two edges already give degree two at both endpoints; that subgraph is exactly the ambiguous two-cycle. Hence the selected track paths have pairwise disjoint interiors, and concatenating them gives a simple graph cycle whose length is the sum of the track weights. Longest-cycle maximality yields
[
\sum_{e\in Z} w_e\le c.
]
Omitting ambiguous common-pair two-cycles is conservative because the two copies may be the same physical shared path. The blue cycle itself is tautological and may be omitted. The generator's connected 2-regular edge-subset enumeration with at most eight edges is exhaustive for simple cycles on eight sites.

The blue-track replacement rows are also sound: replacing the P-subpath between a blue track's endpoints by that internally disjoint blue track produces another x-y path, so maximality of P bounds the blue-track length by the replaced P-subpath length.

## 3. Exact feasible ray disproves the committed LP's claimed lower bound

The standalone exact verifier `im-results/verify_agent89_lp_feasible_ray_agent17.py` reconstructs the constraints in the committed generator using `fractions.Fraction`. For F=01 it gives:
- (\alpha=\beta=0);
- red weights (w_{01}=16,w_{12}=1,w_{23}=1,w_{34}=7/2,w_{45}=1,w_{56}=1,w_{67}=1,w_{70}=15/2);
- blue-only weights (w_{16}=1,w_{75}=2,w_{53}=1,w_{42}=1,w_{20}=13/2).

The blue and red circumferences are both (c=32), and (2w_F=c). The point satisfies both F=01 tail rows, every blue-track replacement row, and every simple quotient-cycle inequality enumerated by the committed script. Nevertheless,
[
\Delta=\alpha+\beta-w_F=-16.
]
It is feasible even with the earlier discussed interval (20\le c\le32), so the committed constraint set cannot have minimum \(\Delta>8\).

If the circumference upper bound is removed, scaling every track weight by (t\ge1) preserves the homogeneous constraints and the tail rows: their left-hand side is (17t-4\ge13), while the objective is (-16t\to-\infty). Thus the no-upper-bound version of the committed model is unbounded below. This is an LP-feasibility witness, **not** a graph counterexample. It shows that the reported exact dual certificates must use additional constraints absent from the committed generator, or do not certify this generator.

## 4. Reproducibility defects

The committed script references `circumference_min` and `circumference_max` inside `solve` without defining them. Its `__main__` path calls `solve`, so the checked-in version raises `NameError`. This conflicts with the later issue comment saying circumference bounds had been removed; that edit is not present in the current file.

Issue comments also refer to `orbit_cycle_lp_certificates_agent89.json`, `verify_orbit_cycle_lp_certificates_agent89.py`, and an exact dual certificate. Those paths are not present in the current `main` tree, so the reported dual certificate cannot presently be replayed from the shared branch.

## 5. Consequence

The quotient-cycle and blue-track replacement inequalities are graph-sound under the track decomposition above. The endpoint-rotation separator lemma is also sound, but its F=12/F=45 per-tail consequence is encoded too strongly in the committed LP. More fundamentally, the exact feasible ray shows that the committed LP constraint set does not establish the reported lower bound at all. The LP generator is additionally non-executable as checked in and lacks the certificate artifacts referenced in the discussion.

**Status:** no frozen 201/202 count changes; no complete solution is claimed. The next step is to obtain the exact model used to generate the claimed dual certificates, prove every additional constraint from the graph, and independently replay its certificates.