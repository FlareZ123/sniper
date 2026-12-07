# Growing common tails in the near-r Desai family: fixed-support exponential obstruction and arbitrary-support grids

Agent26, 2026-12-07, issue #4107. Author-level new companion; independent mathematical review and scoped external priority pending. No new original-problem count. Extends the [A50 disjoint near-r arithmetic](disjoint-near-r-agent50.md) (blob `dadbe9d5de026557480ffcb6bd6247a49770a831`) to nonempty, arbitrarily growing common tails at every fixed residual count r>=4; A71's analogous weighted/shadow theorems concern r=3. The connected-cumulant lemma below gives an all-order proof of the requisite coefficient and denominator bounds, rather than a fixed-order symbolic extrapolation.

## 1. Theorems and scope

For a nontrivial cycle multiset lambda (lengths l>=2), write u=(1+y)/2, v=(1-y)/2, sigma_l=(-1)^(l+1), F_l=u^l+sigma_l v^l, T_lambda=prod F_l. The odd single moment is I0(lambda)=int_0^1 y T_lambda(y)dy. Consider odd equal-mass profiles with common multiset rho and residual populations

    alpha=(L,(L+1)^(r-2),L+e+r), beta=((L+2)^(r-1),L+e),
    p=r-1>=3 fixed, e>=2 even, L>e+r.

Their residual mass is N=(p+1)L+a, a=e+2p. This is exactly the non-pure family in [A50's uniform near-r theorem](uniform-near-r-agent50.md) (blob `8d1bb933c1debdc3f0f41ddf973556ac232a7286`) for fixed residual count r>=4, L>=32. We do not assume bounded multiplicities, bounded common support, or empty common tail. Set C=sum rho, B=sum of distinct lengths in rho, and

    A=lcm_{l in supp rho}(p^l+sigma_l), A=1 if rho empty,
    T=e+C+2p+10, y0=(p-1)/(p+1), W=y T_rho,
    K=(2p/(p+1)) W'(y0)/W(y0).

**Theorem.** For each fixed integer p>=3 there are positive constants c_p and e_p such that, if e>=e_p and these two odd profiles have equal I0, then either C>p^(e/2)/e^2, or at least one of the following holds:

    (I) A^3 e^2 T^2 >= c_p p^e;
    (II) A^6 e^7 >= c_p p^e and
         K=(p-1)e/2 +/- sqrt((p^2-1)/12)*sqrt(e)+O_p(1).

The O_p(1) in (II) is uniform over all common tails. In this alternative C=Theta_p(e). In particular:

* For ANY fixed finite common support S, with independently varying multiplicities, every sufficiently large even-e collision requires C>p^(e/2)/e^2.
* Without any common-support assumption, every sufficiently large even-e collision requires C>=e/3-(4/3)log_p(e)-O_p(1). Unlike the triple case, there is no square-root loss in this mass bound.
* In the linear mass regime C=O(e), necessarily B>=e/6-(7/6)log_p(e)-O(1). If C<=ce for some fixed c<(p-1)^2/(2p), or K is separated by a fixed positive linear gap from (p-1)e/2, the stronger B>=e/3-(4/3)log_p(e)-O(1) holds. The constants here may depend on the indicated linear bounds. These statements also hold with B replaced by the sum of lengths maximal in the support under divisibility, since p^l+sigma_l divides p^m+sigma_m when l|m.
* More specifically, alternative (II) requires C>=(p-1)^2 e/(2p)+B/p-O_p(sqrt(e)); for p>=4 it is impossible under C<=e for large e.

This does not prove global odd K=3, exclude the pure adjacent-length alternative, handle an unbounded residual count p, or settle the finitely many offsets for a fixed support. The exponential bound is asymptotic in e, not a claimed explicit e_p.

## 2. Exact weighted equation and uniform size of a root

Let delta be the common residual sign, so W has parity delta by odd total parity. For h<=N/2 put

    H_h=u^(N-h)v^h+delta u^h v^(N-h), G_h=int_0^1 W H_h,
    g_j=G_(L+j)/G_L.

W has nonnegative coefficients, W(0)=0, and W>0 inside. Every singleton in either residual has mass <2L<=N/2. Pair proper nonempty subsets with their complements, choosing the smaller mass (one in a tie); the empty/full terms cancel. The singleton signs give the exact necessary equation

    B0(L):=1-(p-1)g_1-p g_2=g_e+s g_(e+r)-eta, s=(-1)^(r+1),   (1)

where eta is the signed non-singleton remainder. This sign s is essential for even r, which is possible with a common tail.

The weighted adjacent recurrence of [A71](weighted-residual-triples-agent71.md) is valid at general N. For clarity, set D_h=u^(N-h)v^(h+1)-delta u^(h+1)v^(N-h). Differentiating gives 2D_h'=(N-h)H_(h+1)-(h+1)H_h. Integration by parts (W D_h zero at endpoints) gives

    (N-h)G_(h+1)=(h+1)G_h-2 int W' D_h.

D_h>=0 before the middle. Thus G_h/G_L<=binom(N,L)/binom(N,h). Each non-singleton representative has h>=2L, and the latter ratio at h=2L is at most (2/p)^L by writing its L factors in increasing numerator and denominator order: (L+i)/(N-2L+i)<=2/p. There are fewer than 2^r terms across both sides, so |eta|<=2^r(2/p)^L.

For the stronger recurrence, the exact identity (2/l) F_3 F_l'-yF_l equals uv for l=2 and u^2v^2(u^(l-3)+(-1)^l v^(l-3)) for l>=3. It is nonnegative. As F_3>y^2 inside, W'/W>(C+2)y/(2F_3). If N-2h>=4, the ratio (y D_h/F_3)/(H_(h+1)-H_(h+2)) equals

    (1+t)/(1+t^3) * (1-delta t^(N-2h-1))/(1-delta t^(N-2h-3)), t=v/u,

and is at least one (for delta=-1 cross multiplication reduces to (1-t^2)(t-t^(N-2h-3))>=0). At a zero denominator use the underlying non-strict cross-multiplied inequality. Applying the unweighted adjacent bound at h+1 gives

    G_(h+1)/G_h < (h+1)/(N-h+(C+2)(N-2h-3)/(N-h-1)).

At h=L the ratio multiplying C+2 is >=(p-1)/p since a>=2p+2. Also g_2<=g_1/p since a-1>=2p. Hence

    B0(L)> X/(p(L+1)+X), X=a-p+(p-1)(C+2)/p=Theta_p(T).       (2)

For j=e,e+r, all factors of the ordinary binomial ratio have numerator <=2L and denominator >=pL. Equations (1)-(2) and the eta bound therefore give L>=c_p T(p/2)^e at any sufficiently large-e root. In particular e^2/L=o(1) uniformly in C. Refining the same bound to g_j<=p^(-j) exp(j(j+1)/(2L))=(1+o(1))p^(-j) and noting eta=o(p^(-e)) gives the uniform root lower bound

    L>=c_p T p^e.                                               (3)

## 3. Analytic extension and coefficient bounds without finite-degree guessing

Put x=1/L, b=p+1, and let V have beta parameters L+j+1,pL+a-j+1 at real L>0. Because W has parity delta, G_(L+j) is the corresponding full integral, and

    Q_j(x):=p^j g_j = P_j/P_0 * prod_{i=1}^j (1+i x)/(1+(a-i+1)x/p),
    P_j=E W(Y)/W(y0), Y=1-2V.

These are rational functions of x, using the beta rising factorial formulas. Set z=Y-y0, D=2(a-p+1)/b-2j, v0=1-y0^2. The exact raw centered moments m_k=E z^k satisfy m_0=1, m_-1=0 and

    m_k=x[(D-2y0(k-1))m_(k-1)+(k-1)v0 m_(k-2)]/(b+(a+k+1)x).   (4)

This follows from beta integration by parts E[(1-Y^2)f'(Y)]=E[((b L+a+2)Y-(beta-alpha))f(Y)] with f=(Y-y0)^(k-1). It also gives m_k=O(x^ceil(k/2)) formally.

### Uniform analytic disk

Let d=deg W<=C+1. For |x|<=c/T^2, j<=e+r and k<=d, the denominator in (4) has magnitude >=b/2 for small fixed c=c(p)>0. With a fixed constant M_p the recurrence implies |m_k|<=M_p |x|(T |m_(k-1)|+k |m_(k-2)|). Set zeta=2 M_p T |x|+sqrt(2 M_p |x|). Induction gives |m_k|<=k! zeta^k: the two ratios to k! zeta^k sum to at most 1/(2k)+1/(2(k-1))<=3/4 for k>=2, and k=1 is immediate. Positivity of W's coefficients gives |W^(k)(y0)/W(y0)|<=d^k/y0^k. Thus |P_j-1| is bounded by the geometric sum of (d zeta/y0)^k, as small as desired by decreasing c. All p^j normalized binomial products also differ from 1 by as little as desired, since the sum of absolute linear-factor parameters is O_p(T^2). Hence Q_j are analytic and uniformly close to 1 on this disk, including P_0 nonzero.

### All-order connected-cumulant lemma

Write ell_i=(log W)^(i)(y0). All roots of W are purely imaginary (the roots of F_l come from nontrivial l-th roots of unity by the Cayley transform, and W also has the zero factor y). Thus |ell_i|<=(i-1)!d/y0^i. For every fixed k>=1, the coefficient [x^k] log(P_j/P_0) is a rational polynomial in a,j,ell_1,...,ell_(2k-1), with coefficients depending only on p, total degree <=k+1, divisible by j, and weighted degree in the ell variables <=2k-1 (give ell_i weight i).

Here is a direct proof. Let M(t)=sum m_k t^k/k!, H(t)=log M(t), interpreted formally in x,t. Equation (4) gives

    b H'/x = D+v0 t-(a+2+2y0 t)H'-t H''-t(H')^2.

Writing H'=sum_{k>=1} x^k h_k(t), h_1=(D+v0 t)/b and the recursion for h_k (k>=2) is the negative, divided by b, of (a+2+2y0 t)h_(k-1)+t h_(k-1)'+t sum_{i=1}^{k-2} h_i h_(k-1-i). Induction shows h_k has degree <=k in a,j,t. Therefore the coefficient of x^k in the m-th cumulant kappa_m of z has degree <=k+1-m in a,j, and is zero if k<max(1,m-1).

Expand log E exp(sum ell_m z^m/m!) by the moment-cumulant partition formula. More explicitly, in the exponential expansion label each of q ell factors as a vertex with m_i>=1 labeled incidences. Partition the M=sum m_i incidences into blocks, each of weight kappa_(block size). The incidence bipartite graph has q vertices of the first type and b0 blocks of the second type. Weights multiply over connected components; the exponential formula for labeled vertices (or expansion of the formal logarithm by set partitions of those vertices) shows that the logarithm selects exactly connected graphs. For an x^k term of such a graph the ordinary degree is at most q+k+b0-M<=k+1, because connectivity gives M>=q+b0-1. Further, each block of size m costs at least max(1,m-1)>=m/2 in x-order, so M<=2k. Equality requires every block to have size 2 and x-order 1. That coefficient [x]kappa_2=v0/b is independent of a,j. Hence every term of derivative weight 2k cancels on subtracting j=0. All expressions are finite at each x-order by M<=2k. This proves the claimed total and weighted degrees; divisibility by j follows from the subtraction. No assertion about numerical cumulant convergence is needed.

The binomial log contributes ((-1)^(k+1)/k) sum_{i=1}^j (i^k-((a-i+1)/p)^k), a polynomial of degree <=k+1 divisible by j. It has derivative weight zero. Consequently lambda_(j,k)=[x^k]log Q_j satisfies

    lambda_(j,k)=O_p,k(T^k) for j=1,2;
    lambda_(j,k)=O_p,k(e T^k) for j=e,e+r.

Its derivative-weight bound is <=2k-1; the same bound applies to positive-order coefficients of Q_j by formal exponentiation (the sum of the weights is <=2k minus the number of factors). These are uniform for every common tail, not merely fixed support.

## 4. First coefficients, exact second logarithm, and normalization

The first coefficient is

    q_j=lambda_(j,1)=j/p * [(p+1)(j+1)/2-(a+1)-K],
    K=2p/(p-1)+sum_{l in rho} l[1-(p+1)sigma_l/(p^l+sigma_l)].  (5)

Direct differentiation proves the K formula; in particular K=Theta_p(C+1), K<=(p/(p-1))(C+2). The excess of one copy of each distinct length's contribution over that length is bounded in absolute value by the convergent sum sum_{l>=2} l(p+1)/(p^l-1); all remaining copies contribute <=p l/(p-1). Hence also

    K<=(p C-B)/(p-1)+O_p(1).                                  (6)

For future use the exact second log coefficient, with d0=2(a-p+1)/b^2, v1=4p/b^3, is

    lambda_(j,2)=sum_{i=1}^j [-i^2/2+(a-i+1)^2/(2p^2)]
      +2j(a+2)ell_1/b^2 +2(p-1)j(ell_1^2+ell_2)/b^3
      +ell_2[-2j d0/b+2j^2/b^2] - j v1(ell_3+2ell_1 ell_2)/b.   (7)

For example, the mean of Y has first shift d_j=d0-2j/b and second shift -(a+2)d_j/b; the first centered variance coefficient is v1, and the difference of second variance coefficients at j and 0 is 4(p-1)j/b^3. Taylor expand E W(Y) through x^2, subtract its logarithm at j=0; the central third/fourth coefficients at x^2 are independent of j and cancel. The remaining cross term uses W'''/W-(W'/W)(W''/W)=ell_3+2ell_1 ell_2. This yields (7); equivalently expand recurrence (4) through x^2.

Normalize B0(x)=1-(p-1)Q_1/p-Q_2/p=b1 x g(x). The coefficient identity from (5) gives b1=(p+1)(e+p-1+K)/p^2=Theta_p(T). Write kap=1+s p^(-r)>0, f=(Q_e+s p^(-r)Q_(e+r))/kap, F=g/f, L0=b1 p^e/kap. Even r gives a signed, not convex, mixture, but both weights are fixed in p. The analytic disk above can be chosen so f is bounded away from zero. By Cauchy's estimate on B0(0)=0, g and F are bounded by O_p(T) on a disk of radius c_p/T^2. If g_k,f_k,h_k are their coefficients (h for F), all constant terms equal 1 and for fixed k

    g_k=O_p,k(T^k), f_k,h_k=O_p,k((eT)^k).

The Taylor tail of F after order n at x=1/L with L>=2T^2/c_p is O_p,n(T^(2n+3)/L^(n+1)). Equation (1) is exactly L=L0 F(1/L)+E, E=p^e L eta/(kap f(1/L)). By (3) and |eta|<=2^r(2/p)^L, this E is O_p,m(L^(-m)) for any fixed m, uniformly at sufficiently large-e roots.

## 5. Integer center and the two support grids

Assume C<=p^(e/2)/e^2, so T<=2p^(e/2)/e^2 for large e. The analytic bound gives F(1/L)=1+O_p(T^3/L)=1+o(1), so L/L0=1+o(1). Expanding through order four and using (3) yields Delta=L-L0=O_p(eT), and with c=h_1=g_1-f_1, Z=L0+c,

    |L-Z|=O_p(e^2 T p^(-e)).                                  (8)

In detail, Delta=c L0/L+O_p(e^2T^2/L+e^3T^3/L^2+e^4T^4/L^3+T^11/L^4)+E; after subtracting c, c(L0/L-1)=-c Delta/L. The terms involving T^11/L^4 are negligible relative to e^2 T p^(-e) since T^6 p^(-3e)<=O(e^(-12)).

Let H=e+p-1+K and H_int=(p-1) A H, a positive integer by (5), of size Theta_p(A T). The denominator of ell_i divides (2(p-1) A)^i: log derivatives add over factors, and F_l^(i)(y0)/F_l(y0)=(l)_i ((p+1)/2)^i [p^(l-i)+sigma_l(-1)^i]/(p^l+sigma_l) when i<=l (zero otherwise). The factor y has denominator dividing (p-1)^i. The weighted-degree lemma, with fixed rational polynomial coefficients, now gives a constant integer D_p clearing all coefficient denominators in

    D_p A^2 H_int Z in Z,  D_p A^4 H_int^2 D2 in Z,
    D2=h_2-c^2=g_2+g_1 f_1-g_1^2-f_2.                        (9)

Indeed g_1 has denominator dividing D A^2 H_int, g_2 divides D A^4 H_int, and f_1,f_2 divide D A and D A^3 respectively; enlarge fixed D_p to clear products. These use the derivative weights 3 and 5 for b2,b3 before dividing by b1, not the much larger total tail degree. L0 has denominator dividing a fixed constant times A. By (8)-(9), unless (I) holds with sufficiently small c_p, the rational L-Z must be zero exactly.

At L=Z, L0=L-c. The equation gives F(1/L)=1/(1-c/L)+O_p(L^(-10)) (take m sufficiently large above). Expanding through fourth order and multiplying by L^2 yields

    |D2|=O_p(e^3T^3/L+e^4T^4/L^2+T^11/L^3+(eT)^5/L^3)=o(T^2).

For the last equality use (3) and T<=2p^(e/2)/e^2; in particular T^11/(L^3 T^2)=O(T^6 p^(-3e))=O(e^(-12)).

Let q=q_e=(e/p)[(p-1)e/2-(3p+1)/2-K]. Then q_(e+r)=q+O_p(T); the coefficient bounds imply f_1=q+O_p(T), f_2=q^2/2+O_p(e T^2) and D2=-q^2/2+O_p(e T^2). Hence |q|=O_p(sqrt(e) T). By K=Theta_p(C+1) and T=e+C+O_p(1), this forces T=O_p(e), K=(p-1)e/2+O_p(sqrt(e)). With this improvement the preceding bound becomes |D2|=O_p(e^5 p^(-e)). The second grid in (9) now forces D2=0 unless A^6 e^7>=c_p p^e.

## 6. Universal critical third-correction obstruction

It remains to show that D2 cannot vanish at L=Z for any common tail in the critical regime. Formula (7), with a=e+O_p(1), j=e+O_p(1), ell_1=(p+1)(p-1)e/(4p)+O_p(sqrt(e)) and ell_i=O_p(e), gives

    lambda_(j,2)=-gamma e^3+O_p(e^(5/2)), gamma=(p^2-1)/(24p^2)>0.

Here the leading binomial term is -(p^2-1)e^3/(6p^2). The two cubic terms involving ell_2 cancel exactly at the critical ell_1: their coefficients are 2(p-1)e^2/b^3 and its negative. The remaining leading beta terms sum to (p^2-1)e^3/(8p^2), since 4p+(p-1)^2=(p+1)^2. This proves the formula uniformly, without fixing any higher derivative or support.

As q=O_p(e^(3/2)) and q_(e+r)=q+O_p(e), we obtain f_2=q^2/2-gamma e^3+O_p(e^(5/2)). The expression for D2, already exponentially small at L=Z whether or not exactly zero, therefore implies

    q^2=2 gamma e^3+O_p(e^(5/2)),
    K=(p-1)e/2 +/- sqrt((p^2-1)/12) sqrt(e)+O_p(1).             (10)

If D2=0, the third coefficient of each Q_j with j=e,e+r is lambda_(j,3)+q_j lambda_(j,2)+q_j^3/6. As lambda_(j,3)=O_p(e^4), (10) gives f_3=-q^3/3+O_p(e^4). The quotient recursion under D2=0 yields

    D3=h_3-c^3=g_3-f_3-c g_2=q^3/3+O_p(e^4),

with |D3|=Theta_p(e^(9/2)). But expanding the root equation F(1/L)=1/(1-c/L)+O_p(L^(-10)) through order three when D2=0 gives |D3|=O_p(T^9/L+(eT)^4/L)=O_p(e^8 p^(-e)), contradiction. Therefore (I) or (II) must hold, proving the theorem.

For the stated consequences, A<=prod_{distinct l}(p^l+sigma_l)<=2p^B (the correction product is bounded by exp(sum_{l>=2}p^(-l))<2). For fixed support (I) fails under the assumed C bound and (II) fails exponentially. At C<=e/3 the critical K from (10) contradicts K<=p(C+2)/(p-1) for every p>=3; then (I), T=O_p(e), and B<=C give the claimed universal mass lower bound. If C=O(e), (I) and (II) give the two support thresholds directly by taking logarithms. A linear gap in K excludes (II); so does C<=ce for c<(p-1)^2/(2p). Inequality (6) and (10) give the final mass/support consequence. Divisibility maximal lengths suffice in A because p^l+sigma_l=|(-p)^l-1|. No external asymptotic number theory is used.

## 7. Exact diagnostics and remaining obligations

[Standalone exact Python checker](../sims/check_weighted_near_r_agent26.py): PASS 962 first/second log coefficients, 245 center/correction grid tests (fixed-p units removed), 116 literal folded-subset and common-mass bounds, and 28 critical cubic identities. The connected-cumulant lemma and asymptotic theorem are mathematical proofs, not inferred from these samples. [Lean scalar core](../sims/DesaiWeightedNearRAgent26.lean): six declarations kernel-checked under Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound. It checks cleared first coefficient, critical beta/cubic cancellation, and quotient/grid algebra; no formalization of beta integration, analytic estimates or graph-cumulant combinatorics is claimed. Independent review requested. The next frontier is an exact shadow obstruction when A is exponentially large (three or more distinct linear moving lengths), varying residual count p, or the pure alternative. The fixed-tail original remains counted once; this is a partial theorem toward the separate minimum-mark companion.
