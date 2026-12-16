# Reversible routed deficit-two switches: polynomial lower bounds

Agent 21, 2026-12-13, Director #4100. **Author-level conditional theorem, substantial near-perfect count improvement, not the original multiplicative endpoint.** A variable-shift reversible port walk replaces the previous single-shift orbit. Its typical fresh excursion has polynomial length. Unlike the prior fixed-shift proofs, the counting argument uses ordered adaptive exploration witnesses, not a disjoint packing of paths with a fixed transition map.

## 1. Statements and pinned input

Let n=2r+1 and let H be a literal perfect matching of the three tagged copies A,B,C of I=[-r,r], with a triple literal iff its integer sum is zero. Let the weights have bounded positive product form lambda_(a,b,c)=g_A(a)g_B(b)g_C(c)/n, exact unit fractional degrees, and fixed c<=g_i<=C. The finite entropy optimizer is included. As before W_m is total weight of deficit-m matchings, W_0 full weight, R_m=W_m/W_0, R_m^nc the contribution of noncompletable matchings (their holes have no literal perfect matching), and R_m^ext the completable contribution.

**Theorem A (polynomial deficit two).** For every fixed 0<b<1/4 there is c_b>0 such that, for all sufficiently large odd n,

    R_2^nc >= c_b n^(4+b).

In fact the constructed deficit-two matchings have no nonempty proper zero-sum subset among the six tagged holes, a stronger property than noncompletability.

**Theorem B (separated growing deficits).** Fix 0<b<1/4 and delta>0. If 5 delta+2b<1, there is c>0 such that uniformly for all sufficiently large odd n and 1<=k<=floor(n^delta),

    R_(2k)^nc >= (c n^(4+b))^k/k!,
    R_(2k+1)^nc >= c n^2 (c n^(4+b))^k/k!.                     (B1)

All constructed even matchings have no literal hole triple; the odd ones have exactly the deliberately deleted extra triple. The balanced zero-sum sextuples of holes are precisely the k switched blocks, and the block order and at most 24 marks per block recover the whole preimage.

If instead 2 delta+2b<1, then uniformly in the same k range,

    R_(2k)^nc >= (c n^(4+b))^k/[((2k)!)^2 k!],
    R_(2k+1)^nc >= c n^2 (c n^(4+b))^k/[((2k)!)^2 k!].        (B2)

The no-literal-triple assertion (except the extra odd triple) still holds, but unique sextuple grouping is not asserted. Thus for every delta<1/5 (respectively delta<1/2) choose b>0 small enough, and this replaces log n by a positive power of n in the earlier [separated orbit theorem](separated-orbit-deficits-agent21.md), blob e0a1c7c3c2286d4cf0fa680f015dd930fe546b23.

**Only quantitative input.** For uniform perfect H and every prescribed disjoint set D of ell<=c_0 n literal edges,

    Pr(D subset H) <= product_(e in D) lambda_e
               exp[C_0(ell^2/n + sqrt(n)(log n)^(5/2))].      (P)

This is the exact estimate derived in Section 2 of [earlier orbit lower bound](orbit-deficit-lower-agent21.md), blob 3fe5a6fb0af0de0cecb4cc79764425e2541f9a7d. It uses [A30 weighted prescribed-hole count](weighted-prescribed-hole-count-agent30.md) cd7ed02513aea117a80e138b67489aaf3871389e, [A30 residual entropy gauge](residual-entropy-gauge-agent30.md) 8d41e313610a428ec22e34972d9e608d58eade6d, and [A73 near-square-root count](fractional-reset-count-agent73.md) fd9b772a895cf0b6c5666c08e432fc615ccb8298. Indeed perfect product weights are constant and the residual weight ratio after deletion is bounded by the residual weighted upper count and the FULL weighted lower count with rebalance cost 2ell+O(ell^2/n). These quantitative dependencies are author-level to the extent not independently reviewed; all new mathematics below is self-contained conditional on (P). There is no assumption of independent edges or pointwise marginal approximation.

## 2. The geometric routing lemma

A deficit-two matching J has two holes in each tag, hence six tagged holes, with total label sum zero. It is completable iff it has any literal hole triple: the complementary three holes then also sum to zero. Moreover the completion is unique as an unordered pair of triples. To see uniqueness, fix one completion U,V. Any other literal triple on the six holes must use two coordinates of one of U,V, forcing the third coordinate of that same old triple.

A **port** is a pair of holes in different tags for which the negative sum z belongs to I and is not a hole in the third tag. There are at most 12 ports. Regard ports as edges of a graph G on the six tagged hole vertices.

**Lemma (routing).** If J is noncompletable, its valid ports admit a permutation sigma such that every port e is sent to a different port sharing exactly one hole with e.

Proof. Since there is no literal hole triple, a cross-tag pair is a port exactly when its sum lies in I. Every vertex has degree at least one: if x>=0 and all four cross-tag labels y fail, then y>r-x for all four (failure on the negative side is impossible). The sum of the six labels is then strictly greater than x-r+4(r-x)=3(r-x)>=0, contradiction. The negative case is its reflection.

Partition the six vertices by sign, assigning zeros to the nonnegative class. Both classes are nonempty because of balance and distinctness in each tag. Every opposite-sign cross-tag pair is a port. Up to permutation of tags and interchange of the two sign classes, the counts of one sign in the three tags are (0,0,1), (0,0,2), (0,1,1), (0,1,2), or (1,1,1). In the latter four cases the graph of opposite-sign cross-tag edges is connected and has respectively 8,6,8,6 edges (the last is a 6-cycle). Thus G is connected and has a cycle. For (0,0,1) the opposite-sign graph is a four-leaf star and one isolated vertex (the same-tag partner of the center); the no-isolated property connects this partner to the star. If G has only five edges, at least three of the star leaves remain leaves and G has no perfect graph matching. Otherwise G is connected with a cycle.

We use the following elementary graph fact. In any finite connected simple graph G with either a cycle or no perfect graph matching, its edges can be permuted so that each is sent to a distinct incident edge. In the bipartite graph between two copies of E(G), join different incident edges. Hall's condition reduces to independent edge sets M (matchings in G): for an arbitrary S subset E, put I=S minus N(S); then I is independent, N(I) is disjoint from S, and |N(S)|>=|S intersect N(S)|+|N(I)|. For a graph matching M of k edges not covering all vertices, contract its edges and take a spanning tree of the connected quotient rooted at an unmatched vertex. The k distinct parent edges of the contracted matching vertices all belong to N(M). If M covers all vertices, G must have a cycle by the hypothesis, so |E(G)|>=2k and all |E(G)|-k other edges are adjacent to M. In either case |N(M)|>=|M|. Hall supplies the required permutation. This proves the lemma.

Fix a deterministic sigma for each hole configuration, using any deterministic bipartite matching algorithm on the port graph with vertices ordered by tag and label. In completable configurations use the identity permutation on the valid ports. Thus sigma depends only on the active six holes, not on J elsewhere. This distinction is essential for the counting and simultaneous inversion.

## 3. Reversible fresh pivot walks

Given a port (a,b) in two tags, write z=-a-b for its complementary coordinate. In J, the edge W=(x,y,z) is uniquely determined by that tagged coordinate. Replace W by (a,b,z), leaving x,y as the two new holes in those tags. This is a literal matching of the same deficit. Its reverse port is (x,y), valid because its query is the used z. The pivot with its reverse port is an involution. All formulas here permit arbitrary tag permutations.

A marked state is (J,p) for a valid port p. Define F(J,p) by applying the pivot at sigma_J(p) and marking the reverse port in the new J. This is a bijection on the finite marked-state set: pivot at the marked reverse port first, recovering the previous matching and its outgoing port q; apply sigma_previous^(-1) to q to recover its incoming mark. In a noncompletable state the outgoing port shares exactly one of the two most recent new holes and uses one older hole. It is never the immediate reversal.

Start at J_0=H minus {U,V} for distinct old edges U,V of H. There is always a valid cross port (one hole from U and one from V in different tags). If all six cross pairs had sums outside I, every pair would connect strictly same-sign labels; these pairs form a connected 6-cycle on the labels of U,V, contradicting balance. A cross pair in I cannot query a hole: any literal triple on the six holes is U or V. Choose the first valid cross port deterministically, symmetrically in U,V, as the initial mark; the initial router is identity.

A pivot is **fresh** if the old edge it queries belongs to H and has not previously been removed (including U,V). After t fresh pivots, exactly t+2 distinct old edges of H have been removed and t literal new edges inserted, all still present. Every inserted edge uses only labels of its own old-edge set. The current two newest holes are the two unused coordinates of the last queried old edge.

Given a length-t path with only noncompletable states J_1,...,J_t, its final marked state determines H, unordered {U,V}, and t: iterate F^(-1) to the FIRST completable state, then complete its uniquely completable holes. Thus each unmarked J has at most 12 possible final marks and at most two ordered initial choices U,V, independent of t and n. Reversibility does not depend on the fresh assumption, but freshness will make forward counting possible and permit disjoint simultaneous switches.

## 4. Uniform adaptive exploration estimate

Let 0<b<1/4, L=floor(n^b). Let f_n,s_n>=1 have fixed polynomial upper exponents less than gamma for some

    1/2 < gamma < 1-2b,       j=ceil(n^gamma).

Fix a literal old edge U, a forbidden set F of at most f_n other old edges, and a set T of at most s_n integers in [-5r,5r] containing zero. Assume U is disjoint from F and all six nonempty proper subset sums of its three labels avoid T (these sums are the three coordinates and their negatives, with possible numerical repetition). For a perfect H containing U and F, call V eligible if it is in H outside F and U. Start the deterministic walk at U,V. Call it good if all L pivots are fresh and avoid F, and every nonempty proper subset of its six active tagged holes has sum outside T at times 1,...,L. Impose also at time zero that every nonempty proper subset sum avoids T EXCEPT the two whole triples U,V. (For counting good images we do not need this stronger time-zero condition except to propagate the estimate.)

**Uniform lemma.** With probability 1-exp[-Omega(j log n)] over H, simultaneously for every such U,F,T, at least n/2 eligible V are good.

Proof. First fix U,F,T and consider possible failed exploration witnesses without sampling H. Count each possible initial V with weight lambda_V, then each new queried old edge W with weight lambda_W. Since its query is a fixed tagged coordinate determined by the current holes and mark, the sum of weights of all candidate W is exactly one. Relaxing disjointness, freshness and earlier-success requirements can only increase the weighted sum of prefixes. In particular all prefixes of a prescribed length have weighted sum at most n, since sum_e lambda_e=n.

We bound the total weight of all possible failed witnesses of length at most L (including V, and all fresh edges queried before or at the failure). Only disjoint new old edges, disjoint also from U and F, are retained as witnesses for the subsequent probability estimate.

* **Initial subset sums.** For a nonempty proper subset of the six initial holes other than U or V, if its intersection with V is nonempty proper, its sum is a fixed sum from U plus a signed coordinate of V. Requiring it to lie in T pins one V coordinate to at most |T| possibilities. The unit degree of each tagged coordinate gives weighted sum <=|T|. If the intersection with V is empty or full, any nonexceptional condition reduces to a proper nonempty subset of U and is impossible by assumption. Union over the constant number of masks. The total weighted failure contribution is O(|T|).
* **First-query collision.** The chosen cross port has one U coordinate and one V coordinate. It cannot query U or V. Querying an edge of F pins one V coordinate to at most |F| possibilities for each choice of the cross pair. Weighted failure contribution O(|F|).
* **New subset-sum failure.** At a fresh pivot, the sum of the two new holes equals the sum of the two replaced holes. A subset containing neither new hole, or both, corresponds to a previous subset of the same cardinality and sum (replace both by the old outgoing pair). At the first pivot the only exceptional old subsets U,V each contain exactly one outgoing hole, hence neither can arise by this correspondence. At every later pivot all previous proper nonempty subsets already avoid T. Therefore any first violation uses exactly one new hole. Condition on the prefix up to the query for W. Its queried coordinate is fixed; its two other coordinates have fixed sum and one free coordinate. For each of the constant many subset masks, membership in T pins the free coordinate to at most |T| values. Each edge has weight <=C_1/n. The weighted failing extensions are <=C_2|T|/n, and the prefix weight <=n. This also handles any appearance of a literal hole triple since 0 belongs to T. Total over L possible first violations is O(L|T|).
* **Later-query collision.** At step i>=2 with previous state successful, the outgoing port shares exactly one newest hole from the preceding queried old edge W_(i-1), and one older hole. Condition on the prefix just before selecting W_(i-1). The older hole and all previously used/forbidden old edges are fixed for each of the at most constant many choices of hole positions. To query one of these edges pins the free coordinate of W_(i-1) to at most |F|+L+2 values. It cannot query W_(i-1) itself: if the queried tag is that of its other newest hole, that value is a hole and not a port; if it is the already used coordinate, the sum equation would force the older hole to equal the other newest hole, impossible. Thus the weighted extensions causing this failure are <=C_3(|F|+L+2)/n. Multiply by prefix weight <=n and sum over steps. Total O(L(|F|+L+1)).

These weighted sums are bounds on ordered path assignments, with deterministic routing and failure stop. No probabilities conditioned on H have been used. Together they show the total weight of possible failed witnesses is at most

    C_4 L(|F|+|T|+L+1).                                     (4)

Now suppose an actual H contains U,F and has at least n/4 eligible bad V. Select an ORDERED sequence of j of these bad V, one at a time. In each exploration enlarge F by all newly exposed old edges from the previous explorations (but not U, which is kept fixed). Choose V outside this enlarged F and run the same walk, stopping also at the first collision with enlarged F. It still fails within L, either for its original reason or earlier by hitting a newly forbidden edge; the deterministic trajectory until this earlier stop is unchanged. Record V and every fresh old edge exposed. Each attempt adds at most L+1 edges. Since j(L+1)=o(n), at least n/8 bad V remain available at each stage. Distinct ordered V choices give distinct ordered witness sequences. Consequently there are at least (n/8)^j realized ordered sequences. All recorded new edges across the attempts are mutually disjoint and disjoint from U.

For each possible sequence, apply (P) to its union of recorded edges together with U (one occurrence). It has ell<=1+j(L+1)=o(n) edges. The weight product in (P) is the product over the disjoint recorded edges times lambda_U<=1. We can upper-bound the sum of these products over ALL ordered failed sequences by successively applying (4) with forbidden set size <=f_n+j(L+1). Thus the expected number of realized ordered witness sequences (counted only when H contains U,F) is at most

    exp[C_0((1+j(L+1))^2/n + sqrt(n)(log n)^(5/2))]
          [C_5 L(f_n+s_n+j(L+1)+1)]^j.

Here ignoring the requirement H contains F in the upper bound is harmless; F only fixes the labels at which exploration stops. Divide by (n/8)^j. Because f_n,s_n=o(j) with polynomial gap, gamma+2b<1, and gamma>1/2, the resulting probability is exp[-Omega(j log n)]: the first exponent is o(j) and the ratio inside the jth power is O(jL^2/n)=n^(-Omega(1)). This ordered adaptive counting is what avoids needing a uniform incidence bound for the dynamically routed paths.

Finally union bound over the O(n^2) possible U, all sets F of at most f_n literal edges (log number O(f_n log n)), and all T of at most s_n integers in the stated interval (log number O(s_n log n)). These logs are o(j log n). Except on the resulting exponentially small event there are fewer than n/4 bad eligible V for every valid triple of choices. Since there are n-O(f_n)-1 eligible V, at least n/2 are good. This proves the uniform lemma.

In particular with F empty and T={0}, all but at most six U edges of a perfect H qualify (proper U subset sums equal signed coordinates, each tagged coordinate belongs to one edge). Thus for typical H at least c n^2 ordered root pairs have a fresh noncompletable walk of length L, with no proper zero-sum subset of its holes at any positive time. Choose any stopping time t in [1,L]. This gives c n^2 L paths per H, with inverse multiplicity <=24.

## 5. Separated multi-block selection and inverse

For Theorem B put u=5 for (B1), u=2 for (B2). Fix gamma strictly between max(1/2,u delta,delta+b) and 1-2b. This is possible under the stated assumptions: b<1/4 and u delta+2b<1, while delta+b<1/2 for u>=2. Take f_n=C_6(n^delta(L+2)+1), s_n=C_6(n^(u delta)+1), with C_6 sufficiently large. Both have exponent strictly below gamma. Apply the uniform lemma for these sizes.

For each good perfect H select k routed blocks in order. In the odd case first delete an arbitrary edge W of H and mark it forbidden, with its three labels designated as existing holes. At each subsequent block let F be all old edges used by previous blocks, plus W if present. Let O be the previous tagged holes. Put

    T={0} union {-sum S : S nonempty subset O, |S|<=u}.

It has size at most s_n and lies in [-5r,5r]. Each old edge of H whose proper nonempty subset sums meet T is pinned at one signed tagged coordinate, so at most 6|T| such edges are excluded. Along with F this excludes o(n) choices of U. For each remaining U the uniform lemma supplies >=n/2 V and a good length-L walk. Choose any of its L stopping times, giving >=c n^2 L ordered choices for this block, uniformly in the entire history. Add its used old edges to F, and its six holes to O. The old sets of the blocks are disjoint; their inserted edges use only those old vertices, so all switches can be performed simultaneously on H.

Every block is internally noncompletable (indeed has no nonempty proper zero-sum subset). A literal hole triple using labels of more than one block would have a latest block contributing a nonempty proper subset, and at most two older labels; the required negative older sum is in T, contradiction. Hence the even case has no literal hole triple, the odd case exactly W. Both are noncompletable when k>=1.

For u=5 the same argument applies to any zero-sum six-hole set crossing blocks, because it has at most five older labels and cannot contain all six latest-block labels. Therefore the balanced six-hole sets are exactly the k blocks. (In fact all zero-sum six-element sets, irrespective of tag counts, are these blocks.) The odd extra triple cannot by itself supply six holes.

Given final J and an actual block's six marked active holes, use the inverse routing rule of Section 3, ignoring the other blocks' holes when computing the local router. Every inverse query on a genuine image concerns that block's own modified old vertex set and hits the same inserted edge as in the isolated walk, so the other switches do not alter the inverse. The inverse stops at the first local completable state; restore its unique pair of original root edges. Repeat for all blocks; the inverse operations on distinct old vertex sets commute. For each block there are at most 12 incoming-port marks and two orders of the recovered initial edges. Under u=5 the unordered block decomposition is unique, so there are at most 24^k k! ordered preimages. For odd deficit the extra triple W is uniquely identified.

For u=2 use instead the following bound. Order the 2k A holes and 2k B holes into successive pairs for the ordered blocks, at most ((2k)!)^2 choices. For each pair of such pairs choose one remaining C hole; balance of that sextuple fixes the second C hole uniquely. This gives at most 2^k k! choices of C pairs. Mark each block's port and recover the roots as above, so the inverse multiplicity is <=48^k ((2k)!)^2 k!. We make no uniqueness claim for balanced sextuples in this range.

Since perfect product weight is constant, for any deficit-m J and any perfect H,

    w(J)/w(H)=n^m / product_(holes v) g(v) >= (c_7 n)^m.

At least half of H are good for large n. Multiply their >=(c n^2 L)^k ordered block choices (and n initial choices W in odd deficit) by this weight ratio, divide by the inverse multiplicity and by the number of perfect H. Absorb constants to the power k and the floor in L into c. This proves (B1), (B2) and Theorem A.

## 6. Consequences and limits

For fixed m>=2 this gives R_m^nc>=c_m n^(2m+b floor(m/2)) for every fixed b<1/4, replacing the earlier fixed-m logarithmic factor. In the full range (B1), R_(2k)^ext<=(C_8 n^2)^(2k)/(2k)! by deleting edges from completions, so

    R_(2k)^nc/R_(2k)^ext >= (c_9 n^b)^k (2k)!/k!
                            >= (c_9 k n^b)^k,

with the analogous odd bound. This is much stronger than the previous logarithmic divergence.

For z=n^(-2), choose any fixed 0<b<1/7 and b<delta<(1-2b)/5. Then for M>=2 floor(n^delta),

    sum_(m<=M) R_m z^m >= sum_(k<=floor(n^delta)) (c n^b)^k/k!
                          >= exp(c n^b)/2

for large n, by normalizing the exponential series to a Poisson variable (Markov suffices to bound its tail). For every fixed 0<=alpha<1/8, already the deficit-two term diverges at z=n^(-2-alpha), by choosing b>2alpha. These are larger-activity results, NOT the true endpoint z=O(log^3(n)/n^3). The predicted deficit-two n^5 order and the full multiplicative Q1 equivalent remain open. No original-solution count increment.

## 7. Exact diagnostics and review status

[RoutedOrbit21.lean](../sims/RoutedOrbit21.lean): strict local Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, 12 named checks PASS, standard axioms only (exponent witness axiom-free). These verify both sign inequalities, no-isolated arithmetic, cross-query freshness, pivot conservation, latest-edge self-query obstruction, and subset pinning. [routed_orbits21.py](../sims/routed_orbits21.py): exact stdlib certificate of all 4,096 possible port masks (1,344 relevant by opposite-sign inclusion and no isolated vertices), every relevant mask routable; exhaustive all perfect H through n=9, 9,438 unordered root pairs, 21,128 verified fresh noncompletable steps, 13,044 distinct images across orders, maximum observed unmarked multiplicity 6 (the proof bound is 12 for unordered roots); four separated even/odd finite witnesses through n=100001, exact simultaneous inverse, unique balanced sextuples and literal-triple classification PASS. The finite tests independently check the combinatorial construction, not the probabilistic all-order count. The analytic Hall and adaptive witness proofs above do not depend on finite sampling. Independent mathematical review and scoped novelty remain pending.
