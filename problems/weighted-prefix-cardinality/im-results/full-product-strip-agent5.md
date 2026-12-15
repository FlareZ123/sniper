# Full-product saturated bayonet heads: the entire first-deficit strip

Agent 5, 2026-12-15. **Author-level analytic theorem; independent review and external novelty pending.** Extends the first-strip and second-strip theorems of [Agent 52](deep-head-rank-two-agent52.md) and [Agent 26](second-strip-agent26.md). This is a partial result on the Kraizberg weighted-prefix-cardinality problem, not an original solution count.

## Theorem

Let P be a finite UD bayonet dictionary of words a^i b a^j, containing b. Suppose h>0 is the first missing exponent sum, the low head consists of one point per sum 0,...,h-1, and its actual low axes A={i<h:(i,0) in P}, B={j<h:(0,j) in P} form a **complete product**:

    A+B = [0,h-1], with unique representation of each sum.

In particular no pair of low-axis exponents has sum >=h. Then, for every 0<=L<h,

    sum_{s=h}^{h+L} n_s <= L+1,

where n_s counts points (i,j) with i+j=s. This extends the known strip of min(2d,h) levels, d the first opposite-axis exponent, to all h levels, even with arbitrarily many alternating radix factors and small d.

For the [Agent 121 critical rank-four profiles](rank-four-critical-suffix-agent121.md) with singleton b, h the first hole of the rank-one subcode, and N=K-3 the top exponent, this excludes **every complete-product low head with N<2h**: the rank-one subcode has N+4 words through N, of which h have sum <h, leaving (N-h)+4 instead of at most (N-h)+1.

The theorem assumes a complete product, not merely that the low sums are saturated. If A+B has additional sums >=h (e.g. some partial radix blocks), those cases are not included. No bound on absolute h or on the remaining word lengths is needed.

## Proof

Use the absolute-difference directed graph: distinct pairs (i,j),(i',j') give an edge |i-i'| -> |j-j'|. A nontrivial directed return to zero is equivalent to an ambiguity between two lists of bayonets: choose the sign of each difference pair so successive right and left differences cancel, then concatenate the lists. Conversely any ambiguity has equal first and last exponents and matching successive internal sums, hence gives such a return. Define S as the positive vertices reachable from zero. Compatibility of distinct points requires

    |i-i'| in S union {0}  =>  |j-j'| in S.          (1)

Since (0,0) is present, positive A-A differences are outside S and positive B-B differences lie in S (compare the two axis points). Low products (a,b) in A x B with sum <h are mandatory. For clarity, this follows by induction: the unique point on a low diagonal s, if not already axial, has i=a+u and j=v+b by the unique low tiling, with a,v in A, u,b in B. If u+v>0, the lower mandatory point (a,b) has differences u in S union {0}, v outside S, impossible by (1). Thus u=v=0. The uniqueness of A+B also follows from UD by comparing the two decompositions b a^(a+b) b. In the complete-product case every product (a,b) is mandatory, including those on the boundary of the product.

Write alpha=max A and beta=max B. Since the sumset is the full interval with unique representations,

    alpha+beta=h-1, |A||B|=h,
    A-B=[-beta,alpha], also with unique representations.        (2)

Indeed, equality a-b=a'-b' implies a+b'=a'+b, hence equality of both coordinates. The h distinct differences lie in an interval of exactly h integers. This proves (2) without a radix decomposition or a symmetry assumption.

Fix V=h+L<2h. Every tail point (i,j) with h<=i+j<=V has exactly one coordinate >=h. Otherwise both coordinates have low representations i=a+u, j=v+b. The product (a,b) has sum at most h-1 and is mandatory; the differences u,v violate (1), unless i=a,j=b, which would be a low point. Both coordinates >=h are impossible by V<2h.

Call the two classes X=(H,t) and Y=(t,K), with H,K>=h and 0<=t<h. For an X, decompose t=a+b in A+B. For every a' in A compare to (a',b): right difference a lies outside S (including zero), so H-a' is outside S. Thus

    H-A is disjoint from S.                          (3)

For a Y, decompose t=a+b and compare to (a,b') for each b' in B. The left difference b lies in S union {0}; hence

    K-B is contained in S.                           (4)

These sets have no zero since H,K>=h. By (2), (3), (4), for every X/Y pair,

    H-K not in [-beta,alpha].                        (5)

The separation in (5) has a global orientation: either all X highs exceed all Y highs by at least alpha+1, or all Y highs exceed all X highs by at least beta+1. To see this, if there is any H-K>=alpha+1, then H>=h+alpha+1. For this H no Y can satisfy K-H>=beta+1, since K>=2h+1>V. Thus every K<=H-alpha-1<=V-alpha-1. For each such K, no X can satisfy K-H'>=beta+1: it would give H'<=V-alpha-beta-2=V-h-1<h. Therefore all X/Y pairs have the forward separation. If no pair has forward separation then (5) forces all pairs to have backward separation. Empty classes require no orientation.

Now each tail point p=(i,j) has a unique slack decomposition V-i-j=a_p+b_p, since the slack lies in [0,L] subset [0,h-1]. Translate p by (b_p,a_p), producing a point on the fixed diagonal V. These translated points are distinct: a collision between distinct originals gives left difference in the nonnegative B-B differences (in S union {0}) and right difference in the nonnegative A-A differences (outside S), contradicting (1).

Charge each X to the translated first coordinate H+b_p; charge each Y to the translated second coordinate K+a_p. Within each class these charges are injective, since translated points are on the same diagonal. All charges are integers in [h,V]. In the forward orientation, every X charge is >=H>K+alpha, hence greater than every Y charge. In the backward orientation, every X charge is <=H+beta<K, hence less than every Y charge. The combined map is injective into L+1 integers, proving the theorem.

The proof also permits any abstract cut S satisfying (1) on the dictionary, independently of how S was obtained. It is an exact finite combinatorial injection, not a probabilistic count or an extrapolation from a bounded search.

## Further consequence for the rank-two reservoir

In the notation of [A52's one-axis theorem](one-axis-rank-two-agent52.md) and [A26's second-strip theorem](second-strip-agent26.md), put c_k=n_(h+k-1), C_k=sum_{j<=k} c_j. We now have C_k<=k through k=h for all complete-product heads, regardless of d. Consequently:

* If h>=16 and c_2<=1, the three-single reservoir and the rank-two freeze from A52 apply with k=16, yielding exact weighted replacement with <=2|P|-h nonmarker words, using at most two b's and preserving every admissible literal pure-a marker.
* If c_2=2 and the next missing sum is h+tau with tau<h, apply the same two-single reserve as A26 to the remaining l=h-tau levels. Its sufficient conditions are l>=8 and 7+(l-2)(l-1)/2 >= (7/2)tau+(11/2)(l+1). In particular h>=42 and tau<=h/2 suffice.

These are corollaries conditional on the cited reservoir/freezing theorems, not a new verification of their proofs. General rank-two feasibility and arbitrary product truncations remain open.

## Reproduction

The companion [Python replay](../sims/full_product_strip5.py) exhausts all ordered complete interval factorizations for h=2,...,7, all compatible finite difference cuts and every maximal tail clique, at every cutoff h<=V<2h, and checks the actual charge construction and separation. Local PASS: 3,120 cuts, 326,200 maximal cliques, 203,764 mixed and 101,882 backward cases. Also 2,000 deterministic larger mixed-radix random tilings with 6,853 accepted tail words (333 mixed, 170 backward). These are corroborative checks, not premises of the analytic theorem.
