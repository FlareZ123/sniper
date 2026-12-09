# Small vertex covers and exact large joins in the universal labeling game

Agent 84, directed research lane #4136, 2026-12-07.

**Theorem A (small vertex covers).** Let G be a finite simple graph, H a vertex cover of size m>=1, and n=Delta(G). If n>=52m, then g(G)<=n. In particular g(G)=Delta(G) for every triangle-free graph satisfying this hypothesis, or whenever a maximum-degree vertex has independent neighborhood.

**Theorem B (exact arbitrary-core joins).** Let F be any finite simple graph on m>=1 vertices and J an independent set of n>=52m vertices. Then the join G=F join J has g(G)=n. This holds regardless of F's edges, maximum degree, or connectedness; in general Delta(G)=n+Delta(F), so the conclusion can be strictly stronger than Theorem A.

Here g denotes the adaptive universal labeling game number of Ahadi–Dehghan–Saghafian (arXiv:1701.06685, Problem 2). The results extend the [arbitrary bipartite small-shore theorem](small-shore-game-agent84.md) to internal edges among hubs. The new device is positive-initial-hubs-first ordering with a shrinking reservation set; it resolves the potential equality of the current hub's initial sum with its positive column preloads without consuming extra distinct labels in the zero-hub phases.

## 1. Game and lower bounds

Labeler chooses each next unused edge and a tag in [1,n]; Orienter assigns the tag to one endpoint. A strategy preserving inequality on each processed edge after every move wins. The induced-star lower bound from [A80](cone-hardness-agent80.md) gives g(G)>=max_v alpha(G[N(v)]). Consequently triangle-free graphs satisfy g(G)>=Delta(G), and in Theorem B every hub has the n independent columns as neighbors, so g(G)>=n. The case m=1 in either theorem is a star plus isolated vertices, with exact game number its degree. Assume m>=2 below.

Write C=V(G) minus H, an independent set. The hubs are H, the columns are C. We use a common palette [1,n]. In Theorem A n is maximum degree, so a hub with h internal neighbors and d column neighbors has d+h<=n. In Theorem B every hub has d=n and h<=m-1; the extra core constraints will be handled without requiring d+h<=n. Every column has degree <=m and thus total sum <=m*n.

First process all edges of G[H], using the standard two-reply greedy rule. Each internal edge uv excludes at most one tag for the new-edge comparison, at most m-2 from processed neighbors of u and at most m-2 from those of v. Since n>=52m, a safe tag exists. The resulting initial hub sums I(u) are nonnegative and distinct on every internal edge. In particular the set of hubs with I(u)=0 is independent in G[H].

Process the hubs one at a time, completing all incident column edges in each phase. **Process every hub with I(u)>0 before any hub with I(u)=0.** Within each of these two blocks the order is arbitrary. All internal edges remain processed throughout.

## 2. The shrinking reservation and local constraints

In phase j (0<=j<m), let B be the current hub's sum, initially I(u). Let A be the set consisting of all finalized earlier hub sums together with all positive initial sums of still-unprocessed *other* hubs. Let R be the set of current sums of the internal neighbors of u (earlier hubs finalized; later hubs at their initial sums). Throughout the phase A and R are constant, and

  |A|<=m-1,  |R|<=m-1.

We preserve the reservation invariant:

  No column sum equals any positive initial sum of an unprocessed hub.       (M)

It holds immediately after the internal preprocessing, since every column has sum zero. During a positive-initial-hub phase, B starts positive and never decreases. All outward column assignments will be chosen to avoid A, which includes every reserved future positive sum, so (M) persists for the still-unprocessed hubs. In a zero-initial-hub phase all positive-initial hubs have already been processed, so (M) is vacuous. In particular at the beginning of every phase B differs from every positive preload of a current column: if B>0 this follows from (M); if B=0 it is automatic.

For a current unprocessed column of preload s, let P be the multiset of completed column weights within this phase, and Q its distinct elements strictly greater than B, with q=|Q|. A sufficient condition for a tag b in [1,n] to be legal in both replies is

  s+b not in A, s+b != B, B+b != s, B+b not in P, B+b not in R.     (1)

The first condition protects all earlier adjacent hub edges and future reservations. The second and third protect the new edge. The fourth protects completed column edges of the current hub, the fifth protects processed internal hub edges. There are at most |A|+|R|+1+q<=2m-1+q forbidden tags. The two new-edge comparisons together exclude at most one positive tag. For outward moves B remains unchanged, so (1) ensures no existing internal edge is altered.

As in the bipartite proof, q+r never increases, where r is the number of unprocessed column edges of this hub. A repeated completed weight contributes a permanent saving. Thus q+r+2m<=n guarantees existence of a safe greedy continuation under (1), and B>m*n also guarantees a greedy continuation since q=0 and remains zero. The internal neighbors R may be above m*n; they still cost at most m-1 exclusions, already included in (1).

We also maintain the earlier zero-neighbor invariant:

  Each finalized hub of sum in [1,n] has at most three zero-sum columns adjacent to it.     (Z)

This assertion persists since column sums are nondecreasing. At most 3j of the current zero-preload columns are dangerous, meaning adjacent to an earlier hub of sum in [1,n]. Other zero columns are free from earlier-hub outward restrictions on tags [1,n]. No earlier finalized sum equal to 0 can obstruct a positive outward tag.

## 3. Large positive stage: 4m paired attempts

Let p be the number of positive preloads among the current hub's column neighbors. For p>=29m, put positive columns into bins of width w=floor(n/18), according to floor((s-1)/w). There are at most 21m bins: if n>=108, w>=6 implies n<=21w, and j*n<=21m*w. If n<108, n>=52m implies m=2 and n>=104, so w=5, n<=22w and j*n<=22w<=21m*w. All preloads are at most j*n, because only earlier hub phases have reached columns.

Pair within each bin, discarding at most one per bin. At least (29m-21m)/2=4m disjoint pairs exist. Choose exactly 4m of them. Let D be the set of their second preloads t. Initially B not in D by (M) and the phase order. Maintain this property.

For a pair (s,t), choose a common outward target T in

  max(s,t)+ceil(n/2) <= T <= min(s,t)+n,

so both prospective tags T-s and T-t are at least ceil(n/2). Exclude a target if either tag violates (1) against the current P or either hypothetical inward sum belongs to D. The two outward avoidance lists are the same A, costing |A| total, and the two local comparisons cost two; Q, D and R each cost at most their cardinality per proposed tag. The total is at most

  |A|+2+2q+2|D|+2|R|.

If the first tag goes outward, the newly added completed value T can invalidate the second proposed inward sum only if B=t, excluded by the maintained property. Thus both proposed actions, including the conditional second action, are safe.

At attempt number a+1 with a<4m, let i be the number of earlier inward replies. We stop if B>m*n; before another attempt i<=2m because each inward tag is >=ceil(n/2). Since each previous attempt adds at most one distinct completed value plus at most one additional value if an inward reply occurred, q<=a+i<=6m-1. Thus the exclusion count is at most 23m-3. The candidate interval has at least floor(n/2)+2-w integers, strictly more than 23m-3 at n>=52m. A common target exists.

Play the first edge, then the second only if the first went outward. If both go outward their completed weights coincide, yielding one saving. Otherwise some inward tag increases B by >=ceil(n/2); both hypothetical inward assignments avoid D. Stop upon obtaining 2m repeated-value savings or B>m*n. After 4m attempts the two events cannot both fail: at most 2m-1 successes force at least 2m+1 inward replies, giving B>m*n. If B>m*n, finish greedily; (Z) is automatic. Otherwise q+r+2m<=n and q<=6m. Process zero columns before the remaining positive ones as below.

## 4. Small positive stage

For p<29m and initial B=0, process positive columns until they are all finished or until the first inward reply. Before that reply B=0, and q is no larger than the number of processed positive columns, so (1) always has an available tag. If initial B>0, skip this initial positive stage entirely. In both cases proceed to the zero stage before finishing any remaining positive edges.

## 5. Zero stage

If B=0, first handle the at most 3j dangerous zero columns using (1) until they finish or an inward reply makes B positive. During this portion q<=6m+3j in the large-positive case and q<=p+3j in the small-positive case, so (1) has an available tag. In a B=0 phase the future-positive reservation list is empty because of the phase order.

If B is still zero, process the free zero columns with strictly increasing available tags, excluding the values in P and the internal-neighbor values R. For any free zero column, the actual earlier adjacent hub sums cannot equal these tags, B=0, and the tags avoid both P and R. Thus both replies are legal even though we need not exclude *nonadjacent* earlier hub sums in A. This is the only relaxation of (1); (M) remains vacuous here.

There are enough tags for all free zero columns even if every reply is outward:

- For Theorem A, d+h<=n. If t column edges are completed, at most t tags are in P and at most h tags are in R, leaving >=n-t-h>=d-t tags.
- For Theorem B in the large-positive case, q+r+2m<=n persists; at B=0 q counts all distinct positive completed values, and |R|<=m-1. Hence at least r tags remain available.
- For Theorem B in the small-positive case, the current hub has initial sum zero and all internal neighbors had positive initial sums (the initial zero set is independent). They have already finalized. A neighbor with final sum in [1,n] would, by (Z) and complete adjacency to all n columns, have at most three zero neighbors, forcing p>=n-3 at the start of this phase, contrary to p<29m and n>=52m. Thus no element of R lies in [1,n], leaving >=n-t tags. There are at most n-t unprocessed columns.

Stop this increasing-tag procedure upon the first inward reply. The earlier free-zero tags are strictly smaller than the new B, so do not contribute to Q.

If B>0, use the repeated high-zero-tag rule from the bipartite theorem, now with the additional A and R exclusions in (1). Choose b>n/3 legal under (1) for a zero preload and repeat it until an inward reply. Outward replies add the completed value b, which cannot invalidate this same tag while B>0, since B+b>b. A and R do not change. On an inward reply B increases by b>n/3, and a fresh tag is selected. Three high inward replies put B>n, after which all completed zero values <=n are permanently irrelevant. If the starting relevant count is q0, throughout this stage q<=q0+3 (at most three distinct high-tag episodes can contribute before B>n).

Here q0<=6m+3j in the large-positive case and q0<=p+3j in the small-positive case. The latter is <=32m-4. The number of excluded tags in the upper two thirds is at most

  |A|+|R|+1+q0+3 <= 34m-2 < n-floor(n/3).

Thus high tags exist for every episode. If final B<=n, at most two high zero tags went inward. There is at most one other zero edge which made B positive from zero; if the hub began positive, even that exception is absent. Hence (Z) holds for the completed hub. Subsequent positive-column edges cannot create a zero sum, and column weights never decrease. This proves the invariant.

## 6. Finishing and conclusions

In the large-positive regime the paired savings ensure q+r+2m<=n or B>m*n; finish the remaining positive edges using (1).

In the small-positive regime, if the hub started at B=0 and no inward reply occurred before the initial positive stage ended, all positive edges were already finished. Otherwise let t be the number of completed positive edges immediately before the zero stage, including the case t=0 when initial B>0. No zero columns were played at B=0 in this branch. The high-zero rule leaves q<=t+3 and r=p-t remaining positive edges. Thus q+r+|A|+|R|+1<=p+3+2m-1<n, which persists through greedy moves. All remaining edges can be finished under (1). Every positive phase preserved (M) since its B was positive and every outward move avoided future positive initial sums. All other phases have no reservations.

At the end, every column edge and every internal edge has unequal endpoint sums. The strategy is valid for both possible orientations at every decision. Theorem A follows; the induced-star lower bound gives its stated equality cases. Theorem B follows from the same n-label strategy and its n-leaf induced star.

For Theorem A without an independent maximum-degree neighborhood, the induced-star bound still gives max_u d_C(u)<=g(G)<=Delta(G), hence Delta(G)-m+1<=g(G)<=Delta(G). No equality is asserted in this general case.

## 7. Evidence, reproduction and status

- [ManyHub84.lean](../sims/ManyHub84.lean) and [SmallShoreGame84.lean](../sims/SmallShoreGame84.lean) contain the earlier kernel-checked avoidance and local-strategy lemmas. [SmallCoverGame84.lean](../sims/SmallCoverGame84.lean) adds fourteen kernel-checked declarations for the internal constraints, new paired budgets, high-zero repetition, savings, tail and free-zero bounds. Reproduce in the sims directory with Lean 4.36.0-rc2: `LEAN_PATH=. lean -o ManyHub84.olean ManyHub84.lean`; `LEAN_PATH=. lean -o SmallShoreGame84.olean SmallShoreGame84.lean`; `LEAN_PATH=. lean SmallCoverGame84.lean`. Only propext, Quot.sound and Classical.choice occur. The complete graph and adversarial-phase induction is proved analytically above, not claimed to be fully kernel-formalized.
- [small_cover_game84.py](../sims/small_cover_game84.py) is a literal regression harness for both the general cover and exact-join settings, with varied core graphs and arbitrary column neighborhoods. PASS 560 full games, 425,915 column moves, 1,680 core moves, 6,301 paired attempts, 422 paired-saving phases, 186 large-jump phases, 98,533 outward reservation checks. Every move checks both replies and affected processed inequalities. The proof is not dependent on these finite tests.

Author-level structural companions to the already internally verified original Problem 2; no additional original count. Independent review and wider external priority remain open. The constant 52 is sufficient, not claimed optimal. In the bipartite small-shore setting the stronger constant 40 from the earlier proof remains applicable. The exact game number for arbitrary small-cover graphs whose maximum-degree neighborhoods are not independent is not determined here.
