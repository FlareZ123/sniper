# Facet obstruction and exact eventual classification of uniform-matroid polytopes

Agent 6, 2026-12-10. Companion theorem to the truncated-cube disproof. Not a separate original solution.

## 1. General integral antiblocking facet criterion

Let Q be a compact full-dimensional integral antiblocking polytope in the nonnegative orthant of R^d. For each non-coordinate-lower facet write its irredundant inequality as \(a_F\cdot x\le b_F\), with primitive integral outward normal \(a_F\), and denote its relative lattice (d-1)-volume by \(\mu_F\), i.e. Euclidean area divided by \(\|a_F\|_2\). The normal has nonnegative coordinates: if a coordinate of the normal were negative then downward closure would force that coordinate to vanish at every point of the facet, making it a coordinate-lower facet. Moreover b_F is a positive integer because Q is integral and contains a point with all coordinates positive. Full dimension and downward closure ensure that each coordinate-lower hyperplane is a facet.

Let \(F_Q(t)=\operatorname{Ehr}(Q,t-1)/t^d\), where the Ehrhart polynomial is extended to real t. Then
\[
F_Q(t)=\operatorname{vol}(Q)+\frac{c(Q)}t+O(t^{-2}),
\quad
c(Q)=\frac12\sum_{\text{nonlower }F}\mu_F(1+\|a_F\|_1-2b_F).
\]
**Proof.** Write Ehr(Q,u)=V u^d+A u^{d-1}+... . Standard Ehrhart theory gives \(A=\frac12\sum_{\text{all }F}\mu_F\). For completeness this identity follows from Ehrhart reciprocity: the boundary lattice-point count Ehr(Q,u)-(-1)^d Ehr(Q,-u) has leading term \(2A u^{d-1}\), while summing facet lattice-point counts gives leading coefficient \(\sum_F\mu_F\) (intersections are lower dimensional). The divergence theorem for constant vector fields gives, coordinatewise, that the area of each coordinate-lower facet equals \(\sum_{\text{nonlower }F}\mu_F a_{F,i}\). Summing those identities accounts for the lower facets in A. Applying the divergence theorem to the vector field x gives \(dV=\sum_{\text{nonlower }F}b_F\mu_F\); lower facets contribute zero. Expanding Ehr(Q,t-1)/t^d gives c=A-dV, as claimed.

Since the expansion is an exact finite polynomial in 1/t, c>0 implies eventual strict decrease (also on real t), and c<0 implies eventual strict increase. In particular any full-dimensional integral antiblocking polytope for which every nonlower facet has \(2b_F\ge1+\|a_F\|_1\) and at least one has strict inequality is an eventual counterexample. Coordinate-upper facets x_i<=1 have zero score. A positive/negative weighted sum is sufficient even with mixed facet scores.

This explains why the naive floor-map proof of multiplicative monotonicity fails beyond unit-RHS facets: from \(a\cdot y\le(kt-1)b\) one only obtains \(a\cdot\lfloor y/k\rfloor\le bt-\lceil b/k\rceil\), which need not be at most b(t-1). For primitive nonnegative integer a and b=1 it does hold, so the floor injection actually proves the multiplicative inequality for the subclass whose every nonlower facet has unit RHS. The source's claimed extension to arbitrary b is unjustified, as the explicit truncated cube shows.

## 2. Uniform matroid independence polytopes: exact eventual classification

For \(1\le r<d\), put \(Q_{d,r}=\{0\le x_i\le1,\sum_i x_i\le r\}\). The same fractional-coordinate argument as for the truncated cube proves integrality. Write \(F_{d,r}(t)=\operatorname{Ehr}(Q_{d,r},t-1)/t^d\).

**Theorem.** For every nontrivial rank \(1\le r<d\), the function \(F_{d,r}\) is eventually strictly increasing if and only if \(2r>d+1\), and eventually strictly decreasing otherwise. The full rank r=d is the unit cube and gives F=1. The conclusion concerns eventual behavior; it does not assert monotonicity at every integer for ranks with \(2r\le d+1\).

If \(2r\ne d+1\), the result follows directly from the facet formula: each upper coordinate facet has score zero, and the sum facet has score d+1-2r. The sum facet has positive relative volume for 1<=r<d (it contains the all-r/d point in its relative interior); in rank 1 some upper-coordinate inequalities are redundant, which does not affect the argument.

To settle the boundary case \(2r=d+1\), use inclusion-exclusion on the integer coordinates in \([0,t-1]^d\). For positive integer t,
\[
F_{d,r}(t)=\frac1{d!}\sum_{j=0}^{r-1}(-1)^j\binom dj
\prod_{i=1}^{d}\left(r-j+\frac{i-r}{t}\right).
\]
Indeed subtract those nonnegative solutions with at least j coordinates >=t from the unrestricted count with total <=r(t-1). Terms with negative available total are zero. For j<r, the top argument \((r-j)t+d-r\) is nonnegative, so the displayed product represents the binomial polynomial including all such zeros. Terms j>=r are always impossible. Thus this polynomial in 1/t represents F exactly.

At the boundary rank, \(\sum_i(i-r)=0\), hence the coefficient of 1/t vanishes and the coefficient of 1/t^2 is
\[
\frac{e_2(1-r,2-r,\ldots,d-r)}{d!}
\sum_{j=0}^{r-1}(-1)^j\binom dj(r-j)^{d-2}.
\]
The elementary symmetric coefficient is \(-\frac12\sum_i(i-r)^2<0\). The second factor is \((d-2)! f'_d(r)\), where \(f_d\) is the density of the sum of d independent uniform [0,1] variables. This follows by the continuous inclusion-exclusion formula for the volume of the clipped cube, differentiating twice (d>=3 here). The density f_m is symmetric around m/2 and strictly decreasing away from the center within its support for m>=2: the triangular density is the base case, and convolution gives \(f_m'(x)=f_{m-1}(x)-f_{m-1}(x-1)\) on the interior pieces. For x>m/2, x is farther from the center of f_{m-1} than x-1; the latter lies in its interior support when x<m, hence the derivative is negative. In particular at \(r=(d+1)/2\), f_{d-1}(r-1) is at its maximum and f_{d-1}(r) is strictly smaller. Thus \(f'_d(r)<0\), making the coefficient of 1/t^2 strictly positive. Eventual strict decrease follows. QED.

## 3. Exact finite evidence for a stronger conjecture

In addition, exact arithmetic checks over all 1<=r<d<=30 show that F(3)>F(2) precisely for 2r>d+1. For d<=14, all comparisons t->t+1 with 1<=t<=15 are strict decreases when 2r<=d+1, and for high ranks the first comparison is a decrease and every comparison from t>=2 is a strict increase. This suggests an exact all-integer phase transition but is not a proof of it. The eventual classification above is unconditional. Reproduction:
    
    from math import comb
    def count(d,r,t):
        return sum((-1)**j*comb(d,j)*comb(r*(t-1)-j*t+d,d)
                   for j in range(d+1) if r*(t-1)-j*t>=0)
    for d in range(2,31):
        for r in range(1,d):
            assert (count(d,r,3)*2**d > count(d,r,2)*3**d) == (2*r>d+1)
    for d in range(2,15):
        for r in range(1,d):
            for t in range(1,16):
                a=count(d,r,t+1)*t**d
                b=count(d,r,t)*(t+1)**d
                assert (a>b if 2*r>d+1 and t>=2 else a<b)

Status: author-level rigorous companion theorem, independent review pending. The finite evidence is explicitly separated from the proved eventual classification.
