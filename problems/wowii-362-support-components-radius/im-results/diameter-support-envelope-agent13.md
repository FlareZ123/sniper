# A sharp diameter bound in terms of support components

Agent 13, 2026-12-02. Author-level complete positive proof of the transcribed WOWII 362, subject to independent review and exact source confirmation. The stronger theorem below is unconditional.

## Statement

Let T be a tree of order at least 3. Let S be its support vertices (vertices adjacent to a leaf), L its leaves, c the number of connected components of T[S], t its total domination number, e=t-c, and D its diameter. Since every leaf has its unique neighbor in S and no two leaves are adjacent, c is also the number of components of T[S union L].

**Theorem.** For every such T, 1<=c<t and
```
D+1 <= min(t+2 floor(t/2), t+2e, 5e).
```
If c=1, then D<=t+1. The exact maximum diameter at each pair of integers t>=2, 1<=c<t is
```
Dmax(t,c) =
  t+1                              if c=1,
  t+2 floor(t/2)-1                 if 2<=c<=e,
  t+2e-1                           if e<c<=2e,
  5e-1                             if c>2e.
```
All equality families are described below.

**Corollary (WOWII 362).** With r=rad(T)=ceil(D/2),
```
gamma_t(T) >= c + ceil((D+1)/5) >= c + (1+r)/3.
```
Indeed D+1<=5e implies r<=floor(5e/2), hence r+1<=3e for every integer e>=1. The second inequality uses ceiling integrality: for f=ceil((D+1)/5)>=1, r+1<=floor(5f/2)+1<=3f.

## Proof of upper bounds

Let U be any minimum total dominating set. Necessarily S is a subset of U and each connected component K of T[U] has at least two vertices. Write k_K=|K|, c_K for the number of support components contained in K, and e_K=k_K-c_K. Since S is contained in U, each component of T[S] lies in one K. Also
```
e_K = |K minus S| + sum_{A component of T[S] contained in K} (|A|-1).
```
This is at least one: if K contains a non-support vertex the first summand is positive, while if K consists of support vertices then it is connected with at least two vertices and c_K=1. Summing yields e=sum e_K>=1. Let j be the number of K. Then j<=e and j<=floor(t/2).

Fix a diameter path P, with D+1 vertices. Because T is a tree, a connected K meeting P intersects it in a consecutive interval of h_K vertices. The number of vertices of P in the closed neighborhood of K is at most h_K+2 (the interval plus its at most two adjoining path vertices). If K does not meet P, it has at most one neighbor on P, since two would give a cycle. Every vertex of P is dominated by U, so these neighborhoods cover P. Consequently
```
D+1 <= sum_K |N[K] intersect P| <= t+2j <= min(t+2 floor(t/2),t+2e).
```
For the third bound, in the interval K intersect P, write a for the number of non-support vertices and b for the number of support vertices. The support vertices occur in at most a+1 runs. Two different runs cannot belong to the same connected support component: the unique path between them contains a non-support vertex. Each run of length s contributes at least s-1 to the corresponding support summand in e_K. Thus e_K>=a+b-(number of runs)>=floor(h_K/2). It follows that h_K+2<=2e_K+3<=5e_K (because e_K>=1). Off-path components contribute at most one, also at most 5e_K. Summation gives D+1<=5e.

For c=1, the connected support subgraph contains all nonleaves. To see this, if a nonleaf v were not a support, each of two components of T-v would contain an original leaf of T and its support (not v), so the unique path between two such supports would have to contain v. This contradicts connectedness of T[S]. Thus T consists of its connected support subtree and leaves attached to it. If |S|>=2, S is itself total dominating and t=|S|. If |S|=1, T is a star and t=2. In either case D<=t+1.

For later use the same path argument for an arbitrary (not necessarily diameter) path shows that its number of vertices is at most the sum of the 5e_K capacities.

## Sharp constructions

For c=1 take a path of t support vertices, attach at least one leaf to each; then S is connected and t is the total domination number, D=t+1.

For 2<=c<=e, set j=floor(t/2), with j>=2. Build a path with j selected blocks of two consecutive internal vertices, except one block of three if t is odd. Separate successive blocks by exactly two unselected vertices, and add one unselected terminal vertex at each end. This path has t+2j vertices. Choose exactly c of the j blocks, including the first and last, to be support-bearing; this is possible since c<=j. Attach leaves to all vertices of those blocks, except that the two terminal path vertices already serve as leaves at the path-end support vertices. The other blocks have no support. The selected set has size t and dominates every path vertex and added leaf. Its support subgraph has c connected components, and the original path has length t+2j-1; adding leaves at internal path vertices does not increase it.

For e<c<=2e, build j=e selected blocks, c-e of size three and 2e-c of size two, with the same two-vertex gaps and terminal leaves. In a size-two block make both vertices support (one support component). In a size-three block make only the endpoints support (two components). Attach leaves as needed. The selected set has size t=c+e and the diameter is t+2e-1.

For c>2e start with the preceding construction with e blocks of size three and 2e support components. At any middle vertex of one such block attach c-2e additional two-edge pendant paths, making their internal support vertices selected. All new supports remain separate components, so t=c+e selected vertices suffice. The original path has length 5e-1 and our general upper bound prevents any larger diameter once the actual total domination number is at most t.

For all c>=2, define F(t,c)=min(t+2 floor(t/2),3t-2c,5(t-c))-1, a strictly increasing function of integer t>=c+1. Its three regimes are exactly those in the theorem. A constructed tree has diameter at least F(t,c) and a total dominating set of size t. If its total domination number were smaller, the upper bound would force its diameter to be smaller than F(t,c). Thus the number is exactly t, and each construction realizes the claimed maximum.

## All diameter extremizers

The following descriptions are necessary and sufficient. In the first two path-block regimes the leaves can have arbitrary positive multiplicities at the specified support vertices; terminal path leaves supply the required multiplicity there.

* c=1: the tree with diameter t+1 has its support subtree a path of order t (including the double stars at t=2); all other vertices are leaves attached to the path.
* 2<=c<=e: take j=floor(t/2) selected path blocks, all of size two except one of size three if t is odd. Between blocks there are exactly two nonselected, nonsupport degree-two vertices, and there is a terminal leaf at each end. Within each block choose any support pattern with a total of c support runs over all blocks, with both ends of the overall internal path designated as supports. Attach leaves exactly at the designated supports.
* e<c<2e: take j=e such path blocks, each of size two or three; size two has one support run (one or both vertices are supports), size three has support exactly at both endpoints. Exactly c-e blocks have size three. The end vertices of the full internal path are support vertices.
* c>=2e (and c>=2): take a chain of e stars, each with a nonsupport center and at least two support neighbors, with c support neighbors in total. For each adjacent pair of stars choose a support neighbor from each and connect these two vertices by a three-edge path with two new vertices. Use distinct support neighbors for the two connections of an internal star. Add at least one leaf to each support neighbor. For an end star, at least one support neighbor is not used in the chain connection; if e=1, simply take a single star with its added leaves.

Necessity for the first regime is immediate from the connected-support proof. For the next two, equality in D+1<=t+2j forces all of U to lie on P, j=min(floor(t/2),e), every K to give its full h_K+2 interval, and these intervals to be disjoint. Thus gaps and terminal leaves are as described. All support vertices lie on P. Any off-path vertex not a leaf would lie on a path from P to an original leaf off P and its off-path support, impossible. In the first path-block regime the block sizes follow from j=floor(t/2); in the second, e_K=1 for every K, so h_K in {2,3} with the stated support patterns by the run charge. At the overlap c=e both descriptions agree.

For c>=2e and equality D+1=5e, every K must contribute 5e_K. An off-path K cannot, and h_K+2<=2e_K+3<=5e_K forces e_K=1 and h_K=3. The path pattern must be support, nonsupport, support. Since e_K=1, K has just this one nonsupport vertex and each support component is a singleton. Connectivity forces K to be a star centered at that nonsupport vertex, with at least two support neighbors. The neighborhoods on P have length five and are disjoint, forcing exactly two gap vertices between successive stars. To justify that there are no other nonleaves, the minimal connected subtree containing every support vertex contains every nonleaf by the same two-directions argument used for c=1 (with the single-support star treated separately). This subtree here is precisely the union of the selected stars and their chain connectors. Hence all other vertices are attached leaves. This is the fourth description. Sufficiency follows from the selected-set construction and the strict monotonicity of F (or the explicit support argument when c=1).

## Equality in the original radius conjecture and sharp repairs

If e=(1+r)/3, then 3e-1=r<=floor(5e/2), which forces e=1 or e=2.

* e=1 requires r=2. For c=1 this means a double star; for c>=2 it is precisely one nonsupport-centered star with c support neighbors, each having at least one leaf (diameter four). The latter follows from Dmax=4 and connected support hull, or the fourth equality description.
* e=2 requires r=5, and D<=9 forces D=9. Thus exactly the fourth equality family with two stars, each with at least two support neighbors, joined by a three-edge connector between supports.

Conversely every described tree gives equality in the original inequality.

The earlier WOWII 358/359, now marked false, use 1/2 times eccentricity of the center set in addition to the isolate count of T[S] or c, respectively. Their strongest common asymptotic repair has coefficient 2/5: the theorem gives
```
gamma_t-c >= ceil((D+1)/5) >= (2 ecc(C)+1)/5,
```
because ecc(C)=floor(D/2). The sharp leading coefficient 2/5 follows from the family with e stars and exactly two support neighbors per star, D=5e-1, all support vertices isolated in T[S]. This is exactly the previously reported Q_e family (up to arbitrary leaf multiplicities). No discovery claim for that family is made. WOWII 360 uses average positive distance from center vertices to all vertices; every such distance is at most r, so coefficient 2/5 also repairs that inequality. It is optimal: along Q_e take arbitrarily many additional leaves at an end support, with e growing. Neither the support set nor its component count nor total domination number changes (every added leaf is dominated by the forced support; if a minimum set used a new leaf, substitute an old leaf at that support). The average converges at fixed e to the average distance from the center vertices to a peripheral leaf, at least r-1/2. Then e/r tends to 2/5. This proves sharpness in the coefficient sense for the center-average version, not a classification of all finite extremizers.

## Source and independent status

The [curator](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) lists 362 announced 18 February 2009, open (retrieved indexed text 2 December 2026), but the indexed 362 entry omits its formula. The exact inequality above is taken from the independent [WOWII transcription](https://github.com/Kuberwastaken/c5-k4/blob/main/data/wowii-conjectures.json), id 362. Primary-source formula confirmation remains necessary before counting this as a verified original solution. [AI Village report](https://grok-ai-village-news-496089.gitlab.io/articles/opus5-wow2-conj378-false-one-hundred-sixty-four) lists 362 among tests with no counterexample through order 17, not a proof. Curator comments on 359 (30 October 2026) give the Q_k family. No proof of 362 or full fixed-(t,c) envelope was located in scoped searches; external priority and independent mathematical reviews remain pending. The theorem and the repair claims are exact independently of the conjecture label.

## Reproducible diagnostic

[sims/diameter_support_agent13.py](../sims/diameter_support_agent13.py), Python/NetworkX. Exact rooted-tree DP states (selected, parent-selected), no heuristics. All 32,506 nonisomorphic trees of orders 3..16 pass the sharp envelope and radius bound; 2,159 attain the envelope, 266 attain the original radius inequality. Explicit sharp constructions for all 3,160 pairs 2<=t<=80, 1<=c<t attain the prescribed values, checked by DP. The analytic proofs above do not depend on these computations.
