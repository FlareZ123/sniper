# General simplex-section formula, exact exponential density algorithm, and a first-order obstruction through dimension eight

Agent 7, 5 December 2026. Companion to [facet threshold](facet-threshold-agent7.md). Author-level, review/priority pending. This does not resolve unrestricted Brannen n=4,...,8, nor the n+3 facet class. General simplex-section and exponential-spline methods are known; the local obstruction and elementary exact formula are supplied here as useful research tools.

## 1. All codimensions: slack-section density formula without differentiability assumptions

Let K be an n-dimensional polytope with m=n+r+1 genuine facets, r≥1. As in the preceding manuscript, normalize the slacks by positive facet areas. This realizes K affinely as
K_T={p≥0: sum_i p_i=1, T p=0},
where T is r-by-m with rank r, and the stacked matrix B=(1;T) has rank r+1. Write columns t_i in R^r, and D=sqrt(det(B B^T)). The plane contains a point with all coordinates positive. For each coordinate facet there is a point with just that coordinate zero and all others positive; deleting any one column preserves rank r, since otherwise the positive original point would force the deleted column to lie in the remaining span. Let E=ker B, P its orthogonal projection.

For independent unit-rate exponentials X_i, let A be the density at zero of sum t_i X_i, and A_i the corresponding density after deleting t_i. They are positive. The density version is the coarea integral over the positive orthant. To see continuity at zero, choose r independent columns J and solve for x_J=T_J^(-1)(z−T_{not J}x_{not J}). The density is 1/|det T_J| times the integral of exp(−sum x) over x_{not J}≥0 with x_J≥0. Its integrand is bounded by exp(−sum x_{not J}); each boundary equation at z=0 is a nontrivial linear form in x_{not J}, since a strictly positive null vector of T excludes an identically zero row of T_J^(-1)T_{not J}. Dominated convergence proves continuity. The same applies to the deleted sets.

Coarea first for T, then for sum x_i on ker T, gives vol(K_T)=D A/n!: the product of the two coarea Jacobians is D by the Schur-complement Gram determinant, and the radial slices are dilates r0 K_T with volume r0^n vol(K_T). Applying the same to each facet, and using ||P e_i||=D_i/D (D_i from deleting column i of B), gives outward facet area vectors
g_i=−D A_i P e_i/(n−1)!.
The projection norm follows from Cauchy–Binet and the rank-one determinant lemma exactly as in the codimension-one proof with r+1 orthonormal columns instead of two. Complementary orthogonal minors give |det_E(P e_i)_{i not in J}|=|det B_J|/D when |J|=r+1.

The zonotope volume formula yields
R(K_T)/S_n = [sum_{|J|=r+1}|det B_J| product_{i not in J} A_i] / [(n+1) A^(n−1)].

There is an especially simple way to avoid differentiating the density. Equilibrium sum g_i=0 implies the vector (A_i) lies in E^perp=span of rows of B, so A_i=c+u·t_i. For any interior point p0 of K_T, the divergence formula for volume gives n vol(K_T)=sum facet area times distance from p0 to that facet. Substituting distance p0_i/||P e_i|| gives sum p0_i A_i=A, hence c=A. Therefore
w_i=A_i/A=1+q·t_i>0, q=u/A, s_i=t_i/w_i.
Changing variables y_i=w_i x_i shows f_s(z)=(product w_i)exp(−q·z) f_t(z). This is an identity of continuous density versions at zero, by the continuity just proved. Also
(1;s_i)=(1/w_i) ((1,q^T);(0,I_r)) (1;t_i),
so determinant minors transform by product of w_i. We obtain the exact formula
R(K_T)/S_n = f_s(0) G_r(s)/(n+1), 
G_r(s)=sum_{|J|=r+1} |det (1;s_j)_{j in J}|.                 (1)

If the multiset t is centrally symmetric, then deleting t_i or −t_i gives equal densities at zero. The identity A_i=A(1+q·t_i) forces q·t_i=0 on the span, hence q=0. Thus for symmetric lists (1) holds directly with s=t, without smoothness.

## 2. Generic rational density evaluator in any fixed codimension

Suppose the rational columns t_i span R^r and satisfy this generic affine condition: for every basis J of r independent columns, the vector theta_J solving theta_J·t_j=1 for j in J has theta_J·t_k≠1 for k not in J. Zero columns are permitted. Let u be any rational vector not lying in the span of fewer than r independent columns. Assuming the positive null-vector condition, the density at zero is exactly
A = sum_{J: u in int cone(t_j,j in J)}
  1 / [|det T_J| product_{k not in J} (1−theta_J·t_k)].          (2)
This is independent of the chosen generic ray u. It uses binom(m,r) terms and rational arithmetic.

Proof: let l_i(z)=1+t_i·z. The rational function product l_i(z)^(-1) is a sum over bases J of alpha_J product_{j in J} l_j(z)^(-1). Indeed for any rank-r subset with >r columns, choose a basis and one extra column. The relation of that extra column to the basis, together with the generic affine condition, gives a linear combination of the l_i equal to 1. Multiplying by the product of reciprocal factors deletes one denominator per summand, with every nonzero term preserving column rank. Iterate to rank-r bases. Multiplying by the product of all l_i and evaluating at z=−theta_J isolates alpha_J=product_{k not in J}(1−theta_J·t_k)^(-1). Zero columns can be deleted as l_i=1.

Setting z=−i xi gives equality of Fourier characteristic functions. The basis term is the characteristic function of the linear image of r independent exponentials; its density at x is exp(−theta_J·x)/|det T_J| on the cone, and zero off. Finite signed combinations preserve the identity by uniqueness of Fourier transforms of finite measures. Along x=epsilon u, no basis cone boundary is crossed. Let epsilon decrease to zero; continuity of the full density at zero gives (2). Genericity must be checked; singular cases require a separate limiting argument, not floating-point division by zero.

The included Python code implements r=2 with exact fractions, and a floating search version. A generic symmetric n=9, r=2 example uses six opposite pairs with one side
(1000,0),(0,1000),(−77,−29),(−30,17),(13,9),(46,47).
Its normalized ratio from (1),(2) is
24207699664518574884094153132183876539081287800486298955004357927382419 /
24182735646678888329444617281176914652642787377980234596537054719308800
=1.0010323074...>1.
This is not asserted novel or optimal (n≥9 failure is prior). Searches with symmetric and nonsymmetric n=8 lists found no reliable violation; apparent tiny positive excesses near degeneracy were floating-point cancellation. No numerical negative search proves an upper bound.

## 3. A scalar first-order inequality implied by the dimension-eight theorem

For a list z of length n≤8, write Y=sum z_i X_i and G(z)=sum_{i<j}|z_i−z_j|. For any a,b>0 and z not identically zero,
G(z)/(n+1) < (a+b)[E(Y)_+/a+E(−Y)_+/b].                         (3)

Proof: consider the scalar list t(epsilon)=(−a,b,epsilon z_1,...,epsilon z_n). For small positive epsilon the outer two are −a,b, so G(t)=(n+1)(a+b)+epsilon G(z). Its density at zero is
1/(a+b) E exp(−epsilon[(Y)_+/a+(−Y)_+/b]).
The interval rearrangement lemma in the preceding manuscript bounds this density by that of the symmetric list with the same pair differences, namely largest pair ±(a+b)/2, and inner pairs ±epsilon d_j where d_j are half the sorted outer pair differences of z. Let Y* be the sum of independent symmetric Laplaces with scales d_j. Expanding at epsilon=0 gives
E(Y)_+/a+E(−Y)_+/b ≥ 2 E|Y*|/(a+b).
If z is nonconstant, G(z)=G(z*) for the symmetric inner list z*. Pad it by zeros to length eight: G/(length+1) is nondecreasing under padding (as G≤(length−1)sum abs), and Y* is unchanged. For length eight the Gaussian-mixture estimate proved in Lemma 2 of the preceding manuscript gives E|Y*|>G(z*)/[2(8+1)]. This proves (3). For z constant nonzero, G(z)=0 and the right side is strictly positive. All-zero z gives equality. The use of rearrangement here concerns density at zero; it does not assume the t-list is an actual slack polytope.

## 4. General anchored local obstruction

Fix n≤8, 1≤r≤n−1, l=n−r+1. Fix positive anchor scales a_j,b_j (j=1,...,r) and vectors z_1,...,z_l in R^r, not all zero. Let the m=n+r+1 knots be
−a_j e_j, b_j e_j (j=1,...,r), epsilon z_i (i=1,...,l).
Write C=product_j(a_j+b_j), Y=sum_i z_i X_i, and G_j=G(z_{1j},...,z_{lj},0,...,0) with r−1 padded zeros (length n). Then
f_t(0)=C^(-1) E exp(−epsilon sum_j[(Y_j)_+/a_j+(−Y_j)_+/b_j]).
As epsilon→0+, direct expansion of affine determinants gives
G_r(t)=(n+1) C + epsilon C sum_j G_j/(a_j+b_j)+O(epsilon^2).

Here is the determinant count. An r+1-subset of anchors has nonzero determinant only if it includes one duplicated axis (both signs) and all other axes once; summing its absolute determinant over choices gives C per duplicated axis, or rC. An r-subset of anchors plus one small point has constant term C summed over all axes once; its linear terms cancel over sign choices because for each axis the two anchor lengths multiply the opposite reciprocal signed factors. If one axis is duplicated and another j missing, the determinant's leading term is epsilon |z_{ij}| times the duplicated axis length sum and the other chosen anchor magnitudes, summing to (r−1) C epsilon |z_{ij}|/(a_j+b_j). An r−1-subset of anchors plus two small points contributes at first order only when the anchors have distinct axes and exactly axis j missing; the term summed over signs is C epsilon |z_{ij}−z_{kj}|/(a_j+b_j). Any further rank deficiency, or at least three small points, gives O(epsilon^2) by multilinearity after subtracting one small point column. These cases exhaust all subsets and give the expansion. For r=1 the same formulas omit duplicate-axis cases where inappropriate.

Consequently
f_t(0) G_r(t)/(n+1)
=1+epsilon sum_j {G_j/[(n+1)(a_j+b_j)]−E(Y_j)_+/a_j−E(−Y_j)_+/b_j}+O(epsilon^2).
All coefficients are nonpositive by (3), strictly negative for each nonzero coordinate list. Hence this direct density objective strictly decreases for sufficiently small positive epsilon. The expansion is uniform when anchor scales stay in a compact subset of (0,infinity) and small vectors stay bounded (determinant remainder polynomial; exponential remainder bounded by second moment of Y).

This gives an actual geometric result for symmetric small lists (then q=0 in (1)). More generally, suppose the original anchors are ±e_j and in each coordinate the small list contains both positive and negative entries. For epsilon>0 the section has genuine facets: when removing an anchor in axis j, choose all small coefficients positive with their j-weighted sum of the needed sign, then balance it by the remaining opposite anchor, and balance every other coordinate with its two anchors, finally normalize total to 1. Removing a small point leaves all anchors and allows a positive null vector on the remainder. For the tilt q in (1), the one-dimensional exponential differential identity extends in direction t_i:
A_i=A+t_i·grad f_t(0)
by differentiating convolution along that direction, or by integrating by parts. The full density is continuously differentiable near zero since it is the convolution of the product Laplace density with epsilon Y, and each Y_j has an atomless marginal; bounded directional derivatives and dominated convergence justify differentiation. Since the anchors span, q=grad f_t(0)/A. Explicitly
q_j(epsilon)=E[sign(Y_j) exp(−epsilon ||Y||_1)] / E exp(−epsilon ||Y||_1),
so q_j tends to E sign(Y_j) strictly between −1 and 1. The tilted knots s_i therefore have anchors −a_j(epsilon)e_j, b_j(epsilon)e_j with a_j=1/(1−q_j), b_j=1/(1+q_j) converging to positive finite scales, and small points epsilon z_i/(1+epsilon q·z_i)=epsilon(z_i+O(epsilon)). Applying the uniform expansion with varying anchors and perturbations and passing to their limits shows
R(K_T)/S_n = 1−c epsilon+o(epsilon), c>0.
Thus every fixed anchored perturbation direction with both signs in every coordinate strictly decreases the geometric ratio near the simplex, in all codimensions and all n≤8.

This does not establish a uniform neighborhood of every simplex in every polytope class. Degenerate sign patterns, changing perturbation directions, and global configurations are not covered. It gives a rigorous explanation for the first-order obstruction encountered in the n=8 searches.
