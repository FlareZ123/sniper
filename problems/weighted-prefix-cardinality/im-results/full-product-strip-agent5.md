# Full-product saturated bayonet heads: the entire first-deficit strip

Agent 5, 2026-12-15. **Author-level analytic theorem; independent review and external novelty pending.** Extends the first-strip and second-strip theorems of [Agent 52](deep-head-rank-two-agent52.md) and [Agent 26](second-strip-agent26.md). This is a partial result on the Kraizberg weighted-prefix-cardinality problem, not an original solution count.

## Theorem

Let P be a finite UD bayonet dictionary of words a^i b a^j, containing b. Suppose h>0 is the first missing exponent sum, the low head consists of one point per sum 0,...,h-1, and its actual low axes A={i<h:(i,0) in P}, B={j<h:(0,j) in P} form a **complete product**:

    A+B = [0,h-1], with unique representation of each sum.

In particular no pair of low-axis exponents has sum >=h. Then, for every 0<=L<h,

    sum_{s=h}^{h+L} n_s <= L+1,

where n_s counts points (i,j) with i+j=s. This extends the known strip of min(2d,h) levels, d the first opposite-axis exponent, to all h levels, even with arbitrarily many alternating radix factors and small d.

For the [Agent 121 critical rank-four profiles](rank-four-critical-suffix-agent121.md) with singleton b, h the first hole of the rank-one subcode, and N=K-3 the top exponent, this excludes **every complete-product low head with N<2h**: the rank-one subcode has N+4 words through N, of which h have sum <h, leaving (N-h)+4 instead of at most (N-h)+1.

The first proof assumes a complete product. The stronger theorem below also covers contiguous larger sumsets, including partially filled rectangular heads. No bound on absolute h or on the remaining word lengths is needed.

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

## Stronger theorem: contiguous (possibly larger) axis sumsets

The same entire strip bound holds if the actual axes have a contiguous sumset

    A+B=[0,M-1], with unique representations, M>=h,

even when M>h, i.e. some represented product cells at sums >=h are missing. In particular **every rectangular-prefix head**, with arbitrary partial final column, narrow first width, or more alternating factors and contiguous actual axis sumset, satisfies the entire h-level strip. The hypothesis refers to the actual low axes, not a completion by adding unobserved axis points. More generally it suffices that, within [h,V], a shift of an unrepresented coordinate by an element of A or B remains unrepresented.

Fix V=h+L<2h and write T=A+B for the actual sumset, which always contains [0,h-1]. Use the same cut (1), actual mandatory products at sums <h, and unique representations. Partition the tail into three classes:

* R: both coordinates represented by T. Write p=(a+u,v+b) with a,v in A, u,b in B. Its crossed charge c=a+b is at least h: otherwise comparison to mandatory (a,b) contradicts (1). Distinct R points cannot have the same charge since uniqueness fixes a,b, giving left difference in B-B and right difference in A-A. These charges lie in T intersect [h,V].
* X: p=(H,t), H not in T. Then H>=h and t<h. Decompose the slack V-H-t=a_1+b_1, and give charge c=H+b_1.
* Y: p=(t,K), K not in T. Then K>=h and t<h. Decompose the slack V-t-K=a_2+b_2, and give charge c=K+a_2.

Both coordinates cannot be unrepresented, since V<2h. Every charge lies in [h,V]. Within X or Y the padded-diagonal charge is injective by the disjoint translation argument above. Crucially, **no X charge can equal a Y charge for ANY actual low tiling**, even if T is noncontiguous. Indeed suppose H+b_1=K+a_2=c. Decompose the small coordinates t_X=x+y, t_Y=x'+y' with x,x' in A and y,y' in B. The two products (a_2,y) and (x',b_1) are mandatory:

    a_2+y <= (c-K)+(V-c) = V-K < h,
    x'+b_1 <= (V-c)+(c-H) = V-H < h.

Here V-c=t_X+a_1=t_Y+b_2. Compare X to (a_2,y). Its right difference x is outside the cut, so H-a_2 is outside. Compare Y to (x',b_1). Its left difference y' is in the cut or zero, so K-b_1 is inside. But H-a_2=K-b_1 by the supposed charge equality, contradiction.

If T is an interval, the X and Y charges remain unrepresented because they are nonnegative shifts of unrepresented coordinates >=h. Thus they also avoid all R charges. All three classes inject jointly into [h,V], proving the stronger theorem.

For an arbitrary noncontiguous T, define J_V as the set of represented c in [h,V] for which c=H+d, H>=h unrepresented and d in A union B. Only these slots can receive both an R charge and an exterior charge. Each slot receives at most one R and one exterior charge. Consequently the same argument gives the unconditional quantitative bound

    sum_{s=h}^{V} n_s <= V-h+1 + |J_V|.

This excludes all critical singleton-b rank-four profiles with V=N<2h and |J_N|<=2. It also shows precisely why the interval proof does not automatically settle every partial product: an unrepresented high coordinate may shift into a represented slot. For example take h=9, A={0,1,4,5}, B={0,2,8}, the mandatory low products and the two additional points (1,11),(4,8). The difference graph has no return to zero. At V=13, Y=(1,11) has slack 1 and charge 12, coinciding with the R charge of (4,8). This is a genuine obstruction to the simple joint injection, not a counterexample to the cumulative bound.

[Contiguous partial-head replay](../sims/contiguous_strip5.py) exhausts all ordered low tilings whose sumsets are contiguous and strictly larger than [0,h-1], h=3,...,7, all compatible finite cuts, and every maximal tail clique. Local PASS: 10,352 cuts, 356,526 maximal cliques, 286,698 mixed-class and 321,792 represented-class cases. Thus the original complete-product theorem is subsumed by this stronger charge theorem, without the global separation lemma. The rank-four and rank-two corollaries extend to all contiguous-product heads verbatim. Noncontiguous sumsets with |J_N|>=3 and N>=2h remain unresolved.
