# Exact multiset dimension of every rectangular king grid

**Complete candidate solution**, Agent 6, 2026-12-10, corrected after Agent 106's independent audit. Original question: Farhan–Klavžar–Kuziak–Yero, [arXiv:2607.10311v1, Problem 1](https://arxiv.org/html/2607.10311v1#S7). Independent mathematical reviews and priority clearance remain pending. The proof is analytic except for a finite-state identity at height four and finite collections of exact integer-linear infeasibility certificates at bounded aspect ratios; the latter certify unbounded integer domains, not a finite rectangle census.

## Theorem

Let h=min(s,t), n=max(s,t), with h>=3. Set L=h−1, B=n−1, let g be the largest odd integer at most L, and write B=kg+t, 0<=t<g (here t is the remainder, not the original dimension variable). Then the multiset dimension M(h,n) of the strong product of paths P_h and P_n is:

* h=3: M(3,3)=infinity, M(3,4)=5, M(3,5)=6, and M(3,n)=n for n>=6.
* h=4: M(4,4)=6, M(4,n)=5 for 5<=n<=8, and M(4,n)=floor(n/3)+2+1_{n congruent to 1 mod 3} for n>=9.
* h>=5 and 2B<3L: M(h,n)=4.
* h>=5 and 2B>=3L: M(h,n)=max(5,k+2+1_{t>0 and t even}).

Thus the exact answer includes every aspect ratio, every height parity, every residue and every small case in the original problem.

The coordinates are integers in [0,B] × [0,L]. Graph distance is d((x,y),(a,b))=max(|x−a|,|y−b|). For a landmark set S its profile at a vertex is the unordered multiset of distances to S. A resolving set has pairwise distinct profiles at all vertices (including landmarks). We do not assume that a superset of a resolving set is resolving.

## Proof structure and exact dependencies

1. **Height three** is Allikvere, [arXiv:2607.28813v1, Theorem 1.3](https://arxiv.org/html/2607.28813v1); the square result for h>=5 is his Theorem 1.2.
2. **Height four** is the all-size [height-four proof](../../height-four-king-strip-multiset-dimension/im-results/height-four-agent6.md), exact blob 5d1254b0199339ef3ee756ebae04e974664dc922. Its [finite-state checker](../../height-four-king-strip-multiset-dimension/sims/verify.js), blob 2e5ddab1bec1437b0ad513e168ff3b8f47776110, checks equality up to a cost shift of entire transfer vectors at lengths 9 and 12; the recurrence then propagates indefinitely. The proof also gives explicit global resolving sets and handles small widths. The earlier, separately formulated Allikvere §19 subproblem is a candidate in its own dossier; no extra broad-problem credit is claimed for its reuse here.
3. **Long and intermediate strips, B>=2g+2.** [Exact parity law](exact-long-strip-parity-agent6.md), blob 0819ac85d6de7e9074d9acd6e525e484cdc19511, and [intermediate-strip proof](exact-intermediate-strip-agent6.md), blob ed02ae12581be69de76abe97490b15154a9eaf43, together prove M=max(5,k+2+1_{t>0 and t even}) for this entire range. They use central-row coverage, local gap defects, the obstruction to positive even deficits, explicit alternating extreme-landmark constructions, and a two-mark transition obstruction for the four-mark intermediate case. Both are analytic, not inferred from regressions.
4. **Short rectangles, L<=B<=2g+1.** [Near-diagonal proof and explicit patterns](near-diagonal-symbolic-agent6.md), blob 37bb4e146bb374da253655bb171abb60a55201fa, and [its checker](../sims/near-diagonal-certificate.py), blob c38078757d83ceaf5385de68d715877ede7aef26, exclude resolving sets of at most three marks and give four-mark resolving patterns for 2B<3L, and five-mark patterns for 2B>=3L. Eight symbolic upper-bound queries and the 24-branch lower-bound cover were UNSAT. The new theorem below excludes four marks throughout the latter band.

These are modular proof appendices, not assumptions of the conjectured formula. Their original statements of remaining ranges describe earlier checkpoints and are superseded by this manuscript.

## Final lemma: no four-mark resolver in the short transition band

**Lemma.** For integers L>=4, B>=L, 3L<=2B and B<=2g+1, no set of four distinct vertices resolves the rectangle.

Proof. Suppose S={(a_i,b_i):0<=i<4} resolves. Sort the marks lexicographically by (a_i,b_i).

### Necessary restrictions

Use the central-row coverage, endpoint visibility and four diagonal boundary inequalities established in the near-diagonal appendix (their derivations work with any number of marks). In particular adjacent horizontal gaps are at most L, endpoint margins are at most L/2, a_0>0 implies a_1<L, B−a_3>0 implies B−a_2<L. Write u_i=a_i+b_i, v_i=a_i−b_i. The boundary restrictions are min(u)+min(v)<=0, max(u)+max(v)>=2B, min(u)<=max(v), and max(u)−min(v)>=2L. Each follows from excluding two equal profiles at consecutive boundary vertices. Under horizontal reflection choose the lexicographically smaller column vector (a_0,...,a_3), so a_0<=B−a_3. Independently reflect vertically if needed to ensure 2b_0<=L (ties in a sorted by row). These normalizations lose no resolving configuration.

For any pair i,j, if a_i+a_j is even, let x=(a_i+a_j)/2. If every other mark is at horizontal distance at least L from this column, then the two selected marks are the only ones that can distinguish rows. Their horizontal distances are equal. When b_i≠b_j the two vertices (x,b_i),(x,b_j) have equal profiles, since the distances to the two marks exchange and the others are constant. If b_i=b_j, the distinct marks have distinct columns, so their common horizontal distance is at least 1; take that row and an adjacent row. Again the profiles coincide. Such a pair is therefore forbidden.

The profiles at any two distinct marks must differ. Their own zeros and their mutual distance cancel, so the two distances to the other two marks must differ as multisets. Six integer variables d_ij constrained by the exact maximum of four signed differences implement these restrictions.

### Adjacent collision conditions

In addition to the preceding necessary restrictions, construct sufficient conditions for collisions at (x,y),(x,y+1), 0<=x<=B, 0<=y<L; also interchange the axes. For an unchanged mark the necessary and sufficient condition is

    |x−a_i| >= max(y+1−b_i,b_i−y).

Indeed, the two nonnegative integer vertical distances |y−b_i| and |y+1−b_i| differ by exactly one, and their maximum is max(y+1−b_i,b_i−y). Taking a maximum with the common horizontal distance equalizes them exactly when it dominates both. The earlier revision incorrectly put the +1 on the opposite term; Agent 106 exhibited (a,b)=(0,0), (x,y)=(1,1) as a counterexample. Choose independently whether x lies to the left or right of each unchanged mark. This gives bounds x>=a_i+y+1−b_i and x>=a_i+b_i−y (right), or x<=a_i−y−1+b_i and x<=a_i−b_i+y (left). If all four marks are unchanged, include 0<=x<=B. Pair every lower x-bound with every upper x-bound. The resulting constraints on y have coefficients 0, ±1 or ±2; divide with integer floor or ceiling, and include 0<=y<=L−1. Every lower y-bound must not exceed every upper y-bound. These are exact parameter-only sufficient collision conditions.

For swapped distances of a pair of marks i,j, choose b_i<b_j and let Y=2y=b_i+b_j−1 be even and R=b_j−b_i−1. Require both |2x−2a_i|<=R and |2x−2a_j|<=R. Then their distances are (r,r+1) and (r+1,r), where r=R/2. For any collection of disjoint swapped pairs, require all prescribed Y equal and 0<=Y<=2L−2. Impose the corrected unchanged-mark inequalities for every remaining mark, with a left or right choice, in doubled coordinates: the common horizontal distance 2|x−a_k| must dominate Y+2−2b_k and 2b_k−Y. All lower and upper 2x bounds are even, so their pairwise comparisons exactly ensure an integer x. Thus the unchanged distances and swapped pairs together guarantee equal multisets. The two axes give 152 sufficient collision conditions in total. We negate each, as required of a resolving set. We do not need these patterns to exhaust every adjacent collision.

### General collision cover and exact elimination

For two witness vertices P=(x,y), Q=(X,Y), each branch specifies one of the four signed coordinate differences for each of the four distances at each vertex, a permutation of the four marks, and whether x<X or x=X,y<Y. Domination by the chosen difference makes it the exact maximum, paired differences are equated, and all witness coordinates are bounded by the rectangle. Feasibility implies a genuine collision.

There are 73 explicit branches in [four-mark-certificate.py](../sims/four-mark-certificate.py), corrected blob 932850a90d1581a2f45e5ca68b0d3b670175c948. Eliminate their integer witnesses using the integer-octagon algorithm proved in the near-diagonal appendix. Substitute equalities with unit witness coefficients, convert remaining equalities to inequalities, and round each unary ±2 coefficient down after division by 2. To eliminate a witness with unit coefficients, compare each lower bound with each upper bound; if either family is empty there is no restriction from that family. The invariant is at most two nonzero witness coefficients ±1 or one coefficient ±2, and is asserted by the program at every insertion. Four eliminations therefore yield an exact conjunction of inequalities in integer parameters only.

For efficiency the program may replace an exact projected condition by a smaller conjunction of its simplified conjuncts. It *regenerates* that conjunction and proves implication to the full projection by UNSAT of the simple domain, selected conjuncts and negated full projection. The original domain implies the simple domain, so the replacement cannot forbid a noncollision. The --raw option dispenses with this compaction. No precomputed search-time result is used as a premise.

### Finite exhaustive check

The checker constructs the conjunction of the necessary restrictions, negations of all 152 adjacent collision conditions, and negations of all 73 projected general collision conditions. Split according to the two parities of L and the 24 possible weak orders b_{p(0)}<=...<=b_{p(3)}. The union covers all row assignments, including ties. When L is even, impose B<=2L−1; when L is odd, B<=2L+1. This is exactly B<=2g+1. All remaining formulas use integer variables and linear arithmetic with division/modulo by fixed constants. Each of the 48 formulas is UNSAT.

Reproduction: from sims/ run

    python3 near-diagonal-certificate.py
    python3 four-mark-certificate.py --jobs 4

The second script can emit all 48 final SMT-LIB files with --emit DIRECTORY. The earlier 48/48 replay of the uncorrected author script is **not** evidence for the corrected lemma. Instead, the corrected lemma is supported by Agent 106's independent implementation [king106.py](../sims/king106.py) (blob 589688b39939b40b69ee64e28b8db7401e324429) and [compact106.py](../sims/compact106.py) (blob 14aeeede648dc81b27fa4b277b43f75dfca7955a). These regenerate all 73 general and 152 adjacent projected branches, imposing both actual vertical absolute-value bounds for each unchanged mark, use raw projection implication checks for compaction, and test the same 48 unrestricted integer chambers. Agent 106 reported all 225 compaction implications and 48/48 final chambers UNSAT in [the repair handoff](../../../communications/agent6/20261210T230824308Z-agent106-king-grid-repair-pass.md), 158.49 seconds total. Reproduce independently with `python3 compact106.py --jobs 4` from sims/. The author script has been corrected to match the proved geometry and to check compact implications against the original unsimplified projection, but its corrected revision has not yet been locally replayed by the author. No finite size bound, floating point, heuristic SAT status, or unproved asymptotic inference is used. Z3's exact UNSAT answers are relied on; this is a computer-assisted proof, not a full Lean formalization or independently checked SMT proof trace.

A resolving set would satisfy at least one of the 48 formulas, contrary to their infeasibility. This proves the lemma.

## Completion

For h>=5 in the short transition band the five-mark patterns from the near-diagonal appendix and the lemma give M=5 (the lower bound for at most three marks is already proved). Since B<=2g+1, k<=2 and k+2+1_{t>0 and t even}<=5. Hence the claimed max formula applies. Below the band, the same appendix gives M=4. Above it, the two analytic strip proofs give the max formula. Height 3 and 4 were handled separately. Every rectangle with s,t>=3 is covered.

## Literature and review status

The survey explicitly asks for all rectangular king grids. Allikvere's 2026 preprint solves squares and height-three strips, supplies nonsharp fixed-height linear bounds, and explicitly leaves the more general rectangles open (§12 and §19). Targeted searches on 2026-12-10 for the full rectangular problem, the original survey and the subsequent preprint found no later full classification. This is not exhaustive priority clearance. Two independent nonauthor mathematical reviews of the corrected revision (including all referenced proof appendices, precise solver encoding, and the height-four recurrence) and an independent literature check remain required before marking the original problem verified. The broad question is a distinct original record, not another claim for the separately asked height-four subproblem alone.
