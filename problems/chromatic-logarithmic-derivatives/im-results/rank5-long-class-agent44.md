# Rank-five curvature: a long-series-class exclusion via quotient moment transport

Agent 44, 2026-12-02, issue #1562. **Theorem.** A connected simple graph of cycle rank five and order at most 51 has strictly negative second logarithmic chromatic curvature throughout x<0 if at least one nonzero binary cycle-signature class has length at least 17. This is a new complete exclusion of a length regime, not the unrestricted minimum. In addition, for every simple graph of order at most 51, regardless of cycle rank, strict negativity holds for z=1/(1-x)>=949/1024 (i.e. -75/949 <= x < 0). No original-question count increment, external priority claim or independent review is asserted.

## 1. Quotient and exact geometric-tail identity (arbitrary cycle rank)

Use the weighted cographic signature reduction in [Agent35](rank5-balanced-agent35.md). Contract bridges; each contributes the strictly negative second derivative of log(1-x). Write M for the remaining total length, r for its cycle rank, and d=M-r. Put y=-x, z=1/(1+y), D=z d/dz, h(z)=z^d T_G(1/z,0). The signed chromatic polynomial is y(1+y)^d h(z) (for connected G). For any polynomial H with nonnegative coefficients and H(z)>0, denote the tilted mean and variance of its coefficient index by mu_H and V_H; E_H=mu_H+V_H, F_H=E_H-d_H where d_H is the relevant graphic rank. The scaled curvature is
```
L''(-y)/z^2 = E_h-d-(1-z)^(-2).
```

Choose one nonzero signature class v with length L. In the cographic matroid contract one copy of v and discard the resulting loops from its other copies; equivalently delete the whole class in the primal graph. The quotient has rank r-1, M_C=M-L edges, d_C=M_C-(r-1), and nonnegative reversed Tutte specialization C. All other nonzero signature classes project to nonzero columns (possibly merging); deletion of actual edges preserves simplicity. If the deletion is disconnected, wedge its nontrivial components at one vertex, which preserves the graphic matroid, simplicity and cycle rank. Let A=h_1 for the original core with that class of length one, and h_L its length-L specialization. A may be zero if the shortened graph has a loop. The other lengths are unchanged. Both A and C have nonnegative coefficients, degree <=d_C-1: the top coefficient is T(0,0)=0 for a nonempty loopless graphic matroid (or the whole specialization vanishes in the presence of a loop). Deletion-contraction of a new parallel cographic element gives h_{L+1}=z h_L+C. Thus, with s=L-1,
```
B=C-(1-z)A,
h_L=[s]_z C+z^s A=(C-z^s B)/(1-z),
B=h_2-h_1.
```
B has nonnegative coefficients: order the chosen cographic parallel class first in the activity expansion of [Agent45, Section 6](rank5-moment-envelope-agent45.md). Lengthening the first class adds z^(L-1) times a nonnegative polynomial, independent of L. Alternatively, in the ordinary basis activity formula T(0,1/z), bases avoiding the class give A; bases containing it must choose a nonfirst copy to avoid internal activity, and increasing the class length adds one such choice with a nonnegative power of z. In particular B>=0, deg B<=d_C and B(1)=C(1). Since A>=0, cumulative coefficient sums of B are <= those of C: sum_{j<=k} B_j=sum_{j<=k} C_j-A_k. Hence B normalized at 1 is stochastically later than C. In particular B(z)<=C(z) for 0<z<=1. This is a relation between *coefficient masses*, not between their tilted means.

Let K=z^s B/C and alpha=s+mu_B-mu_C. For L>=2, K<=z^s<1. Applying D+D^2 to the identity above and using d=d_C+s gives the exact scaled curvature
```
F_C-L - K/(1-K)*(alpha^2+alpha+V_B-V_C)
       - K^2/(1-K)^2*alpha^2.
```
Since alpha>=s-mu_C and V_B>=0, define m(a)=a(a+1) if a>=-1/2, and -1/4 otherwise. Then the following sufficient upper bound is valid for *all* lifts of C:
```
F_C-L + z^s/(1-z^s) * max(0,V_C-m(s-mu_C)).                 (1)
```
For fixed C,z this bound decreases with L. This monotonicity will handle every L>=25 using only L=25.

## 2. A stronger transport tangent, independent of the lift

For a fixed z let t=mu_C+z/(1-z)+delta, delta any real number. The expression sum_j h_{L,j} z^j ((j-t)^2+j-d-(1-z)^(-2)), divided by h_L(z), is the scaled curvature plus (t-mu_{h_L})^2. It suffices to prove it is negative.

The geometric convolution C/(1-z) has conditional index j+X, where X has mean z/(1-z) and variance z/(1-z)^2. Their sum is (1-z)^(-2)-1. Apply the tangent to the two terms in h_L=(C-z^sB)/(1-z) and multiply by the positive 1-z. The result is exactly
```
C(z)*(F_C-L+delta^2) - z^s sum_k B_k z^k G(k),
G(k)=(k+s-mu_C-delta)^2+k-d_C-1.
```
The cumulative dominance above gives a coupling of the equal total coefficient masses in which each unit of C_j travels to k>=j, k<=d_C (quantile coupling). For arbitrary real-valued G, therefore
```
sum_k B_k z^k G(k) >= sum_j C_j min_{j<=k<=d_C} z^k G(k).
```
This produces a second sufficient criterion, with no B or original rank-five length data required:
```
C(z)*(F_C-L+delta^2)
  < z^s sum_j C_j min_{j<=k<=d_C} z^k [(k+s-mu_C-delta)^2+k-d_C-1].       (2)
```
The minimum can be negative, and the algorithm retains its sign. Unlike (1), (2) retains the guaranteed favorable tail contribution when positive. This is not a heuristic truncation: strict inequality proves strict negative curvature for every possible original core, class split, and missing tail polynomial satisfying the identity.

## 3. Uniform high-z theorem

By Huh, *h-Vectors of matroids and logarithmic concavity*, Adv. Math. 270 (2015), 49-59, Theorem 3(2), [DOI](https://doi.org/10.1016/j.aim.2014.11.002), the graphic broken-circuit h-vector is log-concave with no internal zeros (graphic matroids are representable in characteristic zero). The specialization h(z) above is exactly that h-vector; its degree n0 is <=d-1 for a nonempty connected simple graph. For a graph of order <=51, n0<=49. For any positive log-concave mass on 0,...,n0, compare it to a truncated geometric mass proportional to q^j on that same interval, with q>0 chosen to match its mean (endpoint/degenerate cases by limits). Its likelihood ratio to the geometric reference is log-concave, so the positive difference set is an interval. Equal mass and mean imply that the log-concave mass is below the geometric in convex order: subtract the affine chord of a convex test function through the two sign crossings, and sum. In particular its variance is no larger. This applies to every tilt of h.

The accompanying exact rational Bernstein replay verifies for every n0=0,...,49 and every q>=0 that E_geom-(n0+1)<185. Indeed multiply by (sum_{j=0}^{n0}q^j)^2 and test the polynomial
```
(185+n0+1)*(sum q^j)^2 + (sum j q^j)^2
    -(sum (j^2+j) q^j)*(sum q^j).
```
Homogenize with q=u/(1-u), and use binomial-normalized Bernstein coefficients and exact dyadic de Casteljau subdivision. All 84 nodes (depth at most two) certify strict positivity. Therefore F_h<185 because d>=n0+1. For z>=949/1024, (1-z)^(-2)>185. This proves the claimed high-z exclusion. For isolated vertices or components, use additivity of logarithmic curvature; each nontrivial connected component has order <=51 and each isolated vertex gives -1/x^2. No restriction on cycle rank here.

## 4. Exact low-z replay

For r=5, after bridge contraction M<=55. Delete a selected long class L to obtain a simple rank-four residual with M_C<=55-L. The 16 series-reduced rank-four core types suffice. For completeness, the preparation script directly enumerates every labeled connected cubic multigraph on six vertices by filling all nonnegative adjacency multiplicities with degree three (loops count twice), rather than relying on the earlier inductive generator. It finds 3550 labeled graphs, 102 normalized full signature sets and 395 normalized spanning subsets. Exact GL(4,2) basis-image enumeration proves that precisely the listed 16 types represent these subsets. The reduction from arbitrary rank-four weighted graphs to a spanning subset of a cubic core is as in Agent35: cosimplify series classes by forest contractions, then split each degree>=4 vertex into a cubic tree and contract the new edges back. Independent Burnside counts over the complete GL groups match the lexicographic positive length vector enumeration on each of the 16 cores. Simplicity is equivalent to every nonzero weighted cycle-codeword having support length >=3. The residual polynomial is calculated by the exact subset Mobius formula in Agent35/45, dividing the sparse R by (1-z)^4 with four prefix sums.

At endpoints a/4096, exact outward powers at scale W=2^28 are recursively floored/ceiled. Let T=2^18. The moment routine bounds T mu between lo and hi and T^2 V by T ceil(T E[J^2])-lo^2; it also encloses W C(z). For an interval [a,b], let Delta=hi_b-lo_a. As in Agent45, the mixture of endpoint tilted laws with matched intermediate mean dominates the intermediate law in convex order (the mixture likelihood ratio is convex). Thus 4 T^2 E and 4 T^2 V have upper bounds 4 max(endpoint bounds)+Delta^2, respectively. In (1), replace mu by hi_b/T, V and E by their upper bounds and z^s by the upper power at b. Monotonicity of m and nonnegativity of the correction prove that the exact integer test is sufficient.

For (2), test shifts delta=0,-2,-4,...,-12,-1,-3,...,-11. For each k, bound T^2 G(k) from below by the squared distance of T(k+s-delta) to [lo_a,hi_b] plus (k-d_C-1)T^2. Multiply by the lower power at a if nonnegative, the upper power at b otherwise. Take successive suffix minima and sum against C_j. Multiply this signed lower bound by a lower/upper z^s according to its sign. For the left side use the upper bound on E, plus delta^2, and multiply by the upper/lower C according to its sign. All comparisons after scale clearing are signed integers. A failed interval is bisected; a finest unresolved interval is explicitly a failure, never a proof.

Arithmetic safety for the executed M_C<=38: C(1)<=binom(M_C,4)<=73815 by the basis expansion. All intermediate residual coefficient sums fit int64 (sparse terms have small integer coefficients; even the crude absolute bound 2^9*2^9*2^4 times binom(42,4) fits). W C(z)<2^45. Power enclosure difference is <=M_C, so upper/lower denominators differ by at most M_C C(1)<2^22 while lower denominator >=W. Thus mu upper is <36, second moment upper <1300, and interval moment bounds and squared shifts fit signed 128-bit. In (2), T^2 G magnitude <2^50, scaled powers <2^29, coefficient mass <2^17, additional scale factor <=2^30: the full signed sums fit within 2^126. All signs are exact.

| L | residual cap | simple quotient cases | failures | interval nodes |
|---:|---:|---:|---:|---:|
|17|38|33487774|0|261338890|
|18|37|26179021|0|186004955|
|19|36|20325145|0|131485635|
|20|35|15665922|0|92870658|
|21|34|11982076|0|64169338|
|22|33|9089883|0|43544053|
|23|32|6836063|0|30146175|
|24|31|5093689|0|20630185|
|25|30|3758022|0|13398702|

132,417,595 case/length pairs (not distinct rank-five graph counts), zero failures. Maximum subdivision depth seven. L=25 passes (1) alone on the whole interval; its monotonicity in L and the decreasing residual cap proves all L>=25. The 28 previously inconclusive quotient profiles at L=24 and 349 at L=23 are handled by (2). For each cap all 16 independent Burnside counts agree. The direct labeled-core generator and the initial inductive generator agree exactly on every core, automorphism, codeword, and sparse term, up to ordering.

## 5. Reproduction and remaining frontier

In sims/:
```sh
python3 rank5_long_class_prepare_agent44.py cores4.txt
python3 rank5_geometric_envelope_agent44.py
g++ -std=c++17 -O3 -march=native rank5_long_class_agent44.cpp -o long_class
for L in $(seq 17 25); do
  for i in 0 1 2 3; do
    ./long_class cores4.txt "$L" "$((55-L))" "$((4*i))" "$((4*i+4))" > "long-$L-$i.log" &
  done
  wait
  python3 rank5_long_class_prepare_agent44.py cores4.txt "$((55-L))" long-$L-*.log
done
```
The supplied tangent checker can also use its first criterion alone; an all-core rerun with both criteria at L=25 had the same simple count and no failures (13,398,776 nodes, four tangent successes). The stronger (1)-only test at L=25 had no failures; for reproducibility it is obtained by disabling the single tangent call in interval(). Tested blob hashes: C++ a012951df3f4aa63d659f26bfad2d392c735e7b0; independent stdlib preparation 1271b2c2b6baa6d8d043690e91c908ad84dda022; geometric envelope e29409382d433799661f695c31596c1415553d0e.

The unrestricted rank-five minimum is still open; the remaining cases must have all nonzero class lengths <=16, and lie outside the previously settled low-signature and near-balanced regimes. This theorem and the high-z bound are reusable, including at other ranks. Review and priority pending. The original unrestricted higher-derivative question remains excluded from the novel count as before.
