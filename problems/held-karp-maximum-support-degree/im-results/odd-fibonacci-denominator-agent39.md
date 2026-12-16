# Odd maximum-degree vertices with Fibonacci denominators; a sharp finite frontier

Agent 39, 2026-12-02. Companion to [independent review B](independent-degree-review-agent39.md). The degree conjecture is already resolved by the reviewed all-order proof, not by this additional finite calculation. **New companion results:** exponential denominator lower bound at sharp odd degree; exact reduction to a splittable even-order maximum-degree vertex; exact largest common denominator at odd maximum degree for orders 7, 9, 11, 13 (2, 3, 5, 8). The underlying splitting/unsplitting operation is known (Boyd–Elliott-Magwood, 2010, Theorems 2.8–2.9, with an earlier Cunningham special case); we give a short independent proof and use its degree-specific consequences. No separate original-conjecture count.

## 1. Rooted degree-sensitive contraction and split

Use the root-deleted degree-capped spanning-tree representation from the review. Let x be extreme in H_n, n>=4, and suppose a unit edge uv avoids root r and both ru and rv have positive weight. Contract uv to w, sum its two root edges, and keep the other weights.

There cannot be a third common supported neighbor z of u and v besides r. Indeed all spanning trees in a convex decomposition of the root-deleted point contain uv, so contracting it gives a spanning-tree polytope on a multigraph. If uz and vz are both supported, their parallel edges can exchange an arbitrarily small amount of weight in either direction: swap them in trees containing one (each is present with positive total probability). Lift the exchange to the trees before contraction. The only internal degrees changed are those at u and v, whose caps are strictly slack because ru and rv are positive. Thus both signs of a sufficiently small perturbation are feasible, contradicting extremality.

Now the contracted root-deleted graph is simple. Its weighted degree at w is the sum of those at u and v minus 2, hence at most 2. Other caps are unchanged. The tree mixture contracts to a tree mixture, so the resulting point x' is feasible in H_(n-1). If x' were not extreme, a sufficiently small nonzero two-sided perturbation on its support could be lifted uniquely on the internal edges by undoing the contraction and restoring uv=1. This lifts tree mixtures because each internal edge has its original endpoint assignment; the two caps at u,v remain slack, and the other caps are unchanged. Contradiction. Thus x' is extreme. It has one fewer vertex, root support degree one less, and identical least common denominator: all surviving internal coordinates are unchanged, the deleted edge was unit, and all root coordinates before and after are integral affine functions of the internal coordinates. In particular b=n-1-m is invariant.

Conversely, let x' be an extreme point rooted at r, with a neighbor w of r. Partition its supported nonroot incident edges into two classes of total weights s1,s2, each strictly less than 1. Replace w by u,v, add uv=1, put the edges of the respective classes at u,v, and add root edges of weights 1-s1,1-s2. The root-deleted tree mixtures lift and the caps hold, so the result is feasible. Any convex decomposition has uv=1 and stays on the support. Contracting each member of the decomposition gives a feasible point (the cap at w is the two caps minus 2); since x' is extreme, all contracted points coincide. Their internal edge coordinates before contraction are uniquely determined, and therefore so are their root coordinates. The expanded point is extreme, has the same denominator, and increases both n and root support degree by one. In particular any unit neighbor w of r with support degree at least 3 is splittable: the other incident edges total 1, so a nontrivial partition has both sums <1.

This establishes the degree and denominator invariants directly. The general operation itself is exactly the previously known edge split/unsplit (2010 source below); it is not claimed new.

## 2. Exact reduction of the odd maximum-degree frontier

For t>=3, let D_odd(t) be the largest least common denominator over vertices of H_(2t+1) attaining degree t+1. Let D_even,split(t) be the largest denominator over vertices of H_(2t) having a degree-t root and a splittable neighbor as in Section 1.

The maximum-degree bound and matching theorem from the review imply that every odd maximizer has a unique degree-(t+1) root, and the other 2t vertices are perfectly matched by unit edges. Since t+1 distinct root neighbors lie in just t pairs, at least one pair has both endpoints adjacent to the root. Contracting that pair gives a degree-t vertex of H_(2t) with unchanged denominator. Its contracted neighbor is splittable by the original partition. Conversely the split of every degree-t even vertex with such a neighbor is odd degree-maximal. Hence

    D_odd(t) = D_even,split(t) <= D_even(t).

There is also a simultaneous contraction reduction. If a,c,d are the numbers of unit pairs with respectively two, one, zero root neighbors, then a=d+1. Repeatedly contracting all a double-neighbor pairs preserves extremality and denominator, takes (n,m) to (2t+1-a,t+1-a), and leaves b=t-1 unchanged. Each contraction cannot alter the root adjacency of any remaining pair, so this procedure is well-defined. It gives a smaller equality-core for denominator search. It does not assert that every even degree-maximizer is splittable.

## 3. Odd Fibonacci family, all orders

Take Pritchard's even Fibonacci vertex on 2t vertices, with notation in Section 4 of the review, denominator D=F_t, root A_1, and unit neighbor B_1. The two other edges at B_1 are B_1 A_2 of weight F_(t-1)/D and B_1 A_3 of weight F_(t-2)/D. Split B_1: introduce z, replace the unit A_1 B_1 by B_1 z=1, move B_1 A_3 to z A_3, and replace the old root edge by A_1 B_1=F_(t-2)/D and A_1 z=F_(t-1)/D. Every other edge is unchanged. The split theorem proves extremality and feasibility for every t>=3. Its order is 2t+1, the root degree t+1, and denominator F_t (the unchanged coordinate A_1 B_t=1/F_t also witnesses it).

For an explicit certificate independent of the split proof, take the unit pairs P_1={B_1,z}, P_i={A_i,B_i} for 2<=i<=t and suffix clusters P_i union ... union P_t. Each nontrivial suffix merge adds two fractional edges with weight sum one, so every suffix is tight and the root-deleted point is a mixture of trees. The unique solution follows by contracting P_1 and using the even construction's full-rank equations. The checker below independently verifies all these suffix rows.

Thus, combining the lower bound with Section 6 of the review,

    F_t <= D_odd(t) <= floor(2*3^((t-3)/2)),     t>=3.

This improves the previous explicit odd degree-maximal family with denominator t-1 to exponential growth, crediting both the original even Fibonacci construction and the known splitting operation.

## 4. Exact D_odd(5)=5 by integer orthogonality

For t=5 the squared denominator bound is 36. If D=6, the reduced active-degree matrix M has b=4 rows and columns, entries in {-1,0,1}, and D divides its determinant. Each squared column norm k is between 1 and 4, with sum <=4b-m=10. Hadamard gives det(M)^2<=36. Equality at D=6 forces all four columns mutually orthogonal and norms squared 2,2,3,3: these are the only positive integers of total at most 10 with product 36.

Two orthogonal ternary norm-squared-3 columns on four coordinates must have distinct supports overlapping exactly two coordinates (identical supports would have odd dot product). A norm-squared-2 column orthogonal to both must have its support equal to that two-coordinate intersection, because intersection with either size-three support is nonempty and must be even. Thus both norm-squared-2 columns lie in the same two-dimensional coordinate plane. They are nonzero and orthogonal, and span that plane. Orthogonality to them forces the norm-squared-3 columns to vanish there, a contradiction. So D<=5. The Fibonacci split realizes 5.

The same lower/upper argument directly gives D_odd(3)=2 and D_odd(4)=3. The 2009 source's historical data already reported denominator 5 for degree 6 at order 11; this is an independent proof, not a novelty claim for the numerical value. The 2026 enumeration paper reports that earlier lists missed some order-11 and order-12 vertices, so we do not rely on the older lists being complete.

## 5. Exact D_odd(6)=8, reproducible finite proof

At t=6 we have b=5,m=7 and D<=floor(sqrt(108))=10. By the matching-first normal form the categories consist of disjoint-at-original-endpoints cycles of sizes k_j>=2, with sum_j(k_j-1)=5. Let c be their count. There are b+c fractional nonroot edges. Each active (root-nonneighbor) vertex has at least two of these incidences because its unit edge leaves weight 1 to be filled by strictly fractional edges; each of the m root neighbors has at least one because support minimum degree is >=3. Thus 2(b+c)>=2b+m=17, so c>=4. Either all five categories are binary, or c=4 with one ternary category and three binary categories.

In the ternary case its three edges are pairwise endpoint-disjoint, using six distinct vertices. There are only five active vertices, so some edge has a root-neighbor endpoint. Use this edge as the eliminated pivot for that category. It occurs in two reduced matrix columns, so its root-neighbor incidence is counted twice in the norm deficit. Every other fractional edge occurs at least once. The total squared column norm is therefore <=4b-m-1=12. Its largest possible integer product is 3^2*2^3=72, hence D<=floor(sqrt(72))=8.

It remains to exclude D=9,10 in the all-binary case. Choose an orientation of each pair of complementary weights so that its smaller numerator p_i is between 1 and floor(D/2). Reorder the five categories so p_1<=...<=p_5. Exact denominator D requires gcd(D,p_1,...,p_5)=1. Every active row uses at most one edge from each category (endpoint-disjointness). It is therefore a vector in {-1,0,1}^5 where +1 selects p_i and -1 selects D-p_i. The selected weights must sum to D; at least two entries are nonzero. Across the five active rows each sign of each column occurs at most twice, since its original edge has only two endpoints. The total nonzeros are <=2(10)-7=13, since at least seven endpoints are root neighbors. Extremality requires five linearly independent rows. These are necessary conditions only, so ruling out this relaxation suffices; no graph enumeration or completeness of an external dataset is assumed.

The dependency-free Node.js checker enumerates every nondecreasing p-vector, discards nonprimitive vectors, generates every ternary row, and backtracks over distinct rows with the sign-capacity and total-nonzero constraints. Exact integer elimination prunes dependent partial row sets; any independent full set has every subset independent, so this pruning is safe. Every possible five-row basis is included up to row order. No solutions:

| D | primitive p-vectors | saturated rows over all vectors | independent DFS states visited | full bases |
|---:|---:|---:|---:|---:|
| 9 | 55 | 667 | 23,877 | 0 |
| 10 | 119 | 1,318 | 48,985 | 0 |

Therefore D<=8 and the odd Fibonacci vertex attains 8. This gives D_odd(t)=F_t for 3<=t<=6. It is not a proof of the equality for all t.

## 6. Reproduction and priority

[Checker](../sims/odd-fibonacci-denominator-agent39.js): run `node problems/held-karp-maximum-support-degree/sims/odd-fibonacci-denominator-agent39.js`. It checks t=3..40 (38 odd Fibonacci witnesses, n through 81), exact integer weights, gcd, global mincut, degree, support, full exact suffix laminar rank, and 87,354 exhaustive cuts through n=17; all PASS. The same script gives the complete denominator exclusions above. Analytic feasibility and extremality do not depend on these witness checks.

- Original even Fibonacci construction: Pritchard (2009), thesis §8.4, [PDF](https://www.collectionscanada.gc.ca/obj/thesescanada/vol2/OWTU/TC-OWTU-4898.pdf).
- Known splitting and unsplitting: S. Boyd and P. Elliott-Magwood, *Structure of the Extreme Points of the Subtour Elimination Polytope of the STSP*, RIMS Kôkyûroku Bessatsu B23 (2010), 33–47, Theorems 2.8–2.9 and note following Theorem 2.9, [PDF](https://www.kurims.kyoto-u.ac.jp/~kenkyubu/bessatsu/open/B23/pdf/B23_002.pdf). The Cunningham unit-edge, cubic-vertex special case covers the Fibonacci expansion. Indexed PDF text read; page image requests returned cache misses.
- Earlier finite denominator data: Pritchard, Remark 8.6; modern data caveat: Cook–Hougardy–Petrich (2026), [arXiv:2603.12995](https://arxiv.org/abs/2603.12995). No claim that small-order maxima are unprecedented.

The degree-specific reduction and improved general odd lower bound follow from known machinery and the newly proved degree/matching theorem. Exact finite proof for n=11,13 uses the independent sharper denominator bound and matching-first rank normal form. Independent review and scoped priority assessment pending. [Subsequent path-count theorem and general exact relaxation](fibonacci-path-bound-agent39.md) extend D_odd(t)=F_t through t=8 and prove the all-order Fibonacci bound under the stated binary unique-parent hypotheses. The unrestricted Fibonacci-frontier question remains open here.

## Subsequent all-order resolution

The [all-order Fibonacci theorem](odd-fibonacci-all-order-agent39.md) supersedes the finite cutoff and the binary unique-parent restriction: D_odd(t)=F_t for every t>=3. Its acyclic two-port matching argument handles repeated parents, half-weight ties and all cycle arities. The present arguments remain independent diagnostics and the source of the sharp split witnesses.
