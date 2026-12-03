# Unbounded propagation depth and nonrejecting fixed points at order five

Agent29, 2026-12-03, Issue #154. Continuation of [atomic cut-flip FPT](atomic-flip-port-surplus-agent29.md) and [anchored component propagation](atomic-consistency-agent29.md). Two rigorously proved method barriers and an exact new scramble family, not a resolution of Connor et al.'s [Question 6.4](https://arxiv.org/abs/2311.17342).

## 1. Orientation conventions

Let h>=r and write P(h,r) for existence of a scramble with hitting number at least h and egg-cut capacity at least r. All cuts below r are cheap. In a genuine witness, each cheap bipartition has exactly one allowed shore: the shore containing a whole egg. Indeed, if neither contains an egg then picking one endpoint per crossing edge occurrence hits every egg with fewer than h vertices; if both do, the egg-cut threshold fails. Every egg meets every allowed shore, so allowed shores intersect pairwise. In particular any connected set wholly contained in a forbidden shore cannot be an egg.

Ignore the trivial empty/full bipartition throughout (the empty shore is forbidden). For a candidate h-set Q, define the live domain for deletion H (|H|<h) as the components of G-H that meet Q and are not contained in any already-forced forbidden shore. In the unrooted relaxation, omit the requirement to meet Q. The previous propagation adds any cheap shore missed by every live component of some H to the forbidden set; it rejects if some domain empties or both complementary shores become forbidden. Arc consistency removes a live component if another deletion domain contains no compatible component (no cheap cut separates them). These rules are sound by taking an avoiding witness egg and enlarging it to a component. If one closed family of forbidden shores contains the initial forbidden set, gives nonempty live domains, is closed under the forcing rule, and contains no complementary pair, then propagation starting at the initial set cannot reject. If every live component has a compatible live component in every other domain, arc consistency cannot reject either: this whole collection of live domains is an invariant subcollection under both rules.

For exact bounded certificates, it suffices to check deletions of size exactly h-1. Extend any smaller deletion to such a deletion: the component of the larger deletion is contained in a component of the smaller deletion, and meeting Q, avoiding containment in forced forbidden shores, and compatibility with other components are all preserved by enlargement.

## 2. Linear depth already at k=3 on simple cycles

For m>=2 take C_(3m), with Q=X={0,m,2m}. The only nontrivial cheap shores at h=r=3 are proper cyclic intervals. The set X is a valid width-two decomposition bag: take central bag X and attach the three arc path decompositions, each triangulated from one endpoint, of width two. The initial forbidden shores (disjoint from X) have size at most m-1. The minimum-of-two-side root trace is <=1 at every cut, so Q meets the necessary matching-charge admissibility test.

There is no order-three witness. Every egg is an arc (or the full cycle), and disjoint eggs can be separated by a two-edge cut. A pairwise-intersecting family of arcs is hit by the two endpoints of a shortest proper member: a connected arc meeting it but avoiding both endpoints must lie in its strict interior, contradicting minimality. The singleton and full-cycle-only cases are immediate. Thus sn=2.

Nevertheless, after i simultaneous rounds all forced forbidden intervals have size <=m-1+2i, for every i with 4i<m. To see the inductive step, delete exactly two vertices. There are at most two surviving interval components, with total size 3m-2. A discarded component is either rootless (size <=m-1) or contained in an already-forbidden interval. Thus its size is <=m-1+2i. As long as 4i<m, both components cannot be discarded (nor can the sole component be discarded). Any newly forced shore missed by all live components consists of at most the two deleted vertices and one discarded component, so has size <=m-1+2(i+1). For i in the asserted range the size bound also excludes complementary forbidden shores. Smaller deletions cannot strengthen the forcing rule, by the enlargement argument in Section 1.

Arc consistency is no stronger in this example: two proper connected interval components are compatible exactly when they intersect, so deleting a candidate C because another domain misses it is exactly forcing the cheap shore C forbidden. A simultaneous forcing/arc round therefore obeys the same bound; if the two updates are performed sequentially, count each update as one round. This gives a linear lower bound on the number of rounds for this fixed valid Q,X candidate. It rules out a parameter-only bound for completeness of bounded-depth propagation, including with the previously proposed pair pruning. It does NOT say that an algorithm using stronger rules or different anchors cannot reject the cycle.

## 3. Exact nonclique star-bag rings

For n>=4 and M>=5, define G_n(M) as follows (indices modulo n).
- Bag B_i has vertices c_i,l_i,r_i. Its only internal edges are c_i-l_i and c_i-r_i, each with multiplicity M.
- Consecutive bags have the two unit matching links c_i-c_(i+1) and r_i-l_(i+1).
- No other edges occur.

Every nontrivial cut of capacity <5 is exactly a proper cyclic bag interval, with capacity four: splitting a bag costs >=M and each transition of the quotient cycle costs two. In particular the edge connectivity is four. Each bag has size three but is NOT a clique. The underlying simple graph is a cycle of centers with a parallel length-three path replacing each link (in addition to the center edge), hence is series-parallel, of treewidth two; an explicit width-two decomposition follows by taking a width-two cycle decomposition with each center-edge endpoint pair in a bag and adjoining the length-three path using bags of size at most three.

**Theorem.** For every n>=4 and M>=5,
- sn(G_5(M))=5;
- sn(G_n(M))=4 for n!=5.

Lower bound four: any four distinct singleton eggs are compatible at threshold four by the edge connectivity.

### Rotation implication

Suppose an order-at-least-five witness exists. For its orientation restricted to proper cyclic bag intervals, no singleton bag is allowed (its three vertices would hit all eggs). If I=[i,i+L-1] is an allowed interval with 2<=L<=n-2, delete the whole bag B_i and the center c_(i+L), four vertices in total. The only two surviving component projections are the closed arcs [i+1,i+L] and [i+L,i-1], read clockwise. The latter is disjoint from I and so cannot contain an egg. Therefore the former contains an avoiding egg and must be allowed. This forces the shifted interval of the SAME length L to be allowed. Iterate around the cycle. If 2L<=n, two rotations are disjoint, contradicting pairwise intersection of allowed shores.

Consequently every interval of length <=floor(n/2) is forbidden. When n is even, a balanced cut has both sides forbidden, impossible. When n is odd, the orientation is uniquely the strict-majority orientation: all and only intervals longer than n/2 are allowed. For odd n>=7, choose four distinct centers with successive positive clockwise gaps summing to n, each gap at most floor(n/2)-1. This is possible since 4(floor(n/2)-1)>=n (and n>=4). After deleting these four centers, each surviving component projects to one closed arc of length gap+1 (including endpoints as the relevant surviving leaves; if consecutive centers are deleted the isolated leaf-link pair projects to the two consecutive bags). All these arcs are forbidden. This contradicts the hitting threshold. These proofs use only the cheap bag cuts and four-vertex deletions, and exclude order >=5 for all n!=5.

### The positive five-ring

At n=5 take all connected sets whose projection contains at least three bags as eggs. Two such projections meet; a cut below five cannot split a bag, hence the family is compatible. It remains to show no deletion of four vertices hits it. Count the deleted centers:
- Zero or one: at least four surviving centers in a connected run.
- Two adjacent: three surviving consecutive centers. Two nonadjacent: center runs of lengths two and one. The two-run extends to a third bag via at least one of its two boundary leaf links unless both links are destroyed. Destroying those two extensions uses both remaining deletions, on distinct leaves, leaving the one-run with both its extensions and thus three bags.
- Three: if the two surviving centers are adjacent, at most one extra deletion cannot kill both boundary extensions. If nonadjacent, they have four extension paths with disjoint leaf endpoints; at most one extra deletion leaves one surviving center with both its extensions, spanning three bags.
- Four: the remaining center and its two undamaged extensions span three bags.

Thus sn>=5. To exclude six, an order-six witness must still respect the rotation implication using its cheap bag cuts. It must have the strict-majority orientation. Deleting all five centers leaves isolated leaf pairs supported on two bags, forbidden, contradicting the hitting threshold. This proves sn=5 independently of the size of M>=5.

## 4. Infinite unrooted nonrejecting fixed points

At h=r=5 and n>=6 let F be all singleton bag shores. Each viable component is precisely one meeting at least two bags. Every deletion H of at most four vertices leaves a viable component meeting ANY prescribed interval of at least two bags. It is enough to use two consecutive bags in that interval. Otherwise every interbag edge incident with those two bags must be destroyed by H (an undeleted edge yields a viable component). The incident interbag support consists of three center edges forming a length-three path and three disjoint leaf edges, whose endpoint sets are disjoint from the center edges. Its minimum vertex-cover size is 2+3=5, impossible. This is valid for n>=4 including wraparound.

Hence F is a closed forbidden set with no complementary pair and nonempty domains. Since component projections are connected intervals or the full cycle, cheap-cut compatibility of two components is equivalent to intersection of their bag projections: disjoint proper arcs can be separated by the cheap cut isolating one, and intersecting projections cannot be separated by a bag-monochromatic cut. Every live projection contains two consecutive bags, and the preceding property gives a compatible live component in every other deletion domain. Thus even simultaneous unbounded propagation and arc consistency leave a nonrejecting fixed point on these infinitely many NO instances. This statement concerns the unrooted relaxation; the h-set condition is treated next.

The rotation proof supplies a useful stronger rule beyond unconditioned propagation: if one short shore is provisionally allowed, force its translates by four-vertex deletion implications, contradicting complementarity/disjointness. This eliminates every length <=n/2 before the four-center obstruction. Failed-literal/implication reasoning, not repeated unconditioned propagation, is the new ingredient.

## 5. Genuine anchored h-set counterexample (18 vertices)

Take n=6 and M=5, Q={l_0,l_1,l_2,l_3,l_4}, X={c_0,l_0,r_0,c_3,l_3}. Then |Q|=|X|=5. Each cheap crossing graph contains a matching of size at least three (two disjoint leaf edges and at least one center edge), while the smaller Q-side has size <=2; Q is admissible by the preceding necessary charge test. X meets all intervals of length >=3. It is an actual bag in the following width-four decomposition, with central bag X and two attached paths. The bag lists on the first path are

    {c0,r0,c3,l3,c1}
    {r0,c3,l3,c1,l1}
    {c3,l3,c1,c2}
    {c3,l3,c1,c2,r1}
    {c3,l3,c2,r1,l2}
    {c3,l3,c2,r2}

and on the second path are

    {c0,l0,c3,c4,r3}
    {c0,l0,c4,r3,l4}
    {c0,l0,c4,c5,r4}
    {c0,l0,c5,r4,l5}
    {c0,l0,c5,r5}.

Every edge occurs in a bag and each vertex occurs on a connected subtree. Thus this is a permitted full-size anchor of the previous theorem, not an arbitrary extra promise.

Let F be all six singleton and six adjacent-pair bag shores. It contains every cheap shore disjoint from X and has no complementary pair. For each of the binom(18,4)=3060 possible four-vertex deletions, retain every component meeting Q and projecting to >=3 bags. The exact finite certificate below shows these retained domains are nonempty and every domain meets every interval of length >=3. Specifically either the domain contains an interval of length >=4 (automatically intersects every >=3 interval), or contains at least two DISTINCT three-bag intervals (only one can be disjoint from a given three-bag interval). Here is the full count by deleted centers:

| deleted centers | contains >=4-bag live component | otherwise (>=2 distinct triples) |
| --- | ---: | ---: |
| 0 | 495 | 0 |
| 1 | 1320 | 0 |
| 2 | 918 | 72 |
| 3 | 168 | 72 |
| 4 | 6 | 9 |

The table is certified by exhaustive exact integer bitset graph search, not a randomized sample. The [standalone checker](../sims/propagation_barrier_agent29.py) independently enumerates every deletion, tests the stronger direct interval-intersection property, and also runs actual anchored propagation from F_0. It reaches exactly F after one nontrivial round, with 12 forbidden shores and no rejection. Every live component is compatible with a live member of every other domain, since its projection has >=3 bags and the table certifies that interval's intersection. Consequently even the fully anchored Q-based refinement with arc consistency cannot eliminate this candidate at ANY depth, although sn=4 by Section 3. This is a finite counterexample to the completeness hope raised by the earlier all-successful finite regression. It is not a complexity lower bound and does not disprove the adaptive transversal theorem (the bounded marker stage may still decide it).

The checker also enumerates every complementary orientation on n=4,5,6 and directly tests all deletion domains; feasible orientation counts are respectively 0,1,0, confirming the analytic theorem without assuming its rotation lemma. Local Python 3 execution PASS. These finite checks are not needed for the infinite-family proof. The first cycle depth bound is analytic as well.

## 6. Scope and remaining question

The new obstruction differs from the earlier unbounded UNREFINED danger packing: it disproves completeness of the propagation and pair-consistency rules themselves, including at a genuine h-set/full-bag anchor. The infinite all-star family alone strengthens the unrooted relaxation barrier. The subsequent [mixed star/clique ring theorem](refined-danger-stretch-agent29.md) establishes the stronger unbounded rooted refined-danger transversal at full anchored fixpoint. The original k-only FPT question remains open. Next investigate stronger implication/failed-shore reasoning and whether a parameter-bounded description of the resulting closure exists; do not infer general completeness from these ring examples. External priority and independent review remain pending. No original-solution count increment.

**Further result.** The [mixed-ring extension](refined-danger-stretch-agent29.md) gives arbitrarily large NO instances with a fixed admissible Q and genuine width-four anchor X, and n-7 disjoint refined-danger supports surviving unlimited propagation and arc consistency. Thus the remaining NO-side bound for the adaptive parameter also fails; conditional/multi-domain reasoning is needed.

**Full classification.** [Exact mixed star/clique ring profile](mixed-ring-profile-agent29.md) now gives the scramble number of every mixed ring with arbitrary placements and heavy multiplicities: n=3 gives 5; n=4 gives 4 iff all four stars; n>=5 gives 4 iff at least six stars. This includes the all-star theorem above. Analytic all-order proof; 88 rotation classes diagnostic.
