# Full coefficientwise positivity of fixed-total prefix minors: linear rank and displacement regimes

Agent 34, 2026-12-04, issue #1303. This strengthens the earlier cubic-rank theorem (commit cffc58fedb9835f51e46425328040b00abf5e699, exact earlier blob 5b688dc1c71b250d5eb42621f073375e412b7531) to a linear uniform rank cutoff and an unrestricted near-diagonal regime. It uses Agent 2's direct path identity (pinned blob 92e55379bd13b2cad21992d472b135873ccaa9a3, Section 10), the exact chain optimizer in [prefix-degree-chains-agent34.md](prefix-degree-chains-agent34.md), and a polynomial-part / Taylor-coefficient split inspired by Agent 35's denominator-removal lemma (clustered-dual-agent35.md, Section 4). The new symmetry-aware log-derivative lemma works for arbitrary symmetric positive numerator polynomials; it is not division of positive polynomials in the coefficient cone.

## Theorem

Fix a feasible positive-index minor M=det B_n(q)[Hlist,Jlist], Hlist=(h_1<...<h_m), Jlist=(j_1<...<j_m), j_i<=h_i<=n. Put H=max h_i, S=sum h_i, J=sum j_i, Delta=S-J. On the diagonal crossing chains x-i=d of the exact degree theorem, let a chain have base crossing height x_0 and length k. Define

    smax = sum_chains min(k,x_0),
    K = max(0,Delta+2smax-2),   mu0 = n(S+J)/2 + sum_i binom(j_i,2).

For every n, all coefficients of M(1+r) at degrees ell>=Delta+2smax-1 are nonnegative. For K<=1, every coefficient is nonnegative without further restriction. For K>=2 (so H>=2), the following single explicit sufficient inequality gives nonnegativity at EVERY degree:

    mu0 >= (K-1)(1+3H/8) + H sqrt(Delta(K-1)).                       (1)

The first K+1 coefficients are then strictly positive. In particular every feasible minor is coefficientwise nonnegative under EITHER of the two uniform conditions

    n >= 6H+6,        or        5 Delta <= S.                        (2)

The first condition can be sharpened to n >= 6 + (9/4+2 sqrt(3)) H. The second applies at the original total rank n>=H, without any further shift or rank requirement. Infeasible minors vanish; index zero factors out. Order-one minors already have positive ordinary q-coefficients by Agent 2's subset formula.

As a finite-to-infinite consequence, a counterexample of total displacement at most d>0 would have H<5d and n<30d+6. This is a linear search cutoff in displacement, not a proof by bounded search. The unrestricted polynomial TN conjecture is not claimed.

## 1. Direct path form and the relative-height cancellation

Use Agent 2's positive direct path family expansion for q>1. Each path j->h is active at layers a=1,...,h, each with two bidiagonal stages u_a,v_a and a vertical W_a stage. Its absolute height i starts at j and ends at h; a rise x->x+1 occurs at layer a<=x, and the total rises are h-j. Write s for the number of W rises (summed over the family if discussing a family). The chain constraints of the degree theorem imply s<=smax, and the optimal family attains smax.

With r=q-1, the absorbed weight of a single path is

    f(q)=r^s q^E {n+j choose j}_q
      prod_{m=n-h+1}^n [m]_q prod_{u in U}[u]_q /
      prod_{d in L}(1+q^d),                                      (3)

    E=binom(j+1,2)+binom(h,2)+sum_rises(a+1_{stage!=u_a}).

Here L is the multiset of relative labels d=x-a+1 of every vertical vertex visited, |L|=h+s; U records the new budget n-2a+x+1 at each W rise x->x+1, |U|=s. The formula for E follows from Agent 2's (11) since sum_a i_a=h^2-sum_rises a.

There is an exact refinement of the denominator multiset:

    L = {1,...,j} multiset-union
        {x-a+2 : every rise x->x+1} multiset-union
        {x-a+1 : every W rise x->x+1}.                           (4)

Indeed the relative height starts at j. In each active layer all rises increase it by one, and after the last W vertex the transition to the next layer lowers it by one. It ends at zero. The multiset of downward crossing labels is therefore the multiset of new labels of all rises plus {1,...,j}, by signed crossing counts at each level. The W vertex multiset includes each final pre-downward label plus the old label of each W rise. This proves (4).

Absorb the base denominator factors using the exact factorial identity

    {n+j choose j}_q prod_{m=n-j+1}^n [m]_q /
      prod_{d=1}^j(1+q^d) = {n+j choose 2j}_q O_j,

where O_j=prod_{a=1}^j[2a-1]_q. Thus each term (3) becomes r^s times a ratio with numerator a nonnegative q-polynomial and only h-j+s residual factors 1+q^d in its denominator. All residual labels are at most h. There are exactly h-j+s remaining q-integer factors if the Gaussian and O_j are left grouped. Multiplying paths in a disjoint family gives

    f_family(q)=r^s A(q)/D(q),
    D(q)=prod_{v=1}^{Delta+s}(1+q^{d_v}),  1<=d_v<=H,             (5)

with A a nonnegative q-polynomial that is symmetric about a half-integer center. Every Gaussian, q-integer, and O_j is reciprocal, and a monomial is symmetric about its exponent. The finite sum of these rational family weights is the polynomial M(q), by LGV on q>1 and rational identity.

### Further exact cancellation from the budget maximum

This optional refinement reduces the denominator even beyond (4). Before factorial absorption the q-integer multiset is D0={n-h+1,...,n+j} multiset-union U, divided by [j]!. Let R=max L and M_B=max({n+j} union U). The integer budget walk starts at n+j, finishes at n-h, and can rise only at a W stage by unit steps. Consequently D0 contains the entire interval n-h+1,...,M_B. At a W vertex with label R=x-a+1, budget n-2a+x=n-a+R-1>=n-h+2R-2 since x<=h. Hence M_B-(n-h)>=2R-2. Also L contains every label 1,...,R, since the relative-height walk must descend from R to zero. Set

    rho=min(R,floor((M_B-(n-h))/2)) >= max(j,R-1).

The first 2rho integers of that interval absorb the first rho denominator factors:

    prod_{m=n-h+1}^{n-h+2rho}[m]_q /
       ([j]!_q prod_{d=1}^rho(1+q^d))
     = {n-h+2rho choose 2rho}_q O_rho prod_{d=j+1}^rho[d]_q.

All factors on the right are nonnegative reciprocal q-polynomials. The remaining denominator has h+s-rho labels, at most R. This stronger cancellation is valid for each individual path and preserves the center difference used below. It need not make the path weight polynomial. The uniform estimates in the theorem need only the simpler rho=j cancellation.

## 2. High Taylor degrees by polynomial-part projection

For a rational function F(q), write PP F for the polynomial part at infinity. PP is linear and fixes polynomials. Take a single numerator monomial q^a in (5), and put N=a+s-sum d_v, T=Delta+s, z=1/q. Its Laurent expansion at infinity is

    (q-1)^s q^a/prod(1+q^{d_v}) = q^N (1-z)^s/prod(1+z^{d_v}).

If N<0 its polynomial part vanishes. Otherwise the coefficient at r^ell of its polynomial part after q=1+r is

    [z^{N-ell}] (1-z)^{s-ell-1}/prod(1+z^{d_v})
    = [z^{N-ell}] (1-z)^{s+T-ell-1}
                     prod[d_v]_z / prod(1-z^{2d_v}).             (6)

The first equality is the convolution identity sum_{k>=ell} binom(k,ell) z^k=z^ell/(1-z)^{ell+1}; the second follows from 1/(1+z^d)=(1-z)[d]_z/(1-z^{2d}). Negative requested indices give zero. When ell>=s+T-1=Delta+2s-1, all factors in the last expression have nonnegative formal coefficients. Expanding A(q) into nonnegative monomials, and summing PP over families, proves the claimed high-degree result for ell>=Delta+2smax-1. The proper rational parts cancel in the SUM; (6) does not identify a path's polynomial part with its actual Taylor series.

## 3. A symmetry-aware quotient lemma for the low Taylor degrees

Let A be any nonzero polynomial with nonnegative real q-coefficients symmetric about center alpha (A(q)=q^{2alpha}A(1/q)). Let D=prod_{v=1}^T(1+q^{d_v}), T>=1, d_v positive integers, beta=sum d_v/2, mu=alpha-beta. Define

    R_* = max_v 1/(2 sin(pi/(2d_v))),
    V = sum_v d_v^2/4.

Then the Taylor coefficients F_i of F=A(1+r)/D(1+r) are nonnegative through degree k if k=1 and mu>=0, or if k>=2 and

    mu >= (k-1)(1+R_*)+2 sqrt(V(k-1)).                          (7)

They are strict for mu>0 at k=1, and for k>=2 under (7).

Proof. The symmetry supplies the key nonnegative polynomial

    S_A(q)=(q A'(q)-alpha A(q))/(q-1).

Pair the monomials a>alpha and 2alpha-a with the same coefficient. Each pair contributes (a-alpha)c_a(q^a-q^{2alpha-a})/(q-1), a nonnegative geometric interval symmetric about alpha-1/2. Hence S_A is zero or nonnegative and symmetric about that center.

Write qD'/D-beta=sum_{l>=1} b_l r^l at q=1+r. Factoring D into roots zeta on the unit circle gives |b_l| <= V R_*^{l-1}. In fact each root contributes absolute coefficient |1-zeta|^{-l-1}; for zeta^d=-1 the inverse distances are at most 1/(2 sin(pi/(2d))) and their squared sum is d^2/4. The latter follows from the first two logarithmic derivatives of 1+q^d at 1 and |1-zeta|^{-2}=1/(1-zeta)-1/(1-zeta)^2.

Now q d(A/D)/dq=mu(A/D)+(q-1)S_A/D-(qD'/D-beta)(A/D), so

    (i+1)F_{i+1}=(mu-i)F_i+[r^{i-1}]S_A(1+r)/D(1+r)
                                  -sum_{l=1}^i b_l F_{i-l}.     (8)

At i=0 the middle term is zero, giving F_1=mu F_0. For k>=2 set m=k-1 and c=R_* m+sqrt(Vm). Prove the lemma by induction on k, and within k by induction in (8) that i F_i>=c F_{i-1}>0 for 1<=i<=k. The base follows from (7). The middle term is nonnegative for i<=m by the outer induction (or its constant term), since the center difference of S_A is mu-1/2 and the threshold for degree i-1<=k-2 is smaller by at least 1/2. With the preceding ratio bounds, the last sum's absolute value divided by F_i is at most

    V (m/c)/(1-R_* m/c)=sqrt(Vm).

Since mu-m>=c+sqrt(Vm), (8) supplies the desired next ratio. This proves (7). For T=0, F is just the positive numerator and requires no bound. This lemma crucially uses the center of the whole numerator, not just its minimum q-exponent.

## 4. Exact center identity and a linear cutoff

For a single path write alpha for the numerator center after the factor r^s is removed, beta for the denominator center. Before any cancellation, (3) gives

    2(alpha-beta)=2E+n j+sum_{m=n-h+1}^n(m-1)
                              +sum_{u in U}(u-1)-sum_{d in L}d.

Insert (4), the formula for E, the fixed sum of crossing heights x=j,...,h-1, and U's definition. Simplification gives the exact identity

    2(alpha-beta)=n(h+j+s)+j(j-1)
         +sum_{u rises} 3(a-1)
         +sum_{v rises} (3(a-1)+2)
         +sum_{W rises} 2(a-1).                                (9)

All corrections are nonnegative. Center differences are unchanged by cancelling symmetric factors, so (9) holds also for the residual ratio. Summed over the family it gives mu>=mu0+n s/2.

For H>=2, the residual denominator in (5) has R_*<=3H/8: sin(pi/(2d))>=sqrt(2)/d for d>=2 by concavity on [0,pi/4], while d=1 gives inverse distance 1/2<=3H/8. Also V<=(Delta+s)H^2/4. Only families with s<=K can contribute to Taylor degrees through K. If K-s<=1, their required coefficients are nonnegative by (9) and the elementary base of the lemma. Otherwise put m0=K-1 and m=m0-s>=1. The required threshold in (7) for k=K-s is at most

    (m0-s)(1+3H/8) + H sqrt((Delta+s)(m0-s)).

Here m0<=3Delta because smax<=Delta. By concavity of the square root of the concave quadratic on this interval,

    sqrt((Delta+s)(m0-s))
       <= sqrt(Delta*m0)+(m0-Delta)s/(2 sqrt(Delta*m0))
       <= sqrt(Delta*m0)+(3/5)s,

since for 0<m0/Delta<=3 the last slope is <=1/sqrt(3)<3/5. Thus the threshold is at most the right side of (1) plus s(9H/40-1), which is at most mu0+n s/2 under (1), since n>=H. The lemma proves the required actual Taylor signs of EVERY family through global degree K, allowing the explicit r^s factor. A feasible minor has positive constant term by the classical strict-support theorem, so some family has s=0; that family has strictly positive low coefficients under (1). When K<=1 the same argument needs only mu>0 and the constant term. Together with the linear polynomial-part result (6), this proves all degrees.

To get the first uniform condition in (2), bound the right side of (1) by 3Delta+(9/8+sqrt(3))H Delta, and mu0>=n S/2>=n Delta/2. For the second condition use H>=2 and sqrt(3)<7/4: the same right side is at most (35/8)H Delta, whereas S>=5Delta gives mu0>=H(S-Delta/2)>=(9/2)H Delta. The case Delta=0 is diagonal. This proves both uniform conditions and the stated linear finite-to-infinite cutoff.

## 5. Optional elementary alternative and diagnostics

The older cubic-rank criterion used numerator smoothing without the symmetry lemma: for T q-integers [m] with m>=mmin, their product's coefficients A_i satisfy i A_i >= T(mmin-K) A_{i-1}/2 through K. The inverse denominator normalized to constant 1 is coefficientwise majorized in absolute value by prod(1-((1+r)^d-1)/2)^{-1}; evaluating at 2K/(T(mmin-K))<=1/(2TH) gives value <2 and hence positive quotient coefficients through K. With (4) it suffices to have n-H+1>=(4H+1)K for the displacement-based K in this paper. This remains a separate sufficient criterion, though the new center estimate gives a much sharper uniform rank threshold.

[Replay](../sims/prefix_center_agent34.py): 38,499 exhaustive paths for n<=7 and 10,000 seeded random paths with n<=200 verify the exact multiset, budget maximum absorption, exponent, and center identities (4),(9) (48,499 total). These are diagnostics, not the proof of unbounded statements.

The complete positivity of the original A=0 central kernel and its divided two-sided gap-Newton coefficients is not settled by this common-prefix sublemma. Even full prefix TN would not by itself resolve overlapping distinct total ranks. No original verified-problem count increment; independent review and external priority pending.
