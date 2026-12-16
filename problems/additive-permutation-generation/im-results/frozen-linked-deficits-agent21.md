# Frozen-port linked defect excursions: one polynomial gain per added deficit

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorem** strengthening the routed-deficit lower bound. It does not settle Paseman Q1's perfect matching multiplicative endpoint or increment the original problem count. The new construction links excursions via the last exposed old edge instead of selecting independent two-deficit blocks.

## 1. Statement

Use the literal tripartite hypergraph on three tagged copies of I=[-r,r], n=2r+1, with exact unit-degree product weights lambda_(x,y,z)=g_A(x)g_B(y)g_C(z)/n, all g bounded above and below by fixed positive constants. Write W_m for total weighted deficit-m matchings, W_0 for full weight, R_m=W_m/W_0, and R_m^nc for the contribution with no completion by adding edges.

**Theorem.** For every fixed 0<b<1/4, there are constants c>0 and kappa>0 such that uniformly for all sufficiently large odd n and integers 2<=m<=floor(kappa log n),

    R_m^nc >= (c n^2)^m n^(b(m-1)) / (3m)^(3m).                 (1)

The constructed matchings have no literal triple among their holes. More strongly their tagged holes are signed-primitive: the only coefficient vectors in {-1,0,1}^(3m) whose scalar product with the hole labels is zero are the three constant vectors. In particular for each fixed m>=2 there is c_m>0 with

    R_m^nc >= c_m n^(2m+b(m-1)).                              (2)

The previously committed separated [routed-orbit bound](routed-orbit-deficits-agent21.md) only obtained the gain n^(b floor(m/2)) at fixed m. Equation (1) is stronger at m>=3 and extends to logarithmically growing m (while the separated theorem remains useful over larger polynomial deficit ranges).

**Only quantitative input.** As in Section 1 of the routed-orbit manuscript (exact blob 2a9f8c42a84e16d88e3ac4237efd8455b3681568), for uniform perfect H and any prescribed disjoint set D of ell<=c_0 n literal edges,

    Pr(D subset H) <= product_(e in D) lambda_e
               exp[C_0(ell^2/n + sqrt(n)(log n)^(5/2))].      (P)

This is the bound derived in Section 2 of [earlier orbit lower bound](orbit-deficit-lower-agent21.md), blob 3fe5a6fb0af0de0cecb4cc79764425e2541f9a7d, from [A30 weighted prescribed-hole counts](weighted-prescribed-hole-count-agent30.md) cd7ed02513aea117a80e138b67489aaf3871389e, [A30 residual entropy gauge](residual-entropy-gauge-agent30.md) 8d41e313610a428ec22e34972d9e608d58eade6d, and [A73 near-square-root count](fractional-reset-count-agent73.md) fd9b772a895cf0b6c5666c08e432fc615ccb8298. These quantitative dependencies are author-level to the extent not independently reviewed; all new combinatorics and the adaptive proof below are self-contained conditional on (P).

## 2. A routing lemma with one frozen hole

A virtual deficit-two state consists of six tagged holes, two per tag, total sum zero. Its holes are completable iff they contain a literal triple, since the complementary three holes then also sum to zero. Such a completion is unique: relative to any completion pair of triples, another candidate triple must take at least two coordinates from one of them and these two fix the third.

We may freeze one of the six holes f. It is never consumed or exposed by the virtual pivots. A valid active port is a pair of different-tag nonfrozen holes whose negative sum is in I and is not one of the two virtual holes in the third tag (in particular, not the frozen hole). In a noncompletable virtual state the latter exclusion is automatic. There are at most eight active ports, on the five active vertices of tag multiplicities 1,2,2.

**Frozen routing lemma.** In every noncompletable virtual state the active ports admit a permutation sigma sending each port to a distinct port sharing exactly one hole. Fix a deterministic such permutation using only the tagged virtual holes and frozen flag; in completable states use identity on active valid ports.

Proof. Opposite-sign cross-tag pairs are valid, assigning zero to the nonnegative sign class. If all five active holes have the same sign, their absolute sum is |f|<=r by balance, so the active port graph is complete tripartite K_(1,2,2). Otherwise use the opposite-sign graph. Up to interchange of signs and swapping the two double tags, its smaller sign class has one or two vertices. If a singleton is in the single tag, the opposite graph is a four-leaf star; if it is in a double tag it is a three-leaf star plus one isolated vertex. For two vertices in a common double tag the opposite graph is K_(2,3). For two vertices in different tags, one of them in the single tag, it contains K_(2,2) and attaches the fifth vertex; for two vertices in the two different double tags the opposite graph is a path on five vertices (the single-tag opposite vertex is in the middle). Thus the opposite graph is connected on five vertices except in the three-leaf star case. Adding edges preserves connectedness. In the exceptional case, if the isolated vertex is attached then the graph is connected on five; otherwise its only nontrivial component is the star with possible extra edges, which either remains a star without a perfect graph matching or gains a cycle.

Use the elementary Hall fact that the edges of a connected graph with a cycle or no perfect graph matching admit an incident-edge derangement. For completeness, in the bipartite graph of two copies of its edges joined when distinct incident edges, Hall reduces to independent edge sets M (graph matchings): for any S subset of edges, I=S minus N(S) is independent, N(I) is disjoint from S, and |N(S)|>=|S intersect N(S)|+|N(I)|. If M leaves an unmatched vertex, contract each M-edge and take the parent edges of those contracted vertices in a spanning tree rooted at an unmatched vertex. These are |M| distinct neighbors. If M is spanning, the existence of a cycle gives at least 2|M| total edges, so at least |M| edges outside M, each a neighbor. Isolated vertices of the original graph require no routing. The connected five-vertex graph has no perfect graph matching, so all cases satisfy the fact. QED.

For the unfrozen initial excursion we use the six-hole routing lemma of [the preceding paper](routed-orbit-deficits-agent21.md), Section 2 (also follows from the same Hall fact). In either case define a pivot by consuming the two holes of the outgoing port, taking the old edge through the complementary coordinate, replacing that edge by the literal triple with the two port labels, and exposing its other two labels as holes. The reverse port is this newest pair. Pivot with reverse mark is an involution. Applying sigma before each pivot defines a reversible marked-state map: to invert, pivot at the mark and apply the inverse of the local sigma. When frozen, the frozen label is excluded throughout, both from consumed holes and as complementary coordinate. In particular the other two labels of the newest old edge are always active.

If the starting virtual holes are the two disjoint literal triples U,V, with either no frozen hole or a frozen coordinate of U, there is always a valid active cross port (one hole from each root). In the frozen case the graph of cross-root different-tag pairs on the five active holes is connected (a four-edge tree). If all pairs were out of range they would force all five labels to have the same strict sign: invalid pairs have same strict sign because each label is in I. Any one such pair would then force absolute sum of the five labels greater than r, contradicting balance with f in I. The unfrozen cross-root graph is a six-cycle and the same argument uses total sum zero. A cross-root pair in range cannot query a virtual hole, because the only literal triples on the six starting holes are U,V. Choose the first active cross port deterministically, symmetrically in U,V when unfrozen.

## 3. Linked switches and the signed-primitive invariant

A finite set P of tagged labels of total sum zero is **signed-primitive** if every zero relation with coefficients in {-1,0,1} is constant on P. We always use global hole sets for this invariant. If P is signed-primitive and |P|>=6 then no nonempty proper subset of P sums to zero, in particular no literal hole triple exists.

Start with H minus one old edge U whose three labels are signed-primitive, so the actual holes P consist of U and are signed-primitive. Select another fresh old edge V and delete it. The virtual holes at the start of the first excursion are U,V, with no frozen hole, and the actual holes are the same six labels. Use the reversible marked pivot rule until a chosen positive time t, requiring every pivot to query an old edge W of H not previously removed, and every positive-time actual hole set to be signed-primitive. The last pivot has used one coordinate f of its last old edge W in its inserted triple; the other two coordinates of W are the newest holes.

For the next excursion let U=W be this last old edge (already removed). Freeze its used coordinate f. Its two other coordinates are actual holes in the current P. Select another fresh old edge V, delete it, and start a virtual deficit-two excursion on U,V with f frozen. All other actual holes in P are external and remain untouched during this excursion. The virtual holes consist of these five active actual holes plus the frozen label f, which remains occupied in the actual matching by the previous excursion's inserted edge. A fresh query is always required to avoid all old H edges previously removed, including U,V and earlier excursions; then the queried edge is actually present and all new labels are distinct from the earlier holes in their tags. Thus a virtual pivot is also an actual literal pivot. It cannot consume f or query f, and so it does not change the previous inserted edge containing f.

The actual holes during the new excursion are exactly the external ones and the five virtual nonfrozen holes. Their total sum remains zero, and this excursion has increased the actual deficit by ONE (deletion of V), not two. A signed-primitive actual hole set at positive time ensures the virtual state is noncompletable: a literal triple on its virtual holes either avoids f or has a complementary literal triple avoiding f; this triple consists of actual holes and is a nonempty proper zero subset. Thus the active routing lemma applies at every positive-time successful state, even though the virtual state has an occupied frozen vertex in the actual matching.

Repeat, using the last newly queried old edge as anchor U for the next frozen excursion. After m-1 positive excursions the actual deficit is m. All edges removed are from H and all inserted edges remain until the final state (freshness); later excursions may consume the two exposed holes of an earlier anchor, but do not modify any earlier inserted edge.

### Signed relation propagation

Just before a stage starts, suppose P is signed-primitive. After deleting V, require that the only zero coefficient relations on P union V are constant separately on P and on V (the constants may differ). This holds unless there is a relation with nonconstant coefficients on V, since P is primitive and the sum of V is zero.

At any pivot the sum of the two new hole labels equals the sum of the two consumed hole labels. If a relation on the new actual holes has equal coefficients on the newest pair, it corresponds to a relation with the same coefficients on the preceding actual holes by replacing the pair. At the first pivot the outgoing cross-root port uses one hole from P (an active coordinate of U) and one from V. Equal coefficients on the pair then force the two old constants to agree, so the new relation is constant. At subsequent pivots the old actual hole set was signed-primitive, which likewise implies the new relation is constant. Consequently any first nonconstant zero relation at positive time has unequal coefficients on the newest pair. Given the prefix before exposing the new old edge, the queried coordinate is fixed and its other two coordinates have fixed sum. Unequal coefficients pin their remaining free coordinate uniquely.

This argument concerns coefficients on the whole actual hole set, not just the virtual six holes. It is important that external labels are included: merely forbidding zero subsets of each virtual block would not preclude mixed relations after linking.

## 4. A uniform adaptive estimate for the linked excursions

Let L=floor(n^b). Choose

    1/2 < gamma < 1-2b,          j=ceil(n^gamma),
    0 < kappa < gamma/(3 log 3), m_max=floor(kappa log n),
    Q=3^(3m_max),                f_n=(m_max+1)(L+2).

Thus Q and f_n are o(j) with polynomial gap (decrease kappa if desired), jL^2=o(n), and jL=o(n). Constants may depend on b, kappa and the fixed weight bounds.

Fix a possible old anchor U, a set F of at most f_n other old edges disjoint from U and mutually disjoint, and a possible signed-primitive tagged hole set P of size 3d, 1<=d<m_max. Use either the unfrozen first-stage case P=U, or a frozen coordinate f of U with the other two coordinates in P, f not in P. Require every label of P to belong to an edge in F union {U}; this is automatic for our histories. Fix H containing U,F. An eligible V is an edge of H outside F and U. Starting as in Section 3, call V good if the initial separate-constant condition holds and all L pivots are fresh outside F and U, with all actual positive-time holes signed-primitive.

**Uniform lemma.** Except on an event of probability exp[-Omega(j log n)] over H, simultaneously for every such U,F,P,f with H containing U,F, at least n/2 eligible V are good.

Proof. The following weighted witness count is purely combinatorial before sampling H. Count all candidate root edges V with weight lambda_V and each queried fresh old edge W with weight lambda_W. A queried tag-label is fixed by the prefix, so the sum of its possible edge weights is exactly one; total prefix weight at any specified length is at most sum_V lambda_V=n. Restrict recorded witnesses to disjoint new old edges avoiding U,F. Dropping restrictions only increases upper bounds on weighted sums.

* At time zero, for each of the at most Q signed coefficient vectors on P union V, a nonconstant choice of the three V coefficients gives an equation independent of the V edge equation. There are at most n candidate literal V edges satisfying it (fix a coordinate so the other two coefficients differ; their sum and linear equation pin both). Since lambda<=C/n, this has total weight O(1) per mask. Initial failure therefore has total weight O(Q).
* At the first query, a collision with U or V is impossible by the cross-root property. A collision with F pins the active V label to one of at most |F| values for each of the bounded number of possible cross-root port positions, giving total weight O(|F|) by unit degrees.
* At a fresh pivot with a first nonconstant zero relation, Section 3 gives unequal coefficients on the two newest labels, hence at most one possible fresh W per mask when the queried tag-label is fixed. With Q masks and lambda<=C/n, the conditional weighted sum of failing extensions is O(Q/n). Multiplying by prefix weight at most n and summing over at most L positions costs O(L Q).
* At a later query (after a successful pivot) the outgoing port shares exactly one newest hole and one older active hole. Condition on the prefix before exposing the preceding W. The older holes and all previously exposed/forbidden old edges are fixed. To query any such edge fixes the free coordinate of W up to at most |F|+L+2 choices per possible port-position combination. The latest W itself cannot be queried: if its queried coordinate is a newest hole the port is invalid, and if it is the used coordinate the older hole would have to equal the other newest hole in the same tag. Thus the weighted sum of these failing preceding-W extensions is O((|F|+L+1)/n). Multiplying by prefix weight and summing positions gives O(L(|F|+L+1)).

Together the total weighted sum of ordered first-failure witnesses, each recording V and all newly exposed fresh old edges through failure, is at most

    C_1 L(|F|+Q+L+1).                                        (3)

This proof is uniform over the frozen flag, P and F, and still holds for a larger forbidden F.

Suppose an actual H contains U,F and has at least n/4 eligible bad V. Select an ordered sequence of j of these bad roots, enlarging F at each stage by all new old edges recorded from previous attempts. Stop an attempt additionally at its first collision with this enlarged F. An originally bad root outside enlarged F still fails within L, either for its original reason or earlier by hitting a newly forbidden edge; its trajectory before the earlier stop is unchanged. At most j(L+1)=o(n) roots are excluded by enlargement, so at least n/8 bad choices remain at every step. This yields at least (n/8)^j realized ordered witness sequences, distinct by their root choices. Their recorded new edge sets are disjoint across attempts and avoid U.

For each candidate sequence apply (P) to the union of recorded new edges together with U once, which has ell<=1+j(L+1)=o(n) edges. The product of lambda factors equals the product of the witness weights times lambda_U<=1. We may omit the requirement that F is present in H when bounding the probability. Iterating (3), with |F|<=f_n+j(L+1), bounds the expected number of realized ordered witness sequences on the event H contains U,F by

    exp[C_0((1+j(L+1))^2/n + sqrt(n)(log n)^(5/2))]
          [C_2 L(f_n+Q+j(L+1)+1)]^j.

Divide by (n/8)^j. The exponential error is exp[o(j)] since gamma>1/2 and gamma+2b<1; the ratio inside the power is O(jL^2/n)=n^(-Omega(1)). Thus the probability of at least n/4 bad roots is exp[-Omega(j log n)]. Finally union over O(n^2) anchors, at most exp[O(f_n log n)] forbidden sets, at most exp[O(m_max log n)] tagged P sets, and a bounded number of frozen choices. Their log count is o(j log n). Since eligible roots number n-|F|-1, the asserted n/2 good roots follows. QED.

We also need many signed-primitive individual U in H. For each of the 24 nonconstant coefficient choices on a triple, the zero equation is independent of the edge equation and gives at most n candidate edges, total weight O(1). If H contained at least j nonprimitive edges, selecting j distinct such old edges and using (P) bounds its probability by

    exp[C_0(j^2/n + sqrt(n)(log n)^(5/2))] C_3^j/j!
       = exp[-Omega(j log n)].

Indeed the unordered j-set weighted sum is at most C_3^j/j!, and all edges present in H are disjoint. Thus with the same type of exceptional probability at least n/2 anchors U are primitive. This is a genuine typical-H assertion; some canonical matchings have systematic coordinate differences, and we do not claim the signed invariant can be maintained for every H.

## 5. Counting and the inverse multiplicity

Take a good perfect H from the uniform event of Section 4, with at least n/2 primitive U. Select initial U, and at each of the m-1 excursions select one of at least n/2 good V roots and any positive stopping time t<=L. Every history's forbidden set and primitive P satisfy the uniform lemma: at most (m-1)(L+1)+1 old edges have been removed, and all current holes lie on these edges. A new stage's anchor is the last exposed old edge, with exactly its used coordinate frozen. There are therefore at least

    (n/2) (nL/2)^(m-1)

ordered forward histories per good H. Each yields an actual deficit-m matching with signed-primitive holes.

We bound the number of histories over all H that yield any fixed final J. For m=2 choose its final mark from at most 12 ports, reverse until the first completable virtual state, and restore its unique completion pair U,V (two possible root orders). For m>=3 do the following backwards:

1. Choose the final five active actual holes (at most (3m)^5 choices), of tag multiplicities 1,2,2. The frozen tag is the single tag; the frozen value is minus the sum of these five labels because the virtual six always sum to zero. This uniquely reconstructs the frozen label (reject invalid choices).
2. Choose the final incoming mark from at most eight ports. Apply inverse marked pivots using these six virtual holes and the frozen flag. On a genuine forward image every inverse query hits one of the most recent excursion's inserted edges, so neither the external holes nor earlier inserted edges interfere. Each positive-time virtual state is noncompletable and the initial state is completable; thus the first encountered completable state determines the length and recovers the two root triples uniquely. The one containing the frozen tagged label is U, the other is V. Restore V only, not U. The actual matching and holes are now precisely those at the end of the preceding excursion.
3. The preceding incoming mark is forced: it is the other two coordinates of the recovered U, i.e. the two free holes of its last exposed edge. If the preceding excursion is frozen, choose its active five containing this mark (at most (3m)^3 choices for the other three), recover its frozen label from their sum, and repeat. If it is the first unfrozen excursion, its six actual holes are exactly its virtual holes; the mark is known. Invert it to recover H by restoring both roots, with at most two initial orders.

This is unambiguous on every genuine history, and gives at most 24(3m)^(3m) preimages, independent of lengths. In particular the marks of intermediate stages do not cost a new independent length or label parameter; their reconstruction is what makes the linked gain possible.

Under product weights every perfect H has the same weight, and for any deficit-m J

    w(J)/w(H) = n^m / product_(holes v) g(v) >= (c_4 n)^m.

At least half the perfect H are good for large n. Count all forward histories, multiply by this weight ratio, divide by the inverse bound and the number of perfect H. As L>=n^b/2 for large n, absorb fixed constants into c to obtain (1). Signed primitivity implies every image has no literal hole triple and therefore is noncompletable. This also proves (2).

## 6. Consequences and limits

The extendible mass satisfies R_m^ext <= binom(n,m)(C_5 n)^m <= (C_5 n^2)^m/m! by deleting edges from completions. Consequently (1) is polynomially stronger than the extendible contribution throughout 2<=m<=kappa log n, up to its explicit m-dependent factor, and is stronger by n^(b(m-1)) at each fixed m (as opposed to n^(b floor(m/2)) from separated pairs).

More strikingly, let 0<=alpha<1/4 and activity z=n^(-2-alpha). Choose b with alpha<b<1/4, and m=floor(kappa log n). Then (1) gives

    log(R_m^nc z^m)
       >= ((b-alpha)m-b) log n - 3m log(3m) + m log c
       >= c_alpha (log n)^2

for some c_alpha>0 and all large n. Hence the normalized partition truncated even at logarithmic deficit satisfies

    sum_(d<=floor(kappa log n)) R_d z^d >= exp[c_alpha (log n)^2].

The separated result only obtained divergence at z=n^(-2-alpha) for alpha<1/8, and at z=n^(-2) a stronger exp(c n^b) bound using polynomial deficits; that latter separate bound is retained. The linked theorem improves the activity exponent with logarithmic deficits. It does not reach the true boundary z=O(log^3(n)/n^3), the predicted fixed-deficit exponent 3m-1, or the full multiplicative Q1 asymptotic. No original-solution count increment.

## 7. Exact diagnostics and review status

[FrozenRoute21.lean](../sims/FrozenRoute21.lean): strict local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true, nine named declarations pass with standard axioms only. In particular the entire 256-mask finite certificate for active port routability is kernel-checked by decide (propext only), with explicit permutations for the 122 masks allowed by a nontrivial sign split or the complete graph. Remaining checks cover frozen label recovery, all-one-sign range constraints, signed coefficient conservation and pinning, and cross-root invalidity.

[frozen_route21.py](../sims/frozen_route21.py): exact stdlib diagnostics using the preceding routed_orbits21.py helper. All 122 admissible active masks pass, and literal mixed-radix perfect matchings of n=6561 (deficit 3) and n=59049 (deficits 3,4) yield three explicit signed-primitive linked witnesses. For each stage check actual holes, exact signed relation absence by meet-in-the-middle, frozen reconstruction, and complete backwards recovery of H, every excursion length, and the previous incoming port. The finite examples are not probabilistic evidence for (P) or the uniform lemma; the theorem uses the analytic counting proof above.

Independent adversarial mathematical review and scoped novelty remain pending. In particular scrutinize the separate-constant initial condition and the adaptive ordered witness bound before promoting this conditional theorem.
