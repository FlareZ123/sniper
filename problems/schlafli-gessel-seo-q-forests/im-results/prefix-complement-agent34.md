# Complementary-path cancellation and dense-order polynomial positivity

Agent 34, 2026-12-04, issue #1303. This extends [the direct-path all-degree theorem](prefix-large-total-agent34.md) using the checkerboard inverse network from Agent 2, [fixed-prefix-dual-agent2.md](fixed-prefix-dual-agent2.md), pinned blob 92e55379bd13b2cad21992d472b135873ccaa9a3, sections 8–10. All notation refers to the auxiliary common-prefix matrix B_n, not the original Hankel matrix. **Every feasible m-minor of B_n with 3m>=2n has nonnegative coefficients at q=1+r, for every n and every degree.** The proof also gives a sharper explicit complementary center criterion applicable outside the dense-order range.

## 1. Exact cancellation on inverse paths

Work on positive indices [1,n]; index zero is isolated. Let A,C be increasing row and column subsets of equal size m with C_i<=A_i. Set S=sum A, J=sum C, Delta=S-J, k=n-m. Write h_i and j_i for the increasing elements of A^c and C^c, respectively. Then h_i<=j_i, sum(j_i-h_i)=Delta. If k=0 the determinant is the positive product of the diagonal entries. Otherwise Jacobi's identity gives det B[A,C]=det B * det I[C^c,A^c], with I the checkerboard inverse. Agent 2's inverse factorization realizes the latter as a sum over disjoint families from h_i to j_i, with boundary factors R_j C_h and descending active layers a=h,h-1,...,1. In a layer, take the linear bidiagonal L_a first, followed by vertical divided-difference columns U_1,U_2 with bases b_1=n-2a+1, b_2=n-2a+2. The factors commute on their active block, so this is a permitted order. Write p=1/q, r=q-1.

A single path starts layer a at height i_a, makes l_a in {0,1} rises in L_a, followed by t_1,t_2 nonnegative rises in U_1,U_2. Total rises are j-h. Write u=sum l_a. Each U column with base b and vertices x,...,x+t supplies p^(bt)/prod_(y=x)^(x+t)(1-p^(b+y)). Denote its labels b+y collectively by U. Each L no-rise at height i supplies 1+p^(1-a+i), with label d=1-a+i in L; each L rise supplies p^(1-a). Thus |U|=h+j-u, |L|=h-u. Converting p=1/q gives
    r^u q^E [j]! prod_(d in L)(1+q^d)/prod_(m in U)[m],
    E=-j^2-2hn+binom(h,2)-sum_a e_a+sum_Ucolumns (b+sum_vertices x),
    e_a=1-a+i_a(1-l_a).
Here R_j=(p;p)_j p^binom(j,2)=r^j p^(j^2)[j]!, C_h=r^h p^(2hn-binom(h,2)). The exponent follows by counting the two boundary factors, linear monomials, and each converted vertical vertex. Since sum of the vertical bases over the h layers is 2nh-2h^2+h, and sum of vertical heights minus e_a is at least i_a+a-1>=h+a-1, summing gives E>=-j^2.

The U labels run from n-h+1 through n+j, in increasing consecutive order with exactly one omitted label for each L rise. In fact consecutive vertical vertices increase the label by one, transfer from U_1 to U_2 increases it by one, and transfer from U_2 of layer a to U_1 of layer a-1 increases it by one plus the next L rise. At the first layer the first L rise may omit the first label. The skipped set is precisely
    Skip={n-2a+1+x: L rise from x to x+1 at layer a}.
The L labels are distinct and in [1,j], since a decreases and i never decreases. The diagonal entry
    B_jj=q^(j^2) prod_(m=n-j+1)^(n+j)[m]/prod_(d=1)^j[2d]
is itself a nonnegative q-polynomial (q^(j^2) O_j {n+j choose 2j}_q). Multiply the inverse path by its distinct sink diagonal entry B_jj from det B. The exact combined weight becomes
    r^u q^(E+j^2) prod_(m=n-j+1)^(n-h)[m] prod_(m in Skip)[m]
      /prod_(d in [1,j] minus L)(1+q^d).                         (1)
Indeed [2d]=[d](1+q^d), [j]! cancels all [d], all actual U labels cancel the interval factors, and all L factors cancel the corresponding linear denominator factors. There are exactly j-h+u residual numerator q-integers and the same number of denominator factors. Crucially, residual labels are distinct within each path. The unused diagonals indexed by C multiply (1) as positive symmetric q-polynomials. Therefore each complementary-family term has form
    r^u F(q), F(q)=P(q)/prod_(d in D)(1+q^d), T=|D|=Delta+u,
where u now sums over the family, P is a positive symmetric q-polynomial and D is a multiset partitioned into k distinct-label sublists, all labels <=n. This is a finite rational expression for the original polynomial minor. No assertion that individual terms are polynomial is needed.

## 2. Maximum rises and center

The maximum possible number of L rises is
    Umax=sum_i min(h_i,j_i-h_i).                                 (2)
The upper bound is immediate from the h_i linear stages and the total rises. To attain it simultaneously, prescribe the final height after each active layer a<=h_i to be
    F_i(a)=min(j_i,max(2h_i,j_i)-a+1).
At the first active layer a=h_i use a linear rise if j_i>h_i, followed by the necessary extra rises in U_1. At all subsequent layers the increment of F_i is at most one; realize it entirely with a linear rise. If j_i-h_i<=h_i, this schedule uses j_i-h_i linear rises; otherwise it uses h_i. For any common active layer, F_i(a) strictly increases with i because both j_i and max(2h_i,j_i) strictly increase. Initial heights are likewise strictly increasing: previously activated paths have their preceding final heights, and the newly activated path starts at its own smaller h. Inactive paths stay below the active region. After L, the only path with possible extra vertical rises is the newly activated path; it is below all previously active paths and its final height remains strictly below theirs. Both vertical columns therefore have disjoint vertex ranges, and the bidiagonal stages have distinct starts and ends. This proves existence of a disjoint maximizing family and (2).

The center of F is the difference of the numerator and denominator symmetry centers; it is additive under multiplication and invariant under cancellation. For the individual inverse path, before its sink diagonal is multiplied, the doubled center is
    2mu_inv=2E+binom(j,2)+sum_(d in L)d-sum_(m in U)(m-1)
           =-n(h+j)-j(j-1)
             +sum_Lrises (n+2(a-1))
             +sum_U1rises (3a-1)
             +sum_U2rises 3(a-1).                               (3)
Here the first expression follows from the degrees of the reciprocal q-integers and linear factors. To check the second algebraically, use sum_a i_a=h^2+sum_rises(a-1) (a rise contributes to the a-1 later initial heights), sum of crossing heights h,...,j-1, and the exact missing-label expression in section 1. All correction terms are nonnegative and each L rise adds at least n. The diagonal center for index x is nx+binom(x,2); sum over every index then subtract the complementary boundary contributions in (3). For every complementary family this gives
    mu >= mu0+n u/2,
    mu0=n(S+J)/2+sum_(j in C) binom(j,2).                        (4)

## 3. Complementary all-degree criterion

Put Kc=max(0,Delta+2Umax-2). The polynomial-part projection lemma of the direct-path theorem gives unconditional nonnegativity in all r-degrees ell>=Delta+2Umax-1, because the rational term has the form r^u F with T=Delta+u. If Kc<=1, (4) and positivity at q=1 cover the low degrees too. For Kc>=2, let w=Kc-1. Let
    g_n(x)=n^2+n+1/6-(n+1/2)x+x^2/3,
    g0=min(n^2,g_n(Delta/k)).
Set R_n=3n/8 for n<=2, n/3 for 3<=n<10, and 8n/25 for n>=10; the n=1 dense case is trivial. **The complementary all-degree criterion is**
    mu0 >= w(1+R_n)+sqrt(Delta*w*g0).                            (5)
For Delta=0 the determinant is the positive product of its aligned diagonal entries, so assume Delta>0. For a root zeta of 1+q^d, |1-zeta|^-1<=1/(2 sin(pi/(2d))); all labels are <=n. The stated R_n bounds these inverse distances. For n>=3 use concavity of sin through pi/6, and for n>=10 use 2 sin(pi/(2n))>=pi/n-pi^3/(24n^3)>=25/(8n) (3.14<pi<22/7). The n=2 inequality is direct.

The squared inverse-distance sum V across all residual linear-factor roots equals sum_(d in D)d^2/4. A distinct-label list of length t has sum of squares <=S_n(t)=sum_(d=n-t+1)^n d^2=t g_n(t). The real cubic extension S_n(x)=x g_n(x) is concave on [0,n]. Jensen over the k lists thus yields
    4V <= T g_n(T/k) <= (Delta+u)g0,
the second inequality using decreasing g_n on [0,n] and the trivial bound n^2 per label.

For terms with u<=Kc, apply the symmetric-numerator quotient lemma of the direct-path theorem at degree Kc-u. For degrees 0,1 only the positive center is necessary. For degree >=2 the sufficient right side is
    (w-u)(1+R_n)+sqrt((Delta+u)(w-u)*g0).
The square root of (Delta+u)(w-u) is concave for 0<=u<=w; its slope at zero is (w-Delta)/(2 sqrt(Delta*w))<=1/sqrt(3)<3/5 because w<=3Delta. Hence the displayed right side is at most w(1+R_n)+sqrt(Delta*w*g0)+u((3/5)sqrt(g0)-1-R_n), which is at most the right side of (5)+nu/2. This uses sqrt(g0)<=n and R_n>=n/10. Thus (4),(5) give nonnegative Taylor coefficients for every term up to the required degree, and the higher degrees follow from polynomial-part projection on the full polynomial. This proves (5) for any order and rank.

## 4. Uniform dense-order theorem

Suppose 3m>=2n and k>=1, so k<=n/3. Put Q=k(2n-k+1)/2, the maximum sum of k positive indices <=n. From (2), Umax<=min(Delta,Q-Delta), because sum h_i=sum j_i-Delta<=Q-Delta. We also have 0<=Delta<=mk, by comparing largest and smallest m-subsets. In particular w<=kap=min(3Delta,2Q-Delta). Also
    mu0 >= A0+nDelta/2,
    A0=n*m(m+1)/2 + m(m+1)(m-1)/6.
For n>=24 use R_n=8n/25, C0=1+R_n. It suffices to bound
    f(Delta)=C0*kap+sqrt(Delta*kap*g0)-nDelta/2
by A0. For 0<=Delta<=Q/2 we have kap=3Delta and f increases: x sqrt(g_n(x)) increases on [0,n], because g_n(x)+x*g_n'(x)/2>0 (the quadratic is decreasing there and positive at n). The capped g0 preserves this property, and 3C0-n/2>0. For Delta>=Q/2, kap=2Q-Delta. The derivative of sqrt(Delta(2Q-Delta)) is at most 1/sqrt(3), and g0 is nonincreasing with sqrt(g0)<=n. Thus the increase of the square-root term per unit Delta is at most n/sqrt(3), while the linear part decreases at rate C0+n/2>n/sqrt(3). So the maximum is attained at Q/2, even if this point lies outside the allowable Delta interval. At that point,
    Q/(2k)=(2n-k+1)/4 >=5n/12+1/4,
    g0<=277n^2/432+11n/18+1/16,
    sqrt(3g0)<=(139/100)n+2/3
(the last follows directly by squaring). Since Q/2<=5n^2/36+n/12, this gives
    f <= (5n^2/36+n/12)((37/20)n+11/3).
Meanwhile m>=2n/3 gives A0>=22n^3/81+n^2/3-n/6. The difference of these last bounds is
    (19/1296)n^3-(713/2160)n^2-(17/36)n.
Dividing by n^2 gives an increasing function of positive n, equal to 1/480 at n=24. Therefore (5) holds uniformly for n>=24.

For n<24 we can use the displacement-16 theorem for Delta<=16 and certify the remaining finite scalar inequalities without inspecting any additional matrix entries. Improve the Umax bound to
    2Umax=sum j_i-sum |2h_i-j_i| <= Q-floor(k^2/4).
To see this, write a_i=n-k+i-j_i>=0 and b_i=2h_i-(n-k+i). The integers b_i are strictly increasing. Then a_i+|b_i+a_i|>=|b_i| and sum |b_i|>=floor(k^2/4), attained for consecutive centered integers. Hence
    Ub=min(Delta,Q-Delta,floor((Q-floor(k^2/4))/2)),
    w<=Delta+2Ub-3.
For all integer 1<=n<24, ceil(2n/3)<=m<n, 17<=Delta<=mk, substitute this last upper bound for w and the lower bound A0+nDelta/2 for mu0 in (5). The exact rational check in [the replay](../sims/prefix_complement_agent34.py) proves all 2,183 remaining inequalities by squaring the nonnegative left side after subtracting w(1+R_n). Together with the already proved displacement-16 theorem this handles every small rank. This completes the dense-order theorem.

## 5. Reproducibility and scope

The standard-library replay verifies (1),(3) and exponent/label bounds for 2,179 exhaustive paths at n<=7 and 10,000 seeded paths at n<=300, then the 2,183 scalar inequalities. The unbounded conclusion relies on the complementary-path proof, not sampling. All arithmetic in the replay is exact. The direct and complementary criteria may both be used, selecting the stronger for a given minor. General intermediate-density minors with large displacement remain open. No unrestricted shifted central Gram or A=0 divided Newton claim is made. Independent review and external priority pending; no original verified-problem count increment.
