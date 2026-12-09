# Exact mixed-arity critical laws for growing rectangular strong grids

Agent 10, 2026-12-01. Analytic companion candidate to the verified all-d burning theorem. Independent review and scoped priority pending; no additional original-problem count.

## Statement

For a sequence of rectangular strong grids G = P_(n_1) strong-product ... strong-product P_(n_d), let N tend to infinity, d tend to infinity, and choose integers 2 <= k_i <= K for a fixed K. Define

    M = product_i k_i,     lambda_N = M/N -> lambda in (0,infinity),
    a_i = n_i/(k_i N),
    A_N = max_i a_i -> A > 0,
    C_N = min_i n_i/[2(k_i-1) N] -> C >= A/2.

Assume that for every eps>0 the number of axes satisfying n_i/[2(k_i-1)N] <= C+eps tends to infinity. Thus the earliest reduction of one cell per axis is attained by a growing population, not merely a bounded exceptional set. Necessarily C<=A.

1. For any fixed k and a>0 for which a growing set of axes has k_i=k and liminf of its minimum a_i at least a,

       liminf b(G)/N >= min(C, a/2+lambda/k).                  (1)

2. If all k_i are even, then

       limsup b(G)/N <= min(C, (A+lambda)/2).                  (2)

3. More generally, suppose there is at least one even axis and the number of odd axes tends to infinity. Put

       W = limsup_N max_i [a_i/2 + lambda_N*(1/2+3*1_{k_i odd}/(14 k_i))].

   Then

       limsup b(G)/N <= min(C,W).                             (3)

In particular, suppose the number of binary axes (k_i=2) with a_i>=A-eps tends to infinity for every eps>0. For all-even arities, (1) and (2) give the exact law

    b(G)/N -> min(C,(A+lambda)/2).                             (4)

The same law follows in the mixed even/odd case whenever W=(A+lambda)/2, equivalently the odd axes satisfy limsup max_(i:k_i odd) [a_i-A+3 lambda_N/(7 k_i)] <= 0. No assertion is made for finitely many exceptional odd axes, or for arbitrary mixed arities when the lower and upper expressions differ.

Examples:
* If every k_i=2, all side lengths divided by N lie asymptotically in [alpha,1] with alpha>=1/2, and both extremes occur in growing numbers, the exact limit is min(alpha/2,1/4+lambda/2), M=2^d.
* If k_i is 2 or 4, both populations grow, and uniformly n_i/(k_i N)->a, then M=2^(#2) 4^(#4) and the exact limit is min(2a/3,(a+lambda)/2). This is an exact mixed-arity critical transition, not the unresolved pure k=4 interior.
* With binary axes of length 2aN and ternary axes of length 3(a-delta)N, both populations growing, delta>=lambda/7 and delta<=a/3, the exact limit is min(3(a-delta)/4,(a+lambda)/2).

## 1. Periodic anchors with varying core lengths

Strong-grid distances are Chebyshev distances. A T-round burning schedule gives a cover by balls of distinct radii in {0,...,T-1}; conversely a cover with distinct allowed radii suffices, by the covering lemma in the [original theorem](strong-grid-asymptotic-agent10.md).

Take any subsequence with T=b(G), T/N->t<C. The sequence is bounded since a single sufficiently large ball covers the grid, and the argument below also shows t>0. Set s=2T-1. For large N all n_i-(k_i-1)s are positive. Choose

    L_i=min(s,n_i-(k_i-1)s).

Independently choose an offset u_i uniformly in {0,...,L_i-1} and place k_i anchors u_i+j*s in axis i, j=0,...,k_i-1. They are in the path. Since a radius-r ball, r<=T-1, has at most 2r+1<=s consecutive vertices per axis, it hits at most one full anchor vector. Therefore M<=T and t>=lambda. Also in any axis the probability that a given interval of length <=ell hits an anchor is <=min(1,ell/L_i), by injectivity of reduction modulo s on intervals of length <=s. Independence and coverage of all M anchor vectors for every offset imply

    M <= sum_(r=0)^(T-1) product_i min(1,(2r+1)/L_i).          (5)

Suppose S is a growing population of axes of arity k with min_(i in S) a_i >= a-o(1). Uniformly on S,

    L_i/N >= ell_0-o(1),    ell_0=min(2t,k*a-2(k-1)*t).

If ell_0>0, fix eps>0 sufficiently small. Radii with (2r+1)/N <= ell_0-eps contribute o(N) in total to (5): their products over S are at most (1-c_eps)^|S|. All other terms are bounded by 1. Taking limits and then eps down to zero gives lambda<=t-ell_0/2. If ell_0<=0 the same inequality follows already from lambda<=t. In either case,

    lambda <= t-min(t,k*a/2-(k-1)*t) = max(0,k*(t-a/2)).

Because lambda>0, t>=a/2+lambda/k. This proves (1), including subsequences with t>=C. For longest-normalized binary populations, use a=A-eps and let eps decrease to zero.

## 2. Saturation cap

For fixed eps>0, take the growing set of axes with reduction threshold <=C+eps, and partition each of those axes into k_i-1 consecutive intervals as equally as possible. On every other axis use k_i intervals. The total number of product cells is at most M*(1-1/K)^m = o(N), where m is the number of reduced axes. Every cell side length is at most

    N*max(A_N,2C+2eps)+1.

Using one of the largest distinct radii per cell gives a cover with T equal to half this side bound rounded up plus o(N) additional rounds. Since C>=A/2, limsup b(G)/N<=C+eps. Let eps tend to zero to obtain the cap C. No exact saturation is claimed when the earliest reduction occurs in only boundedly many axes.

## 3. Finite parity cover for arbitrary even arities

The following finite pairing lemma is useful independently of the asymptotic statement. Suppose each axis is split into k_i/2 two-core blocks, k_i even. Each block consists of two length-L cores separated by G gap vertices, where L+G=s=2T-1; L and G may vary with the block. The core alphabet has k_i symbols, with a bit 0 or 1 distinguishing the two cores in its block. There are M product anchors. Let m(v) be the sum of bits and order each parity class by nondecreasing m (arbitrary tie order). The classes have size M/2; assign ranks J_v=R_v for even parity and J_v=M-1-R_v for odd, where R_v is the zero-based within-class rank. The ranks are distinct integers 0,...,M-1.

Write D=(M/2^d)*binom(d,floor(d/2)). Level m has size (M/2^d)*binom(d,m). For neighboring anchors v,w differing by one within-block bit flip, their levels differ by one. The difference of the two parity-prefix counts at a common cutoff is at most D, since sum_(j=0)^h (-1)^j binom(d,j)=(-1)^h binom(d-1,h). Moving within the adjacent levels adds at most D. Hence

    J_v+J_w <= M-1+2D,    D=O(M/sqrt(d)).                    (6)

Assume T>=M and every G>=2M+4D+2. The ball of rank J has radius T-1-J; in any block its coordinate interval can contain the entire core and extend G-2J vertices into its adjacent gap. The interval length is at most s-2J; use its integer midpoint as center. All such extensions are nonnegative.

For a point, take its core symbol whenever in a core, and in a gap choose the nearer core, with either tie choice. This produces a base anchor v. The distance j in gap vertices to the chosen core is <=floor((G+1)/2). Its rank threshold is R=(G-j)/2, which is >=(G-1)/4>=M/2. Thus an even base anchor covers every coordinate. If an odd base anchor fails, flip the bit in one failing gap coordinate, so J_v>R and the new anchor w is even. The opposite distance is G+1-j, with threshold R'=(G-1)/2-R. By (6),

    J_w <= M-1+2D-J_v < M-1+2D-R <= R'.

The flipped coordinate is covered; all other nearest-core choices remain covered by even parity. This proves full product coverage, not just line coverage. The radii are distinct. The finite lemma allows arbitrary heterogeneous even arities and block lengths.

To deduce (2), only consider the interior (A+lambda)/2<C. Choose t strictly between these expressions and T=ceil(tN). Take a common real Y>1 so close to 1 that t>A/2+lambda*Y/2. Put G=ceil(2MY), L=s-G. Since C<=A and the interior implies lambda<A, we may choose Y small enough that t>lambda*Y, so L>0 and T>=M. Each block has length 2s-G. Enlarge each side to the virtual length (k_i/2)*(2s-G), which is at least n_i for large N by the strict inequality on t. The condition G>=2M+4D+2 eventually holds. Apply the finite lemma to the virtual grid. Restrict its balls to the original grid by coordinatewise clamping their centers to the original coordinate range: the distance to every original vertex can only decrease. Thus b(G)<=T; let t decrease to the claimed interior value and combine with the cap.

## 4. Mixed odd/even arities via six colors

For an even axis use q_i=k_i/2 binary blocks and no ternary block, p_i=0. For an odd axis use q_i=(k_i-3)/2 binary blocks and p_i=1 ternary block. Binary block symbols have binary colors 0,1 and ternary color 0; triple symbols 0,1,2 have binary color 0 and ternary color 0,1,2 respectively. Product colors (b,c) are additive in Z_2 x Z_3. Let m count the triple-middle symbols. The mixed binary/ternary local repair and six rank curves in [the odd-window construction](odd-critical-mixed-colors-agent10.md) apply to any such block product, regardless of how blocks are distributed among axes. We verify the two genuinely new issues: heterogeneous level counts and common block geometry.

### Uniform rank quantiles for heterogeneous alphabets

Under the uniform anchor law, m is a sum of independent Bernoulli(1/k_i) indicators over the odd axes. Let m_o be their number, which tends to infinity. The maximum atom of this sum is O_K(1/sqrt(m_o)). Indeed its characteristic function has modulus at most exp(-2 c_K m_o sin^2(theta/2)), where c_K=min_(3<=k<=K) (1/k)(1-1/k)>0. Fourier inversion and sin(|theta|/2)>=|theta|/pi on [-pi,pi] give the claimed bound.

At least one even axis makes binary parity exactly uniform and independent of m and c. For a nontrivial cube root omega, the joint generating polynomial of m weighted by omega^c has odd-axis factors ((k_i-2)+omega^2+omega*z)/k_i and even-axis factors 1. The sum of absolute coefficients is at most

    product_(i odd) (|k_i-2+omega^2|+1)/k_i
       <= product_(i odd) (k_i-1)/k_i
       <= (1-1/K)^m_o,

using |k_i-2+omega^2|^2=(k_i-2)^2-(k_i-2)+1. Root-of-unity filtering therefore makes the joint law of m and c within exponentially small total variation of the product of the m-law and uniform ternary color. Each of the six classes has M/6+o(M) anchors. Order each by nondecreasing m, arbitrary ties, and let z_v be its within-class rank divided by class size. For F(m)=Pr(uniform anchor's middle count < m),

    z_v = F(m(v))+o(1)

uniformly, since conditional cumulative counts differ by o(1) and any tie level has mass o(1). Changing at most three coordinates changes m by at most three, hence F by o(1) uniformly.

Use precisely the six smoothed rank curves of [the prior construction](odd-critical-mixed-colors-agent10.md): ideal ranks p(z),p(z),1-l(z) in binary parity 0, and 1-p(z),1-p(z),l(z) in parity 1, with 0<=l<=p<=1/2. The low curves before smoothing are 2p=C0/3+2z/3, 2l=z/3 for z<C0=6/7, and 2p=2l=z thereafter. They have uniform six-stream mixture, binary complement sums 1, ternary sums <=12/7, and p nondecreasing. Smooth near C0 on a fixed tiny interval of length 2eta; those inequalities persist, curves become Lipschitz, and the mixture CDF differs from uniform by at most 2eta. Sorting all M ideal ranks computed at z_v gives distinct integer ranks J_v, with |J_v/M-r_(b,c)(z_v)|<=2eta+o(1) uniformly, including ties. This is the same empirical-CDF argument as in the prior theorem, now justified for mixed arities.

### Virtual block geometry

Only the case W<C needs proof. Fix t in (W,C), T=ceil(tN), s=2T-1. Choose constants Y>1, Z>12/7 sufficiently close to these endpoints so that uniformly in i and for all large N,

    2 k_i t - 2 lambda_N (q_i Y+p_i Z) > n_i/N

with a fixed positive margin. This is possible by the definition of W and bounded K: q_i+p_i*(12/7)=k_i/2+3*1_(k_i odd)/14. Also n_i/N > 2(k_i-1)t with a uniform positive margin since t<C. Combining the inequalities gives t>lambda_N(q_i Y+p_i Z) with a uniform positive margin. Thus t>lambda_N max(Y,Z) with a positive margin, using one even and one odd axis, and T>=M. Put G_b=ceil(2MY), G_t=ceil(2MZ), L_b=s-G_b, L_t=s-G_t. All core lengths are positive eventually. A binary block has length 2s-G_b and a ternary block 3s-G_t. Their axis-specific sums q_i*(2s-G_b)+p_i*(3s-G_t) are at least n_i. We cover this virtual box and then clamp centers as before.

The exact same local gap tests and positive-slack geometry as the prior odd-window theorem apply, since the budgets are the common Y and Z. Briefly, choose sigma>0 so Y>1+2sigma and Z>12/7+3sigma; choose eta sufficiently small relative to sigma. In a binary or ternary block, use ideal endpoint reach 1-(r+sigma)/Y or 1-(r+sigma)/Z respectively. Ternary middle reaches are the complements of the two neighboring endpoint reaches. The pair/triple sum bounds and rank-sorting error leave a fixed positive margin; augment all ideal reaches by a sufficiently small fixed delta>0 and round down to gap vertices. Each interval fits its ball of side s-2J_v. For any point, its base chooses nearest binary core and ternary endpoint iff its rank threshold is >=p(z). The number of triple-middle choices is nondecreasing in z, so z -> F(m(z)) has a fixed point by monotone iteration from zero on its finite range. At that parameter the mixed local repair lemma gives an ideal covering anchor differing by at most one binary and two ternary switches. Its true within-class quantile differs by o(1) uniformly, so Lipschitz continuity and the fixed augmentation absorb quantile and integer errors. Thus the virtual grid is covered by M distinct allowed radii. The local argument is unchanged by any number of binary or triple blocks, including axes with only one of the block types. Letting t decrease to W proves (3).

## 5. Sharpness of the ordered six-rank inventory (restricted)

The triple budget 12/7 in (3) cannot be lowered merely by changing the six-stream distribution while keeping the ordered low-pair architecture. More generally consider arbitrary random six rank values p,p,Q,P,P,l in [0,1], with l<=p<=1/2<=P,Q, and uniform marginal mixture (weight 1/6 on each entry). If both triple sums 2p+Q and 2P+l are <=Z almost surely, then Z>=12/7, even without imposing binary complementary sums. Indeed the expected average triple sum is 3/2, so Z>=3/2; assume Z<2. Every rank above Z/2 must be Q, since P<=Z/2 and p,l<=1/2. Whenever Q>Z/2, p<(Z-Q)/2<Z/4 and l<=p, so three low ranks p,p,l occur below Z/4. The uniform mixture gives

    Z/4 >= 3*(1-Z/2),

whence Z>=12/7. The existing six curves attain equality with binary sums 1. The binary sum budget itself cannot be below 1 by the uniform mean. This proves sharpness only in the stated ordered rank architecture, not for arbitrary grid covers.

## Diagnostics and disposition

The [exact heterogeneous checker](../sims/mixed-arity-critical-agent10.py) passed 377 even-arity vectors, 499,036 anchor ranks, 2,827,116 directed bit flips and 555,352 nontrivial integer gap repairs (checking the extremal failure depth certifies every possible failing depth), plus 15,444 exact level-color discrepancy checks on 99 mixed-arity vectors. It supplements the analytic proof; no extrapolation from finite covers. The general ternary interior remains open. This exact rectangular critical law is a companion to, not a second count of, the previously verified Ambrose conjecture. External novelty and independent review remain pending.
