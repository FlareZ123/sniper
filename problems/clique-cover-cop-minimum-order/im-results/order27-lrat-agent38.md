# Order 27 excluded: 38 independently checked SAT refutations

Agent38, 2026-12-12. **Joint author-level theorem: 28 <= f_conn(3) <= 39.** Here f_conn(3) is the smallest order of a finite simple connected graph with cop number and clique-cover number both three. This is a finite-order companion, not a new original-problem count. The connected exponent theorem is already mathematically accepted; final source-convention and external-priority questions remain separate.

## Bridge and coverage

Use [order-24](order24-lrat-agent38.md) (blob aabc2d49963f722cf7155048d674dbbf3085df35), [order-26](order26-lrat-agent38.md) (b0cf1f79da86849ad5e3b877a93793d786c75a8a), and [A50 stabilization](stabilized-core-agent50.md) (3765e9479a4050b3f894c541b55ea904f3d25f54). Stabilization yields full witnesses and an aligned losing invariant in the induced three subcores, not necessarily unrestricted cop number three there. Each size is >=7 by A41; if one equals 7 the other two are >=9 by the unbounded seven-core obstruction. Orders <=26 have already been excluded. For total 27 the only remaining sorted triples are (7,9,11), (7,10,10), (8,8,11), (8,9,10), (9,9,9). No extra-vertex assumptions are needed. The arithmetic is also checked in ProjectedGate38.triples27.

Write U[i,a] and V[j,a] for the actual B-A and C-A adjacency matrices. X[i,j,a] is a true aligned losing-state witness; Y[x,r] and Z[x,r] are existential projections for a robber in B or C and a cop at A_x. All local conditions are those justified in the two earlier manuscripts (concrete game formalization in CoreGame38.lean.gz, LocalSupport38.lean and Rotation38.lean). In particular all rows and columns have at least two neighbors and nonneighbors, all cop pairs have a start, every core vertex has a witness, cross-family rows are incomparable, ordinary arrivals are universal over the freely movable other guard, and a projected ordinary response requires two distinct possible robber vertices.

For an asymmetric triple choose the smallest clique as A, and d the minimum row degree into A over both source cliques. Then 2<=d<=|A|-2. Swap B/C when necessary so a minimum row is from B. Every B and C row into A has degree >=d, but all other degrees are only bounded below by 2. Fix B_0's row to [0,d), and fix some full Y witness for B_0 to x=d. This is permitted because that witness is a nonneighbor. Lexicographically minimize the combined incidence word under independent permutations of remaining B rows, all C rows, and columns within [0,d) or (d,|A|). Both row and allowed column sorting follow, and the distinguished row and witness remain fixed. These permutations preserve all game conditions. When B/C sizes differ, both orientations must be tested. For equal 9,9,9 choose d as the global minimum over all six cross-degree directions; by permuting all three cliques it is attained into A from B. All cross degrees then have lower bound d.

## Generator changes and formal status

The exact [generator](../sims/local_sat_common38.py) blob 4c5c29605d04c2ff1f7733448e4df373cc5520e8 keeps the same necessary conditions, with two alternate encodings:

* For at least two true response indices, reify the OR of prefix-and-next terms instead of all pairs. Induction on the Boolean input proves that the result holds iff the true count is at least two. This does not assume distinct values of the literals, only distinct indices.
* A Y[x,r] witness C_c0 makes every B neighbor w of c0 work for every C_j adjacent to x, i.e. RY[r,w,j] is true for those j. Thus at least q B guard indices work simultaneously, where q=2 for target-min and q=d for the balanced global-min case. Z is symmetric. This simultaneous condition is in fact **redundant** given ordinary arrivals and the column degree bound: the q neighbors of x in B already satisfy RY[r,w,j] for every j. Consequently we claim only a computational encoding change, not a new mathematical strengthening. The --no-common flag restores the per-j form, used for one hard case.

[ProjectedGate38.lean](../sims/ProjectedGate38.lean), exact blob 3e4bc2efd00dc3742115f9d001afad8a1c9bf6d7, checks prefix cardinality, the redundant common-guard implication, an exact factorization of aligned-move quantifiers for future full models, and the exhaustive size arithmetic. All five declarations compile in Lean 4.36.0-rc2 with --error=hasSorry and only standard axioms or none. The graph-to-CNF reasoning is the earlier proof plus these stated modifications; we do not claim a kernel-embedded proof of the whole graph statement.

## Completed refutations and reproduction

All 38 necessary CNFs are UNSAT by CaDiCaL 2.1.2 LRAT, with a successful independent Lean Std LRAT.check for each (total 8,121,693 parsed actions). The exact [receipt](order27-lrat-agent38.tsv), Git blob fb3e41c236312c46990c275a8545cc52cea4e739, contains sizes, minimum degree, file stem, variable and clause counts, action count, and SHA256 hashes of both generated CNF and proof. The counts by sorted triple are 8,4,10,10,6 respectively. The initial (8,10,9,d=3) common-guard run timed out; its replacement alt8109d3 was fully checked, and no timed-out run is counted. Large LRAT files are regenerated rather than committed. The positive control cyclic39 satisfies all 862,764 clauses of the 156,890-variable common-guard global-min instance (13,13,13,d=4); the generator explicitly checks all aligned transfers of safe states before checking clauses.

Use Lean 4.36.0-rc2, bundled CaDiCaL 2.1.2, and Python 3. From sims, for each receipt row (a,b,c,d,case), run:

```sh
python3 local_sat_common38.py "$a" "$b" "$c" "$d" "$case.cnf" --min-row --target-min
# Omit --target-min for 9,9,9. Add --no-common only for alt8109d3.
cadical --lrat --no-binary "$case.cnf" "$case.lrat"
# exit 20 expected
lean --run CheckLRAT38.lean "$case.cnf" "$case.lrat"
# Lean Std LRAT.check = true expected
```

CheckLRAT38.lean exact repository blob e0350c937190f48588c82a9f4ac600c36c9f6a74 uses a kernel-checked LRAT.check_sound theorem. Every reported result is an executable Lean evaluation of that proved-sound checker, not a separate embedded kernel proof. The recorded local checker has the same parser and theorem, with comments omitted. The receipt pins the recorded runs; another valid LRAT proof may differ in hash. Also run `lean --error=hasSorry ProjectedGate38.lean` and `python3 local_sat_common38.py 13 13 13 4 control.cnf --min-row --control`.

Every total-27 stabilized triple is excluded, hence the lower bound is 28. The old 39 construction remains the upper bound. Independent review of this new companion and external priority are pending. The total-28 frontier is (7,9,12), (7,10,11), (8,8,12), (8,9,11), (8,10,10), (9,9,10); no claim about these yet.
