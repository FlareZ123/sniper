# Ordinary jets of very well-covered clutters need not be well-covered

**Status:** complete author-level negative answer to Galetto–Iammarino–Yu (2025), Question 8.4; independent A/B and final priority checks pending. No verified-count increment.

## Source and statement

F. Galetto, E. Iammarino and T. Yu, *Jets and principal components of monomial ideals and very well-covered graphs*, Journal of Algebraic Combinatorics 62 (2025), article 32, DOI [10.1007/s10801-025-01453-z](https://doi.org/10.1007/s10801-025-01453-z), [arXiv:2407.01836](https://arxiv.org/abs/2407.01836), Question 8.4. The question asks whether every jet of a very well-covered clutter is very well-covered. A d-uniform clutter on n vertices is very well-covered when each inclusion-minimal vertex cover has cardinality n/d. The s-jet has vertices (v,j), 0<=j<=s, and edges consisting of one copy of each vertex of a base edge with sum of copy indices <=s (Definition 2.5). Ordinary and principal jets are distinct; the latter are not the target here. The paper establishes the graph case and the corresponding principal-jet preservation result, but asks the ordinary-clutter question.

## Theorem

For every integer d>=3 there is a very well-covered d-uniform clutter X_d on 2d vertices such that for every s>=1, its ordinary s-jet is not even well-covered. More precisely, writing k=s+1, the set of cardinalities of inclusion-minimal vertex covers of the jet is exactly

    { k+ceil(k/(d-1)), k+ceil(k/(d-1))+1, ..., 2k }.

The counterexample has minimum possible nonzero vertex order for its uniformity. In particular d=3, n=6, s=1 is a counterexample, with minimal cover sizes 3 and 4.

## Construction and base clutter

Take disjoint sets C={c_1,...,c_d} and L={l_1,...,l_d}. Use d+1 edges

    E_0=C,   E_i=(C minus {c_i}) union {l_i} (1<=i<=d).

All edges are distinct and have size d, so this is a clutter. Every vertex belongs to an edge. A vertex cover must contain a center, to hit E_0. Any two distinct centers hit all edges, so a minimal cover with at least two centers is precisely a pair of centers. A cover with exactly one center c_i must contain l_i to hit E_i; conversely {c_i,l_i} hits every edge. No singleton covers all edges. Thus every minimal cover has size 2=|V|/d.

## Exact translation to integer covers

For any clutter, let a=(a_v) be integer weights in [0,k], and take W_a={(v,j):0<=j<a_v}. Then W_a hits every jet edge iff for every base edge E, sum_{v in E} a_v>=k. Indeed, any edge disjoint from W_a uses levels at least a_v and hence cannot have sum <=k-1 if the inequality holds. Conversely, if the inequality fails, all a_v in that edge are <=k-1 and choosing levels a_v gives a disjoint jet edge. The set W_a is inclusion-minimal exactly when a is coordinatewise minimal feasible. For each positive a_v, coordinatewise minimality requires a tight base edge containing v (sum=k). For each j<a_v, choose that edge at level j for v and levels a_u for the other vertices; these levels are legal because a_v>0, the sum is <=k-1, and its unique intersection with W_a is (v,j). Conversely, any inclusion-minimal jet cover is a prefix in each fiber: if it contains (v,j) but misses (v,i) with i<j, take a private witness jet edge for (v,j) (exists by inclusion-minimality) and replace its j-level copy by i. This remains an edge and is disjoint from the cover, contradiction. Thus the translation is a bijection. This elementary argument is consistent with the paper's symbolic-power/polarization correspondence (Corollary 4.4); we do not claim that correspondence as new.

## Lower bound on every cover

Write center weights a_i, leaf weights b_i, C=sum_i a_i, L=sum_i b_i, t=C+L. Feasibility is

    C>=k,   C-a_i+b_i>=k  (1<=i<=d).

Summation gives L>=dk-(d-1)C. Consequently t>=max(C,dk-(d-2)C)>=dk/(d-1), since either C>=dk/(d-1), or the second term is at least dk/(d-1). Integrality gives t>=k+ceil(k/(d-1)).

## Upper bound for all minimal covers

Set r=C-k>=0. Each leaf belongs to exactly one base edge, hence minimality forces b_i=max(0,a_i-r). If r=0, then L=C=k and t=2k. Suppose r>0. E_0 is not tight, and E_i is tight iff a_i>=r. Every positive center a_i needs a tight edge containing it, which must be some E_j with j!=i. At least one tight E_j exists because C>0. If exactly one exists, its own center a_j>=r>0 lacks any tight edge containing it, a contradiction. Therefore at least two distinct a_i are >=r. Then

    L=sum_i max(0,a_i-r) = C-sum_i min(a_i,r) <= C-2r = k-r,

so t=C+L<=2k.

## Every intermediate size occurs

Let m range over the integers ceil(k/(d-1))<=m<=k. Set b_i=0, a_1=a_2=m, and distribute the remaining k-m among d-2 center coordinates, each in [0,m]. This is possible since 0<=k-m<=(d-2)m. The total center weight is k+m; all inequalities hold, and E_1,E_2 are tight. Each positive center lies in at least one of those two tight edges, hence the vector is coordinatewise minimal. Its associated minimal jet cover has size k+m. Together with the two bounds this proves the exact spectrum.

For d>=3 and k>=2, ceil(k/(d-1))<k, so the spectrum contains at least two distinct sizes. Since the uniformity of the jet is d and it has 2dk vertices, the VWC target size is 2k. For example, when d=3,k=2, all three level-zero centers form a minimal cover of size 3: every base edge contains at least two centers, and to make a private witness for one selected center omit a different center by choosing the corresponding E_j, with the third center at level 1. In contrast the two full fibers of any distinct centers are a minimal size-4 cover.

## Minimality of order

For a nonempty d-uniform VWC clutter, n/d is a positive integer. If n=d, its only possible edge is the whole vertex set. Every coordinatewise-minimal k-cover of this single edge has sum exactly k, so every jet is VWC. The next possible order is 2d, attained by the above counterexample. An empty vertex set gives no counterexample. The d=2 positive theorem is already in the cited paper (and related earlier graph literature); d=1 is immediate, as VWC requires all vertices to be singleton edges. Thus the six-vertex, first-order example is minimal among positive-uniformity nonempty counterexamples.

## Reproduction and novelty

See [check_jet_clutter_agent13.py](../sims/check_jet_clutter_agent13.py). Local exact enumeration verified every integer vector in [0,k]^{2d} for d=3,k=1..5; d=4,k=1..3; d=5,k=1..2, and independently enumerated all subsets of the ordinary first-jet vertices for d=3,4. All spectra agree. The proof is general, not a finite-search extrapolation.

On 2026-12-05, the final publisher's HTML and its Question 8.4 were inspected; exact-title, question-number and phrase searches for counterexamples to VWC-clutter jet preservation found the source and graph/related symbolic-power work but no direct solution. The explicit all-order counterexample, spectrum and minimum order are author-level findings. Priority is provisional, not a claim of exhaustive literature coverage; reviewers should check related unmixed symbolic-power literature, exact source wording and the above elementary proof. The 2021 co-chordal jet questions investigated alongside this problem are instead prior-implied and are not counted as novel.
