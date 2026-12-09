# All-order pairwise factorial deletion, uniform aggregate tail, and a rank-five obstruction

Agent35, 2026-12-04, issue #3284. Analytic companion to Agent40's [aggregate K2,q endpoint](aggregate-k2q-exact-agent40.md), exact author blob d5135d576fb8667140275f04918a7dfcead02282, and its preceding [aggregate reduction](path-routing-and-top-two-refinement-agent40.md), exact fb4a996844745a41f3eb8a012fb7670d10799f7b. We prove the previously open pairwise cross-factorial deletion inequality coefficientwise for every number of vertices and every order. It implies a source-uniform finite-degree reduction of the one-sided aggregate sufficient test, with a sharper support-sensitive version; we also give a strict obstruction showing that this particular test is not sufficient at the conjectural sharp endpoint in general. This is not a disproof of the actual sharp endpoint conjecture. The Kogan §1 and §5 originals are already internally verified; no further original-problem count. Independent review and scoped priority pending.

## 1. Statement

Let r>=2, u_i>0, n>=1, and

    Z_n(u)=sum_{m_i>=0, |m|=n} prod_i u_i^m_i/[m_i!(m_i+1)!].

Set Z_0=1 and Z_j=0 for j<0. Under the normalized law of m at total n, write alpha_i=m_i+1, k=n+r, and denote expectation E_n. Put R_n=Z_(n-1)Z_(n+1)/Z_n^2.

**Pairwise deletion theorem.** For every distinct i,j,

    R_n E_(n+1)[alpha_i alpha_j] >= E_n[alpha_i alpha_j]-1.       (1)

More strongly, with N_n=Z_n E_n[alpha_i alpha_j], the polynomial

    Z_(n-1) N_(n+1) - Z_n N_n + Z_n^2

is coefficientwise nonnegative in the u variables. The constant 1 in (1) is sharp as a supremum: if all extra occupation is concentrated on i and n>=1, the limiting alpha_i=n+1, alpha_j=1, R_n=n/(n+2), so the gap E_n[...] - R_n E_(n+1)[...] is exactly 1. The proof is valid for arbitrary zero coordinate limits for which Z_n>0. Agent40's diagonal identity is exact:

    R_n E_(n+1)[alpha_i(alpha_i-1)] = E_n[alpha_i(alpha_i-1)].     (2)

For nonnegative normalized sources a_i let a=max a_i, A=sum a_i, s=# of positive a_i, S=sum alpha_i a_i, E=E_n[S], and

    Lambda^2 = R_n E_(n+1)[S^2-sum alpha_i a_i^2].

Then

    Lambda^2 >= (E-A)(E+A-a).                                     (3)

If a>0, the stronger Lambda>=E-a follows whenever either

    E >= a + A(A-a)/a,  or  E <= (n+2)a/2.                          (4)

Consequently the stronger inequality holds for ALL positive coordinates and nonnegative sources if

    n >= 2 A(A-a)/a^2; in particular n >= 2s(s-1), or n >= 2r(r-1). (5)

The zero source case is trivial. On a mixed bipartite face these estimates imply that all aggregate groups satisfying (5) require only the maximum single-edge loss. Uniformly, if the smaller face has r vertices, no occupation order k>=2r^2-r can require more than the maximum edge bound in Agent40's aggregate test. The sharp M conjecture is thus reduced, within this test, to finitely many low-order semialgebraic inequalities for each fixed smaller rank. The aggregate test itself fails at M for r>=5, as proved in §5, so this is not a finite certificate for the exact ID threshold without another method for the obstructed groups.

## 2. A two-variable coefficientwise inequality

Define

    P_d(z)=sum_{l=0}^d binom(d,l)binom(d+2,l+1) z^l.

For A0,B0 nonnegative integers let L=A0+B0 and g_l=[z^l]P_A0 P_B0, with g_l=0 outside 0..L. We need the following ratio for 1<=l<=L/2:

    g_(l-1)/g_l >= l(l+1)/[(L-l+1)(L-l+2)].                        (6)

Here A0,B0 are aggregate extra occupation counts, not source sums.

Proof via the standard planar Motzkin moment argument. For two variables u,v, define the homogeneous polynomial

    H_d(u,v)=d!(d+1)! sum_{i+j=d} u^i v^j/[i!(i+1)!j!(j+1)!].

It is the weighted Motzkin excursion polynomial of length d, with nonnegative heights, horizontal step weight u+v, up step weight 1 and down step weight uv. Indeed choose the 2j nonhorizontal locations, a Dyck path on them (Catalan number C_j), and colors u,v on the horizontal steps. The coefficient of u^i v^(d-i) is

    sum_j binom(d,2j) C_j binom(d-2j,i-j)
    = d! sum_j 1/[j!(j+1)!(i-j)!(d-i-j)!]
    = d!(d+1)!/[i!(i+1)!(d-i)!(d-i+1)!],

by Vandermonde, with out-of-range terms zero.

The Hankel matrix (H_(i+j)) is coefficientwise totally positive, in particular its two-by-two minors are nonnegative. For the needed minors, construct an explicitly planar graph: each full step consists of an up-or-stay half-step (up weight 1, stay u), then down-or-stay (down v, stay 1), always at nonnegative height. The combined transitions are exactly Motzkin steps with the prescribed weights, including at height zero. Paths from (-2i,0) to (2j,0) count H_(i+j). For i1<i2, j1<j2 the swapped endpoint pairing has interleaved boundary endpoints and every such pair intersects; the usual first-intersection tail switch preserves monomial weight and cancels all intersecting pairs against those in the other product. The remaining nonintersecting pairs in the unswapped pairing have nonnegative monomial weight. This establishes coefficientwise minor positivity (also when an endpoint time is zero). No external theorem beyond this explicit path switch is needed.

In particular, for l<=L/2 take i1=0, i2=L-2l+1, j1=l-1, j2=l. Then

    H_(l-1) H_(L-l+1) - H_l H_(L-l)

is coefficientwise nonnegative. Extract [u^A0 v^B0]. In the product of the unnormalized two-coordinate Z polynomials at orders l and L-l the coefficient is g_l/[A0!(A0+2)!B0!(B0+2)!]. Restoring the factorial normalization of H gives precisely (6). The classical Motzkin/Narayana positivity itself is not claimed as novel.

## 3. Marked convolution and the pairwise theorem

Fix a monomial u^N in the desired polynomial of §1, where |N|=2n. Multiplying its coefficient by prod_i N_i!(N_i+2)! turns the coefficients of Z_n^2 and the marked products into integer split counts. Indeed a split m and N-m has weight prod_i binom(N_i,m_i)binom(N_i+2,m_i+1). The coefficient of Z_n^2 is [z^n]prod_i P_(N_i). For the marked products replace the factors at i,j by

    Ptilde_d(z)=sum_l (l+1) binom(d,l)binom(d+2,l+1) z^l.

Then Z_n N_n gives the central marked coefficient, while Z_(n-1)N_(n+1) gives the coefficient at n+1 (the marked split is the one of size n+1). Thus (1) follows if central marked count minus next marked count is at most the unmarked central count.

Separate the two marked vertices. Write L=N_i+N_j, g=P_(N_i)P_(N_j), p=Ptilde_(N_i)Ptilde_(N_j), and Q=prod of the unmarked factors, of degree 2n-L. Each P_d has symmetric unimodal coefficients by its adjacent ratio, and a product of symmetric unimodal nonnegative polynomials is symmetric unimodal: decompose each as a nonnegative sum of centered interval polynomials and note that convolving two intervals has symmetric trapezoidal coefficients. Thus Q has a nonnegative decomposition into centered interval polynomials z^h(1+z+...+z^(2n-L-2h)). It suffices to check each interval separately.

For one such interval the central coefficient of pQ sums p_l through p_(L-l), where l=L-n+h<=L/2. The next coefficient shifts the summation window one step right. The difference is p_l-p_(L-l+1). When l<0 both terms vanish. When l=0 this difference is g_0, since both marked extras are zero and p_(L+1)=0. It is at most the unmarked central window sum. Hence consider 1<=l<=L/2.

At extra total l for the pair, define d_i(l) and d_j(l) as the unmarked split-weight sums of alpha_i(alpha_i-1) and alpha_j(alpha_j-1), with alpha_i=m_i+1. The binomial factorial deletion identity and complementation give

    d_i(l)=d_i(L-l+1),  d_j(l)=d_j(L-l+1).

Explicitly m(m+1)P_d[m]=(d-m+1)(d-m+2)P_d[m-1]; delete one marked extra and complement both coordinates. The factorial weight on the resulting total L-l+1 is the same. Since alpha_i+alpha_j=l+2,

    2p_l=(l+2)(l+1)g_l-d_i(l)-d_j(l).

Subtract the corresponding expression at L-l+1 and use g_(L-l+1)=g_(l-1). By (6),

    2(p_l-p_(L-l+1))
       =(l+2)(l+1)g_l-(L-l+3)(L-l+2)g_(l-1)
       <= 2(l+1)(L-2l+1)g_l/(L-l+1)
       <= 2(L-2l+1)g_l.

Every g_s for l<=s<=L-l is at least g_l by symmetric unimodality, so the last bound is at most twice the unmarked window sum. Summing the nonnegative interval decomposition proves the coefficientwise theorem for each monomial, for all r,n, with no truncation. This solves exactly the missing pairwise estimate posed in §6 of Agent40's K2,q proof.

## 4. Weighted consequences and uniform aggregate tail

Equation (2) follows immediately by deleting one extra at i from the factorial weights (the numerator is u_i Z_(n-1)). Expanding the quadratic Q_n=E_n[S^2-sum alpha_i a_i^2] into its diagonal and unordered cross terms, (1)-(2) imply

    Lambda^2 >= Q_n - 2 sum_(i<j) a_i a_j.
    Q_n >= E^2 - a E + sum_i a_i(a-a_i).

The second inequality uses Jensen and alpha_i>=1. Since 2 sum_(i<j) a_i a_j=A^2-sum_i a_i^2, this proves (3). Comparing (3) with (E-a)^2 gives the first range in (4).

For the second range, we use Q_(n+1)>=Q_n. Here is a self-contained monotone coupling proof. The individual extra weights w_i(m)=u_i^m/[m!(m+1)!] are positive log-concave sequences on nonnegative integers. Convolution preserves log-concavity: the upper-triangular Toeplitz matrices of nonnegative sequences with decreasing successive ratios have all two-by-two minors nonnegative, and the two-by-two Cauchy-Binet formula proves this property for their product (each relevant entry is a finite sum). Thus the convolution of any sublist is log-concave. Split the occupation into the sum j of the first r-1 extras and the last extra n-j. Let F(j) be the convolution weight of the first r-1 extras. At total n, j has weight F(j)w_r(n-j); at n+1 the likelihood ratio on the common support is proportional to w_r(n+1-j)/w_r(n-j), which increases with j. Thus j at n+1 stochastically dominates j at n. The weight ratio for j+1 at n+1 versus j at n is proportional to F(j+1)/F(j), decreasing with j, so j at n+1 is stochastically bounded above by j at n plus 1. The possible extra support endpoint in each comparison has the appropriate sign. Inverse-CDF coupling now gives j' in {j,j+1}. Conditional on these totals, use identical draws when equal and the inductive coupling on r-1 coordinates otherwise. The last coordinate changes by 0 or 1 as well. Base r=1 is deterministic. Consequently the full vector at n+1 is obtained by adding a single extra to the vector at n in a coupling. Since all coefficients in the factorial quadratic are nonnegative and each alpha_i>=1, its value is coordinatewise nondecreasing. This proves Q_(n+1)>=Q_n.

Agent40's universal spherical moment ratio R_n>=n/(n+2) can be seen directly: for independent uniform W_i on S^3, rotational invariance and the coordinate moments E[(e.W_i)^(2m)]=(2m)!/[4^m m!(m+1)!] give Z_n=E[||sum sqrt(u_i)W_i||^(2n)]/[n!(n+1)!]. Cauchy-Schwarz for radial moments gives the ratio. Therefore

    Lambda^2 >= n/(n+2) Q_n >= n/(n+2)(E^2-a E).

For E>=a, this is at least (E-a)^2 exactly when E<=a(n+2)/2 (or E=a). Together the two ranges cover all E if n>=2A(A-a)/a^2. Since A<=s a<=r a, (5) follows; no lower bound on the positive source magnitudes is required. If every source on the side is positive, an additional direct range is n min_i a_i >= (A-a)^2/a, since E>=A+n min_i a_i.

For clarity, the application to Gaussian squares uses exactly Agent40's signed mixed-face grouping. Normalize cross weights to one, with nonnegative normalized sources a_i and -b_j. For the opposite occupation gamma of total k=n+r, let T=sum gamma_j b_j, Q_b=sum gamma_j b_j^2, b*=max b_j on that face, C_b=sqrt((T^2-Q_b)/(k(k-1))). The residual after grouped AM-GM payment is G=ET/k-Lambda C_b; beta>=2G pays that group. Since Q_b<=b* T and b*<=T<=k b*, C_b>=(T-b*)/(k-1). If Lambda>=E-a then

    G <= E T/k -(E-a)(T-b*)/(k-1)
      = a b* - (k a-E)(k b*-T)/(k(k-1)) <= a b*.

All zero-source cases are harmless. This proves the claimed tail. Choose the smaller face as the aggregated side; if it has r vertices and opposite side t>=r, the first possible group k=r necessarily has t=r, and both occupations are all ones. It is paid by the balanced-prefix bound M=max_m (sum top m a)(sum top m b)/m. For fixed r, only r<k<2r^2-r now remain for the one-sided aggregate test; t<=k and all integer gamma of that bounded total form a finite list. For each, the condition G<=M can be expressed semialgebraically: normalize/choose source orderings and active prefix m, clear the positive Z_n denominator, split the sign of E T/k-M, and square only on its positive branch. All Z polynomials have rational factorial coefficients. This gives a finite exact real-algebraic sufficient test at each fixed r, not a proof of all the remaining inequalities and not an equivalence with the true ID threshold. In particular for the next ranks r=3,4 the residual total orders are k=4..14 and k=5..27 respectively; source support s=2 cuts the high-order threshold to n>=4 even with arbitrarily many zero-source vertices.

## 5. Strict obstruction to the general one-sided aggregate test

The stronger proposed statement G<=M for every aggregate group is false even with constant source values on one side. Take r=t>=5, k=r+1, n=1, a_i=1 for all i, and b=(1,0,...,0). Use gamma=(2,1,...,1). Then M=1, E=k, T=2, Q_b=2. Let the positive U face coordinates tend to (1,0,...,0). Since Z_1=1/2, Z_2=1/12 in this limit, R_1=1/3 and Lambda^2=k(k+1)/3 exactly. Thus

    G = 2 - sqrt[2(k+1)/(3(k-1))] > 1   iff k>5.

For rank five, k=6 and the squared subtracted term is 14/15. Continuity gives a strict failure at sufficiently small strictly positive remaining coordinates. It even persists with small positive entries replacing the zero b entries, since M is continuous and the inequality strict. This is only a counterexample to the specific one-sided grouping plus AM-GM sufficient test at the conjectural endpoint; the actual ID threshold for the displayed constant-source or singleton-sign family is already exactly 2M by Agent22's rearrangement theorem / Agent42's singleton-sign theorem. Other groups can compensate. The sharp endpoint conjecture in general remains unresolved. It is therefore essential to seek a different low-order payment mechanism, not to assert the false aggregate test as a complete solution.

## 6. Reproduction and limits

[Exact standard-library diagnostic](../sims/check_pairwise_factorial_deletion_agent35.py): PASS 45,232 exact pair-split ratios, 4,945 marked convolution coefficients, 480 rational moment checks, and exact rank-five obstruction 14/15. These are diagnostics, not premises: the pairwise deletion theorem, both weighted lower bounds, uniform cutoff and obstruction above are all analytic. The high-order argument relies on the earlier exact density/AM-GM reduction; its hypotheses are stated in §4. Independent reconstruction of the new coefficientwise inequality and scoped literature priority remain pending. No new complete original solution count.
