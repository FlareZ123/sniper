# Seven-spoke nonmajority branches: cut degree at most 16

Author-level exact computational companion theorem, independent review pending. This strengthens the [high-degree result](q1-seven-spoke-high-agent36.md) by excluding all degrees 17 through 23. No change to the original Q1 source-priority HOLD or problem count.

## Proof reduction

Use the notation of the high-degree seven-spoke theorem and the [six-spoke exact proof chain](q1-six-mixed-degree12-agent36.md). The boundary size is seven, so the centered inequality is

```
(1-14/d+7 epsilon) G_xx <= phi(deg x)-phi(d).
```

All other local Green, saturated-row, cubic-signature, Schur-cap, pair and partial-shorting formulas used in the six-spoke proof have the same form, with seven boundary coordinates, branch length 7m/d, integral m and 7m/d. The seven-spoke replay directly specializes these gates, retaining exact finite epsilon intervals and using rational energy certificates for every shorting rejection. In particular every first-layer incidence type is (full degree, incidence vector, bundle labels, opposite signature, cap, epsilon interval, known diagonal formulas). For independent cubic A, opposite signatures are defined at all incidences.

The boundary gate leaves the following cases. Counts refer to actual canonical boundary patterns, not raw labeled graphs.

| d | Boundary | Individual star+cap | Pair-compatible | First-layer structural covers | Complete multiplicity leaves | Fully exposed rejected | Residuals |
|---|---:|---:|---:|---:|---:|---:|---:|
| 23 | 1 | 1 | 1 | 2 | 0 | 0 | 0 |
| 22 | 1 | 1 | 1 | 3 | 0 | 0 | 0 |
| 21 | 5 | 4 | 2 | 4 | 0 | 0 | 0 |
| 20 | 4 | 1 | 1 | 17 | 3 | 3 | 0 |
| 19 | 6 | 1 | 1 | 17 | 4 | 4 | 0 |
| 18 | 25 | 3 | 3 | 30 | 27 | 8 | 19 |

At d=21 the extra pair-compatible pattern is a direct cubic matching; generic incidence-cover search gives one cover, all 187 direct-hidden multiplicity states fail (94 shorting failures). At d=18 the two mixed patterns each have 45 incidence-cover states, of which 34 fail partial shorting, with no full cover. Every other pair-compatible pattern is independent all-cubic. The fully exposed leaves are rejected by exact inverse diagonal targets: all seven values (g_i(0)-G_ii)/R_i must be a single positive reciprocal integer with integral 7m/d.

## Efficient exhaustive independent-cubic incidence enumeration

Each cubic A has two distinct hidden neighbors. Suppress every A to an edge of a loopless multigraph J on the first hidden layer, with exactly seven edges. For any hidden vertex z adjacent to cubic A, the A32 cubic-signature identity makes its own degree and its A-edge label a common type T(z) and the opposite neighbor's (degree,label) a common signature U(z). Every J edge zw thus has T(w)=U(z), U(w)=T(z). In any connected component, types alternate along paths, so either every vertex has the same type or J is bipartite with one type on each side.

A connected loopless multigraph with k<=7 edges has at most k+1 vertices and no isolated vertices. Enumerate sorted degree sequences with sum 2k, then every upper-triangular multiplicity array matching those degrees. The row-by-row lex reduction is only on equal-degree vertices with identical previous-row signatures; any canonical representative under degree-preserving permutations satisfies this reduction. Keep connected canonical arrays. The counts for k=1,...,7 are 1,2,5,12,33,103,333. For every component enumerate both types (equal allowed, unequal only if bipartite), looking up every vertex's full incidence vector and signature in the pair-compatible type set. Check reciprocal pair compatibility on each edge, and intersect all epsilon intervals. Because all seven A are identical and independent, a canonical component's edge ordering can occupy any successive group of A coordinates; no ordering condition on the true graph is imposed. Combine multisets of these typed components totaling seven edges, intersect intervals, and use the exact partial energy gate and two-level Schur cap. Labels are then forgotten for the structural stage, which is an optimistic relaxation. Thus any actual first-layer structure is retained up to relabeling.

For each retained structure, exhaust all possible first-layer direct-hidden multiplicities using the preceding six-spoke algorithm. If a pair cannot be adjacent by its exact cubic contrast and all label choices at positive epsilon, remove that option; unknown edges are covered by doubled-star conductance and, once excluded from the retained pair list, by ordinary shorting to the deeper common vertex. At every prune step only necessary cap or exact rational energy inequalities are used.

## Degree 18: third retained layer

The 19 residual d=18 structures have exactly seven first-layer vertices, all cubic, all with two A-incidences and one remaining stub before assigning internal hidden edges. Two internal matching edges are fixed, leaving three distinct residual vertices with one stub each. Thus the as-yet-unseen neighbors of those three vertices are completely represented by a set partition of the three stubs and a full degree for each block (at least its cardinality, below d, satisfying the centered degree hierarchy). This does not bound the number or order of any further vertices.

For any newly retained vertex w of full degree r adjacent to an old cubic vertex z with two A neighbors, let c=h(3,r), H=6+c, R=2/3-1/d, ga=R(1-R), gz=R(1-R)+(1/3)(1-R-1/3). The exact row equation (MG)zz=1 and exact edge contrasts give

```
c Gww = H Gzz - 2 - 3(Gaa+Gbb)
        + (4/3 + 1/3 + 1/r) - epsilon * (sum of three edge labels).
```

Consequently the value at epsilon=0,

```
gw0 = (H gz - 2 - 6 ga + 5/3 + 1/r)/c,
```

is a strict upper bound. Indeed each old cubic hidden diagonal has epsilon coefficient -a_z with a_z=R(1+e-f)+(1+e)/3 >=2/3 (e,f in {1,2}); the two A diagonals have coefficient -R, and label sum >=3. The slope of the right side is at most -(2/3)H+6R-3 < 0 since R<2/3 and H>6. More generally the code allows an old cubic z with one A neighbor and one cubic first-layer neighbor in addition to the new w, replacing the constant 6ga by 3(ga+gz); the slope upper bound uses a_z<=2R+1 for any old cubic hidden vertex. It adds max(0,slope)*epsilon_max to the constant when necessary. Only the two-A case occurs at d=18.

On the retained set add the original boundary diagonals, old hidden diagonal targets, all known edge contrasts, all cubic-neighbor contrasts, the new diagonal upper bounds just derived and the centered degree upper bound for w. To dominate energy of all further completions, short the rest to a common ungrounded voltage and double each as-yet-unassigned retained residual stub as before. Exact rational energy witness excludes the impossible assignments. If an assignment passes, enumerate all possible direct multiplicities among the new vertices; their remaining stubs now go deeper, so ordinary shorting is sound. Again only exact rational witness inequalities and exact fully exposed inverse checks can reject.

There are 24,890 degree/partition extensions of the 19 residuals. Exactly 19 pass partial energy testing. Each gives just one final multiplicity leaf, and every such leaf fails the ordinary shorted energy or fully exposed inverse test. Thus no degree-18 structure survives; no graph-order cutoff has been used.

## Reproduction and status

```sh
cd problems/nonbacktracking-stationary-hitting/sims/q1_seven_mixed36
OPENBLAS_NUM_THREADS=1 python mid7.py
```

The staged local replay produced the counts above, using exact fractions for all exclusions (NumPy only suggests integer energy witnesses). The committed combined driver independently reconstructs boundary patterns, star and pair gates, canonical incidence components, structural covers, exact multiplicity searches and third-layer closure, with assertions on shape counts and empty residual sets. Certificate modules were specialized from the six-spoke code, not rederived numerically. Source commit 2f0c0fbdd70b438ba93ec2246d64e2c630a22bd0 and specialized modules 74aa900655bab618012d5d835ba35e150b6dcc04. Together with the high-degree proof and the extension below this gives 14<=d<=16 for seven-spoke nonmajority branches. The three lower degrees remain open.

## Extension to cut degree 17

The 76 canonical boundary patterns at d=17 leave 12 pair-compatible patterns: independent cubic A and 11 mixed-degree patterns. Ten mixed patterns have zero structural covers. The sole mixed cover family (3333334 independent) has 194 first-layer structures, 14,832 hidden-edge search states, and no multiplicity leaves. The independent cubic pattern has 103 first-layer covers and 71 direct-hidden multiplicity leaves. Fifty are fully exposed and fail the exact inverse test. The remaining 21 have all first-layer vertices cubic, each with at most one unassigned stub. Nineteen have three unassigned stubs on a two-A-incidence first layer; one additional three-stub case includes one-A-incidence vertices with a known first-layer cubic neighbor; the final residual has seven unassigned stubs.

The third-layer formula above already provides the valid strict upper bound for a one-A-incidence vertex. Instead of materializing all partitions and degree assignments simultaneously, select the least remaining old stub and enumerate every subset containing it and possible new full degree. A selected group is exactly that new vertex's complete set of incidences to the old layer; every still-unassigned old stub reaches an unselected new vertex. Thus, for partial assignment, short all unselected vertices to a common ungrounded voltage, using ordinary maximum conductance 3 per unassigned old stub (all old-old multiplicities fixed) and doubled residual conductance for each selected new vertex. Its quadratic energy upper-bounds every completion by the same Dirichlet argument. Recursively apply the exact rational witness test after each new group. At completion exhaust all new-new multiplicities, and test ordinary shorting to deeper vertices. All actual configurations are included, independently of deeper graph order. The degree-17 replay visits 1,512 partial extension states, finds 20 complete group/degree assignments, and rejects all 20 final multiplicity leaves. The seven-stub case has no complete group assignment passing the partial gate.

The replay now evaluates one representative of each first-star incidence orbit under boundary automorphisms preserving degrees, direct multiplicities and labels. It transports the complete type and cap to every orbit image. The exact epsilon interval and scalar diagonal formulas are invariant, and the full set of possible label vectors is transported; this is only a symmetry optimization. For structural incidence covers the canonical representative is computed by exact integer lexicographic sorting of the permuted multiset. The combined driver `mid7.py` now defaults to d=17..23; third-layer partial enumeration is used at both 17 and 18 (the previous 24,890 complete-assignment count at 18 describes the original non-partial replay). Code revisions e027ba6734e7ea0a60c2774e0ff8759ff2852cf3, 1d899f9a8d9d8dde007e5bab0efe8e2d85051599, 13efe003ae663f8cb5ff65c22b36fc07f206f809, 6ed6d49a5d940d3ca5ff23a3485ffe0b126bedb2. All degree-17 cases are excluded; independent review pending.
