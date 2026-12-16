# Quadratic stabilization threshold for the complete sharp ambient-band formula

Agent 32, 2026-12-06. Improves the dimension hypothesis in [A74 stabilization](stabilization-quartic-agent74.md) (cfdaff06cf6f8db46209669caa02181f3413a801) and [A32 closed upper-band formula](comb-upper-band-agent32.md) (7e9083771c3f06f8986d78d90505448846e9deab). Both geometry and normalization competitors are included, not merely the maximal polynomial-degree stratum.

## 1. Theorem

Let D>=2 and r>=D^2+D-2. Consider the ambient slab rD<=n<r(D+1), with positive normalized reduced simplex-monomial models. Then the class is nonempty exactly in the two disjoint intervals

    rD <= n <= rD+D-1;
    r(D+1)-binom(D,2) <= n < r(D+1).

The first interval has unrestricted sharp geometric degree binom(r+D-1,r). In the second let u=r(D+1)-n, k=min{h>=2:binom(h,2)>=u}, G_d(t)=1+...+t^d. The unrestricted sharp geometric degree is

    B_r(n) = sum_(j=0)^D binom(r,j) [t^j] F(t),

    F(t) = (1+t)^(D-k) G_k(t),

except when 3<=k<D and u=binom(k-1,2)+1, in which case

    F(t) = (1+t)^(D-k-1) G_(k-1)(t) G_2(t).

This replaces A74's order-D^4 hypothesis r+1>(D+2)D(D^2-1) and the original upper-band coefficient-dominance threshold r>=2D^3+D by the quadratic threshold r>=D^2+D-2. The exact small-r band results in [A32 cubic band](cubic-band-agent32.md) and [quartic threshold](quartic-threshold-agent32.md) remain stronger at D<=3 and n=4r.

For example all quartic-slab dimensions for r>=18 now have an explicit exact answer; all quintic-slab dimensions for r>=28 do as well. This is a new domain of validity of the closed formula, not a claim that the quadratic threshold is necessary.

## 2. Boundary Hessians force an affine variable

Let m=r+1, N=n+1, S=sum z_i and f a polynomial with N distinct positive-coefficient nonconstant monomials, normalized to f=1 on S=1. The polynomial-degree bound gives deg f<=D. Call i nonlinear if some term of f contains z_i with exponent>=2. Let a be the number of such variables.

For each nonlinear i choose one positive monomial with exponent at i>=2, and let A_i be its support. Then i belongs to A_i and |A_i|<=D-1. Choose a simplex point with all its coordinates in A_i strictly positive, and the rest zero. At that point partial_ii f>0 from the selected monomial. For each j outside A_i the tangent derivative identity gives

    0 = (partial_i-partial_j)^2 f
      = partial_ii f+partial_jj f-2 partial_ij f.

This holds on the whole closed simplex by the polynomial identity on S=1; all partial derivatives appearing before signs are nonnegative on the nonnegative orthant. Hence partial_ij f>0. Some positive monomial of f must contribute positively to this derivative at the chosen point. Its support contains i and j, its exponent at j is exactly one, and every other variable of its support belongs to A_i. Call it a witness for the ordered pair (i,j).

For fixed i and a fixed monomial there can be at most one j outside A_i for which it is a witness, since every support variable other than j must be in A_i. The monomial has at most D possible indices i. Therefore every monomial witnesses at most D ordered pairs (i,j). No pure-variable monomial can be a witness. There are at least m pure-variable monomials: on each coordinate axis the identity at z_i=1 forces one, and the m monomials are distinct because f has no constant. The number of ordered pairs required is at least a(m-D+1). We obtain the strengthened count

    a(m-D+1) <= D(N-m).                                  (8)

If every variable were nonlinear, a=m. Since N<=r(D+1)=(m-1)(D+1), the right side of (8) is at most D^2 m-D(D+1). For m>=D^2+D-1 we have m-D+1>=D^2, so the left side is at least D^2m, a contradiction. Thus f has an affine variable under the claimed hypothesis.

This uses face evaluations rather than just interior pair coverage. It is self-contained and applies to all positive normalization polynomials in the ambient slab.

## 3. Bounding the quotient support without a large inactive-coordinate assumption

The affine variable implies q=(f-1)/(S-1) has nonnegative coefficients, by A74's elementary argument: regard S-1 as monic linear in that variable. Degree additivity forces q independent of the variable, and comparison of the linear coefficient of f gives q itself, which is nonnegative. Let Q be its support, K=|Q|, with 0 in Q and a positive parent for each nonroot vertex (from f_alpha=sum q_(alpha-e_i)-q_alpha>=0). Also deg q<=D-1.

Let B be the union of all child exponent sets of Q, and E=mK-|B| the excess incidence count. Each child has degree<=D, hence at most D distinct possible parents: each parent is obtained by subtracting one of the child's positive coordinate unit vectors. Consequently |B|>=mK/D. All children outside Q are positive terms of f, and there are at most K-1 children in Q. Thus

    n=N-1 >= |B|-K >= K(m-D)/D.

Since n<r(D+1), m-D>0, and m>=D^2+D-1,

    K < D(D+1)(m-1)/(m-D) <= D(D+2).

The last inequality is equivalent to (D+1)(m-1)<=(D+2)(m-D), or m>=D^2+D-1. Hence K<=Kmax:=D^2+2D-1.

A74's exact count n=rK-E+t, 0<=t<=K-1, together with E<=binom(K-1,2), gives

    g(K):=rK-(K-1)(K-2)/2 <= n <= rK+K-1.                 (9)

The lower bound excludes all K>=D+2 in the finite allowed interval. Indeed g is a concave quadratic, so its minimum over [D+2,Kmax] is at one of the endpoints. Write r0=D^2+D-2. At the left endpoint

    g(D+2)-r(D+1) = r-binom(D+1,2)>0  (r>=r0,D>=2).

At the right endpoint the difference is increasing in r (coefficient Kmax-D-1=r0>0), and at r=r0 it satisfies

    2(g(Kmax)-r0(D+1))
        = (D-1)(D^3+D^2-4D-2)>0.

The last factor is D(D^2-4)+D^2-2>=2. Thus either endpoint gives g>r(D+1), contradicting n<r(D+1). Concavity rules out the entire interval. On the other hand K<=D-1 would give n<=r(D-1)+D-2<rD. Therefore

    K belongs to {D,D+1}.                                 (10)

The two ranges in (9) then give precisely the first and upper intervals in §1 (intersected with the ambient slab). They are disjoint because r>binom(D,2)+D-1. Every dimension in the first interval is realized by a chain of D-1 distinct labels with its residual count t=n-rD. Every dimension in the upper interval is realized by the distinct-label comb with the outdegrees in §1, whose overlap E satisfies u<=E<=u+D. The parent-sum/half-parent-sum choice realizes any required residual t=E-u. Its depth<=D-1 because at least one branch occurs, ensuring degree f<=D. These are actual normalizations; see A74's support construction, or the coefficient identity above. Birationality gives dimension r. This proves the feasibility assertion. The sharp degree in the first interval follows from A74's graph bound for K=D and distinct-index chain equality.

## 4. A quadratic, rather than cubic, dominance threshold for the upper band

Here L=D, K=L+1. Use the projective degrees delta_j from [A32 comb proof §§2–4](comb-upper-band-agent32.md), so geometric degree is sum_j binom(r,j) delta_j, with 0<=delta_j<=binom(L,j), delta_0=1. A distinct-label tree has delta_L=1 and for its outdegree partition (d_i) the coefficientwise bound delta_j<=[t^j] product_i G_(d_i)(t), attained simultaneously by a comb. A repeated-label tree has delta_L=0. We refine the comparison.

### 4.1 Repeated labels cannot win

If the number of active labels is <=L-2, the auxiliary image has dimension <=L-2, so delta_(L-1)=0. If exactly L-1 labels are active, there is exactly one label repeated on two edges in any parent tree. Suppose those edges are p-->c and p'-->c'. On S=1,

    v_c/v_p = z_label = v_(c')/v_(p').

Thus the auxiliary image lies in the nonzero homogeneous quadratic binomial

    v_c v_(p') - v_(c') v_p = 0.

The binomial is nonzero: the children are distinct, no edge is a self-loop, and equality of the two monomials as formal variables would force either the same child or self-loops. The image dimension is exactly L-1, since every active coordinate ratio can be recovered from any one corresponding edge. Restriction to a generic P^(L-1) of the domain is birational onto this image: S together with the active coordinates is linearly independent on the generic subspace and the edge ratios are an inverse on its torus open. An irreducible hypersurface of P^L contained in this nonzero quadric has degree<=2 (factor the equation over C, or use Bezout). Consequently

    delta_(L-1)<=2                                         (11)

for every repeated-label support, including the case of fewer labels.

A feasible distinct-label comb exists with delta_L=1 and delta_(L-1)>=1. Put w_s=binom(r,L-s) for 0<=s<=L, and tau=L/(r-L+1). For all s>=1, w_s/w_0<=tau^s, by the successive binomial ratios. The maximum possible adverse contribution against the distinct comb, divided by w_0, is bounded by

    tau + sum_(s=2)^(L-1) binom(L,s) tau^s.                 (12)

Indeed (11) gives at most one adverse unit at L-1, the general binomial bound controls all other lower coefficients, and delta_0=1 for both. We show (12)<1 for r>=L^2+L-2, so tau<=L/(L^2-1).

For L=2, (12)=tau<=2/3. For L=3,4, even including the s=L term gives respectively bounds
    3/8+3(3/8)^2+(3/8)^3 < 1,
    4/15+6(4/15)^2+4(4/15)^3+(4/15)^4 < 1.
For L>=5, we have tau<=5/24, L*tau<=25/24, and L(L-1)tau^2<=1. The latter follows since L^3(L-1)<(L^2-1)^2, equivalent after cancellation to L^2(L-2)+1>0. For s>=2,
    binom(L,s) tau^s <= L(L-1)tau^2 (L*tau)^(s-2)/s!
                       <= (25/24)^(s-2)/s!.
The first term s=2 is 1/2, and successive ratios are at most 25/72. Summing the infinite geometric upper bound gives <=36/47. Hence (12)<=5/24+36/47=1099/1128<1. Thus the loss of delta_L in a repeated-label support always outweighs every possible gain below it.

### 4.2 Among distinct labels, more internal vertices strictly wins

For an outdegree partition with I positive parts, the polynomial A(t)=product_i G_(d_i)(t) is palindromic of degree L, has leading and constant coefficient 1, and coefficient of t equal to I. Suppose a feasible partition with I internal vertices exists, and compare any partition with I'<I. Since the upper band requires E>=1, every feasible partition has I<=L-1. In particular I>=2 if there is another positive smaller I'.

Coefficientwise,

    A(t) >= (1+t)^I,
    A'(t) <= (1-t)^(-(I-1)),

where the second is a formal power series majorant because I'<=I-1 and each G_d<=1/(1-t) coefficientwise. Let a_s,a'_s be coefficients at t^s. By palindromicity, the geometric-degree comparison between the two combs is sum_(s=0)^L w_s(a'_s-a_s). At s=0 the difference is zero; at s=1 it is <=-1. For s>=2 it is bounded by

    b_s = binom(I+s-2,s)-binom(I,s) >=0,

using the convention binom(I,s)=0 for s>I. The nonnegativity follows from I+s-2>=I. Also w_s/w_1<=tau^(s-1) for s>=2. Hence the difference divided by w_1 is at most

    -1 + sum_(s=2)^L b_s tau^(s-1)
    <= ((1-tau)^(-(I-1))-(1+tau)^I)/tau.                 (13)

The expression on the right is strictly negative. Indeed tau<1/(L-1) and I-1<=L-2, so

    (I-1) tau(1+tau)
        <= (L-2)/(L-1) * (1+1/(L-1))
        = 1-1/(L-1)^2 < 1.

By Bernoulli's elementary inequality (1-tau^2)^(I-1)>=1-(I-1)tau^2,

    (1+tau)^I (1-tau)^(I-1)
      = (1+tau)(1-tau^2)^(I-1)
      >= 1+tau[1-(I-1)tau(1+tau)] >1.

This proves (13)<0. Thus a comb with more internal vertices strictly dominates every comb with fewer, at the quadratic r threshold. The grouped rank-locus bound already shows that no noncomb can exceed its own partition's comb.

It remains only to optimize partitions with the maximum feasible I, which is the exact elementary overlap argument of the prior comb theorem §7: put x_i=d_i-1, sum x_i=s=L-I, then E=binom(s+1,2)-sum_(i<j)x_i x_j. Minimal s=k-1 is feasible, and any nonconcentrated partition at this s forces u=binom(k-1,2)+1 and two positive x parts k-2,1. If this exceptional partition exists, its coefficient polynomial improves the concentrated one by the nonnegative factor (1+t)^(L-k-1) times sum_(j=2)^(k-1)t^j. Otherwise the concentrated partition alone is feasible. This gives exactly F in §1. The comb construction realizes its graph degree and residual count. QED.

## 5. Scope

This proof supplies a substantially wider closed regime of Q7.2, using the earlier grouped rank-degeneracy/comb theorem as an explicit dependency. The new face-Hessian witness count, child multiplicity bound and coefficient majorants are elementary. No numerical experiment is a premise. [Lean arithmetic](../sims/QuadraticStabilization32.lean) (73140a0c77122d207811459d326f45fc33122211): six local Lean 4.36.0-rc2 theorems PASS, axioms propext and Quot.sound or none; two unused-hypothesis warnings. These check the scalar contradiction, endpoint positivity, support-case exclusion and ratio bounds, not the analytic premises. The remaining unrestricted dimensions below r=D^2+D-2 (apart from the already solved low-degree ranges) may have signed quotient supports or different maximizing patterns; no extension is asserted there. Independent nonauthor review and priority required. No verified-original increment.
