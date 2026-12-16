# Moving-support shadows for odd near-r collisions: three nonresonant lengths and the single-length boundary for every fixed residual count

Agent26, 2026-12-07, issue #4107. Author-level companion to [weighted near-r support grids](weighted-near-r-support-agent26.md) (blob `45ceec48c8638c8ab476656950bb313f049d42b3`), the [A71 sparse-support theorem](sparse-support-shadow-agent71.md) (blob `ed6e4d382bb2573a22c7e5a9d417e8244ea49674`), and [A50 near-r reduction](uniform-near-r-agent50.md). No new original-problem count. The p=2 single-moving result is already covered by A71; the new results are the general residual-count extension, the three-linear-length nonresonant theorem (including p=2), and the all-order/shadow argument at the p=3 critical boundary. Independent review and scoped external priority pending.

## 1. Statements

Use the notation of the weighted near-r theorem. For fixed p=r-1>=2, e>=2 even, L>e+r, let the disjoint residual populations be

    alpha=(L,(L+1)^(r-2),L+e+r), beta=((L+2)^(r-1),L+e).

The common tail rho has mass C. Both full profiles have odd parity. Write rho=rho0 union the exceptional moving lengths l_i with multiplicities m_i>=1. Let B0=sum of distinct lengths in rho0. Suppose e tends to infinity, B0=o(e), and C=O(e). After passing to a subsequence each linearly moving length has a limit x_i=l_i/e>0; multiplicities are bounded and may be taken constant. The following regimes cannot contain a collision sequence:

1. Exactly one linear moving length with limit x in (0,1) or (1,2), with no restriction on the linear bound for C. If C/e<=1+o(1), the order-one boundary x=1 is also impossible. Consequently, for every fixed p>=2 and finite base support S there are epsilon(p,S)>0 and e0 such that any collision with all but at most one distinct exceptional length in S and even e>=e0 requires C>(1+epsilon)e. The base multiplicities and exceptional length/multiplicity may vary arbitrarily. This is an extension of A71's p=2 theorem to every fixed r>=4; no explicit uniform epsilon is claimed.
2. Exactly three distinct linear moving lengths, C/e<=1+o(1), with 1/x_i not a positive integer for each i (no linear-scale resonance). Equal limiting length ratios are allowed, as are arbitrary bounded multiplicities. More generally, under the same C/e<=1+o(1) bound for any number of linear nonresonant lengths, if the least limiting geometric-remainder rate is attained by at most two lengths, there is no collision; and if ALL the remainder rates are strictly below the least length rate, and the least length rate is attained by at most two lengths, there is no collision when C/e<=1+o(1). In the three-length case these conditions need not be assumed separately: the proof handles every configuration. In particular for fixed p,S,eta,delta>0 (p integer>=2), three distinct lengths each >=eta e and each satisfying |e-k l_i|>=delta e for every positive integer k force C>(1+epsilon(p,S,eta,delta))e eventually, by compactness.

The theorem does not exclude three-length resonant regimes, an arbitrary number of exceptional linear lengths with interacting remainder/length rates, or macroscopic distinct-support mass in sublinear lengths. It does not settle global odd K=3 or the pure adjacent-length family. The p=2 case with <=2 arbitrary exceptional lengths is stronger in A71's earlier work; no duplication of that count or scope is intended.

## 2. Uniform center, coefficients and subexponential grids

Put b=p+1, a=e+2p, s0=(-1)^(r+1), kap=1+s0 p^(-r)>0, y0=(p-1)/b, W=y product F_l, and ell_j=(log W)^(j)(y0), K=(2p/b)ell_1, H=e+p-1+K. As in the preceding manuscript, write x=1/L, Q_j=p^j G_(L+j)/G_L, B0(x)=1-(p-1)Q_1/p-Q_2/p=b1 x g(x), b1=bH/p^2, f=(Q_e+s0 p^(-r) Q_(e+r))/kap, F=g/f=1+c x+h2 x^2+h3 x^3+..., and

    L0=b H p^e/(p^2 kap), Z=L0+c, D2=h2-c^2, D3=h3-c^3.

Here B0(x) is a function, not the distinct-support mass B0. We use both only in explicitly distinguished contexts. At a physical collision, L>=c_p(e+C+1)p^e and

    L=L0 F(1/L)+E, E=O_p,n(L^(-n)) for each fixed n,
    L-Z=O_p(e^3 p^(-e)),
    L-Z=D2/L+O_p(e^6/L^2).                                   (11)

These follow from Sections 2-5 of the weighted near-r theorem, with C=O(e); the last follows by expanding through x^2 with the h3=O(e^6) bound and the higher-order analytic tail, first obtaining L-L0=c+O(e^4/L), then substituting it into the coefficient c L0/L. For p=2 the same coefficient/disk proof applies; the folded nonsingleton error is exactly zero for triples and the uniform root lower bound follows from A71 weighted recurrence (Section 2 of the cited sparse-support dependency chain). The beta coefficients and analytic estimates used below are for normalized full beta integrals and remain valid for a shadow weight not of the parity of W, since they are purely algebraic identities for that weight. A shadow is never asserted to be a physical cycle profile.

For fixed-order rational expressions, say subexponential height means numerator and denominator at most p^o(e) in absolute value. Let A0=lcm_{l in supp rho0}(p^l+(-1)^(l+1)). Then A0<=2p^B0=p^o(e). The one-factor derivative formula of the preceding manuscript gives denominator dividing (2(p-1) A0)^j for each fixed log derivative of the base; its absolute value is O_p,j(e) by imaginary-root factorization. The factor y and added pure powers of u or v have the same fixed-order height and derivative bounds. Therefore fixed beta coefficients, formed from a bounded number of such derivatives, integer parameters of O(e), fixed rational constants, and division by H=Theta(e), have subexponential height. In a finite number of variables z_i, the factor u^l+z_i p^l v^l has the two branch values equal at y0. Its normalized derivatives there use only rational polynomials in l and the rational variable z_i/(1+z_i), with fixed denominators. Thus fixed Taylor coefficients in those z_i also have subexponential height. A nonzero rational of this height cannot be exponentially small; a rational with subexponential denominator cannot be exponentially close to an integer unless it IS that integer. These facts apply after substitution of p^d for any integer d=o(e). The leading term L0 can be exponentially large, but its denominator has subexponential height when the perturbations are truncated as below.

## 3. Exact compact center formula and shadow corrections

Write jbar=e+s0 r/(p^r+s0), the weighted mean of e and e+r in f. Substituting q_j=[x]log Q_j and the exact second log coefficient (7) of the preceding manuscript into g_1, then dividing its numerator by H, gives

    g1=-K/p - e(p+2)/(p b) +4p ell_2/b^3 -(2p^2+2p-1)/(p b)+J/H,
    J=-K/b -4p(p^2-1)ell_2/b^4 +4p^2 ell_3/b^4.

As f1=[x]f has K coefficient -jbar/p, the first correction c=g1-f1 satisfies

    c=R_p(e)+(jbar-1)K/p+4p ell_2/b^3+J/H,                    (12)

where R_p(e) is a rational polynomial in e depending only on p. For completeness, the formula for g1 follows by taking b2= -[(p-1)(q_1^2/2+lambda_(1,2))+(q_2^2/2+lambda_(2,2))]/p, dividing b2 by b1, and expanding. The exact checker verifies (12) against the full beta moments, not just against the same simplified formula.

Replace each moving factor F_l by u^l to form the shadow W*. Denote its H,K,J,c by H*,K*,J*,c*. They satisfy H*=Theta_p(e), J*=O_p(e). In fact a pure u^l has J contribution exactly zero. For a moving length l with multiplicity m, set z=(-1)^(l+1)p^(-l), w=z/(1+z), A_l=m l. The exact changes to K and the polynomial part of c in (12), and the change to J, are

    Delta K=-b A_l w,
    Delta Q=q1 w+q2 w^2,
    q1=(b/p)m l(l-jbar+2/b), q2=-(b/p)m l^2,
    Delta J=j1 w+j2 w^2+j3 w^3,
    j1=-b m l^2(b l-p+1)/(2p),
    j2=b m l^2(3b l-p+1)/(2p), j3=-b^2 m l^3/p.              (13)

All these changes add over distinct moving factors; H changes by Delta K. Derive them directly by writing log F_l=l log u+log(1+z (p v/u)^l). At y0 the first three derivatives of log(v/u) are -b^2/(2p), -(p-1)b^3/(4p^2), -b^4(p^2-p+1)/(4p^3). The derivatives of log(1+z exp(t)) at t=0 are w,w(1-w),w(1-w)(1-2w). Substitution into (12) gives (13), including the exact cancellation of linear-l terms in Delta J. All rational identities are valid for independent complex z near 0 as well as the physical values.

In particular the first perturbation coefficient per copy is

    U(l)=(b/p) l [l-jbar+2/b -l(b l-p+1)/(2H*) + p J*/(H*)^2]. (14)

With all exceptional l_i linear in e, LHS c-c*=sum_i m_i U(l_i) z_i+O_p(e^4 p^(-2 l_min)); this follows by expanding (13) and the quotient by H* on a fixed sufficiently small polydisk. The first coefficient in w_i is also m_i U(l_i). If all l_i/e are bounded in a compact subinterval of (0,1), U(l_i)<0 and |U(l_i)|=Theta_p(e^2). If l/e->1 and C/e<=1+o(1), H*/e->2 and U(l)/e^2->-b^2/(4p). For l in a shortest-length cluster with l/e<=1/3+o(1), differentiation in l with H*,J*,jbar fixed gives U'(l)<=-c_p e and |U'(l)|=O_p(e), since 2l-jbar<=-e/3+o(e), and the remaining cubic derivative is negative up to O(1). The same strict bound holds up to l/e<=1/2+o(1) if l/e is bounded below by a positive constant, because the negative cubic derivative then gives a strict linear margin. These statements use H*=Theta(e) and J*=O(e).

Define the fixed rational constants a0=b/(p^2 kap), beta0=b*a0. The contribution from each moving length to L0-L0* is -beta0 A_l p^e w. For any integer k>=0, truncating w's geometric series through k terms gives

    -beta0 A_l p^e w = -beta0 A_l sum_(j=1)^k (-1)^(j-1) sigma^j p^(e-j l)
                       + beta0 (-1)^P A_l p^(-P)/(1+z),
    P=(k+1)l-e, sigma=(-1)^(l+1).                             (15)

The sign identity is (-1)^(k+1) sigma^(k+1)=(-1)^((k+1)l)=(-1)^P since e is even. When delta=e-k l=o(e), one can instead write the remainder as t w, t=beta0 (-1)^(k+1) sigma^k A_l p^delta. The truncated center Z* is L0*+c* plus the first k terms for each length. Its denominator is subexponential whenever k is bounded and any negative exponent e-j l is o(e). If all P>=constant*e, the remainder and c-c* are exponentially small. Equation (11) then forces L=Z* exactly. This is the shadow-grid argument used throughout.

## 4. One linear exceptional length away from order one

Let x_l=l/e tend to q in (0,1) or (1,2), and take m constant. If q is not a reciprocal of a positive integer, take k=floor(e/l), constant on a subsequence. In (15), P/e has a positive limit strictly less than both q and 1 (for q>1, k=0 and P/e=q-1). The truncated center is exact L=Z*. Its one geometric remainder has magnitude Theta(e p^(-P)), dominating c-c*=O(e^2 p^(-l)) and the root error O(e^3 p^(-e)), a contradiction.

Otherwise q=1/k with k>=2, and delta=e-k l=o(e). Truncate through k even if delta<0. We get L=Z* and

    Z-L=c(w)-c*+t w,
    t=beta0 (-1)^(k+1) sigma^k m l p^delta.                   (16)

Write D=b m l, so H=H*-D w. The linear coefficient in w is A=m U(l)+t. Since e-l has a positive linear gap, (11), (13), and division by w force A=0 exactly by the subexponential height grid: the remaining terms are O(p^(-c e+o(e))) after division, including t's height p^o(e). Since U(l)<0, t>0, which requires k odd and sigma=+1; in particular k>=3. It also gives t=Theta(e^2) and delta=log_p(e)+O(1). The coefficient of w^2 is

    V=q2+j2/H*+D j1/(H*)^2+D^2 J*/(H*)^3.

Now 2l<e by a linear gap, so (11) and the same grid force V=0 exactly. Dividing by (b/p)m l^2 and setting X=b l/H*>0 yields

    V/[(b/p)m l^2]=-1+3X/2-m X^2/2+o(1).                    (17)

If m>=2 this is bounded above by -1+9/(8m)+o(1)<0. If m=1, the numerator of (16) after multiplication by H*-D w is a polynomial of degree at most 3. Its linear and quadratic coefficients are zero by A=V=0. Its cubic coefficient is j3-D q2=(b^2/p)m(m-1)l^3, also zero for m=1. Hence Z=L exactly for the physical w, not just to second order. By (11), D2=O(e^5 p^(-e)). The preceding weighted theorem's critical computation (Sections 5-6, applicable also p=2 by the same coefficient identities) then forces K=(p-1)e/2+O_p(sqrt(e)); the same holds for K*. Thus H*/e->b/2, X->2/k. With m=1 the RHS of (17) tends to -(k-1)(k-2)/k^2<0, another contradiction. This proves Statement 1 away from the order-one boundary, even with arbitrary C=O(e). No upper bound on p relative to the resonance order is required.

## 5. Order one: balance, exact variable shadow, and finite scaled limit

Suppose l/e->1 and C/e<=1+o(1). Necessarily m=1 and the base mass is o(e). Truncate with k=1, delta=e-l=o(e), sigma=(-1)^(l+1), z*=sigma p^(-l), M=a0 H* p^e, lambda=M z*, theta=b l/H*, t=theta lambda=beta0 sigma l p^delta. Then

    Z*=M+c*-t=L, b0=c*-t, Z-L=c(z*)-c*+t z*/(1+z*),
    H*/e->2, theta->b/2, alpha=[z]c(z)=U(l), alpha/e^2->-b^2/(4p).

The height argument holds even if delta<0. Define A=p^delta/e. From (11), q_e=[x]log Q_e=e/p[(p-1)e/2-(3p+1)/2-K], and D2=-q_e^2/2+O(e^3), we have

    (Z-L)/(e^3 p^(-e))->kap(p-3)^2/(16b).

From the exact center on the other hand this ratio equals

    (-(b^2/(4p))sigma+o(1)) A + (beta0+o(1)) A^2.

The relative estimates are valid if A tends to zero or infinity, since z*=p^(-e+o(e)). Therefore A is bounded above, and if p!=3 it is bounded away from zero. The p=3 case A->0 requires a separate fourth-order argument (Section 7).

For each candidate keep all integer parameters fixed and introduce an independent variable z, with W_z=W_base(u^l+z p^l v^l), H(z)=H*-b l z/(1+z). Define the normalized full beta functions F_z(x) algebraically as in Section 2; at z=z* this is the physical weight. The root equation (11) yields

    Psi(z)=1+(b0/lambda)z -(1-theta z/(1+z)) F_z(z/(lambda+b0 z)),
    Psi(z*)=E/M, with E=O_n(L^(-n)) for every fixed n.        (18)

The constant and linear coefficients vanish identically, since F_z(0)=1 and [x]F_0=c*. Every fixed coefficient of Psi has subexponential height by Section 2; lambda and b0 have that height even when A->0.

Here is a uniform analytic justification for forcing further coefficients zero. Each of the two branches W_base u^l and W_base p^l v^l has degree O(e) and all its roots at distance >=c_p>0 from y0. Their normalized derivatives are bounded by (O_p(e))^j; they have equal values at y0. The centered beta recurrence and geometric majorant in the preceding weighted theorem therefore make both normalized beta moments uniformly close to 1 on |x|<=c_p/e^2, and the normalized moment of W_z is their weighted sum divided by 1+z. For sufficiently small fixed |z|, the same binomial bounds keep f_z nonzero and H(z)=Theta(e) in modulus. The Cauchy estimate on the zero of the numerator of g_z gives |F_z(x)|=O_p(e) on a slightly smaller bidisk. In (18) choose radius R_e=c_p min(1,|lambda|/e^2,|lambda|/(1+|b0|))=p^(-o(e)); then the substitution stays in that bidisk and |Psi|=O_p(e)+O(1) there. The coefficient remainder after any fixed order n is O(e R_e^(-n-1)|z*|^(n+1)). Together with the arbitrarily high power bound on E/M, this shows that once all preceding coefficients vanish, the next coefficient of Psi is exponentially small, and hence is exactly zero on the height grid. In particular coefficients of orders 2,3,4 are exactly zero for large e. This works also for p>=3 with nonzero nonsingleton error, and does not assume lambda/e^2 bounded away from zero.

First take a subsequence where A is bounded away from zero, so e^2/lambda tends to a finite nonzero real u. We compute coefficientwise limits under x=xi/e^2. Write w=j/e (not the geometric variable in (13)). The beta mean and variance in the centered recurrence (4) give

    e(EY-y0)->(2/b^2)(1-b w) xi,
    e^2 Var(Y)->4p xi/b^3.

Higher scaled central moments satisfy the formal Gaussian recurrence M_k=(k-1)(4p xi/b^3) M_(k-2), M_0=1,M_1=0, by the exact central beta integration-by-parts recurrence: its additional term has a factor 1/e. Thus this is a finite-order algebraic limit, not a distributional assumption. The normalized rth derivatives of the two branch weights divided by e^r tend respectively to (b/(2p))^r and (-b/2)^r, since l/e->1 and the base degree is o(e). Only r<=2n enter the xi coefficient through order n. The two normalized beta moments therefore have coefficientwise limits

    P_A=exp((3/(2p b)-w/p) xi), P_B=exp(((p-2)/(2b)+w) xi).

The normalized binomial ratio has log first coefficient divided by e^2 tending to w(b w/2-1)/p, while each higher log coefficient divided by e^(2k) tends to zero (finite power sums). Set d=(p-3)/(2p), v=2(p-1)/p. Consequently Q_j has coefficientwise limit, polynomial in w at each fixed xi,z coefficient,

    R(w,xi,z)=exp(w(b w/2-1)xi/p) * [exp(-w xi/p)+z exp((d+w)xi)]/[1+z exp(d xi)].

For fixed j=1,2, e(Q_j-1) tends coefficientwise to j partial_w R(0,xi,z): at every fixed coefficient the exact expressions are polynomials in w of bounded degree with converging coefficients, and Q_0=1 exactly. Differentiate to obtain xi[-2+(p-1)z exp(d xi)]/[p(1+z exp(d xi))]. In the signed mixture f, both large indices have w->1 and the weights sum to 1. From b1=bH/p^2 we get

    g_lim=(1+z)/(2-(p-1)z) * [2-(p-1)z exp(d xi)]/[1+z exp(d xi)],
    f_lim=[exp(d xi)+z exp(v xi)]/[1+z exp(d xi)],
    F_lim=(1+z)/(2-(p-1)z) * [2-(p-1)z exp(d xi)]/[exp(d xi)+z exp(v xi)]. (19)

All divisions are formal series with nonzero constant term; the factor xi in g cancels its exact zero. In particular c*/e^2->-d. This proves the coefficientwise limit at each fixed order, including mixed z,xi coefficients; the polynomial dependence on w follows directly from the raw moment recurrence with j=e w (denominators independent of j), and the finite power sums.

## 6. Incompatible finite-limit equations for every p

In (18), b0/lambda->D=-d u-b/2 and theta->b/2. Substitute xi=u z/(1+D z) in (19). The unit factor (1-theta z/(1+z)) cancels the first rational factor of F_lim up to a constant 1/2. Since coefficients 2 and 3 of Psi vanish exactly, their limits give

    (1+D z)[exp(d xi)+z exp(v xi)]-1+c0 z exp(d xi)=0 mod z^4,
    c0=(p-1)/2.

Expanding through third order (with u!=0) gives

    Q2=d^2 u^2/2 + (v+(c0-1)d)u -(c0+1)=0,
    Q3=(2/3)d^3 u^2 + [(4c0+1)d^2+v^2]u/2 + c0(c0+1)d=0.

Here Q3 is the third coefficient divided by u. Subtract (4d/3)Q2 from Q3, obtaining E0 u+F0=0, where

    E0=(2p^3+13p^2-4p+33)/(24p^2),
    F0=(p-3)(p+1)(3p+5)/(24p).

E0>0 for p>=2, since its numerator at p=2+x is 2x^3+25x^2+72x+93. But multiplying Q2(-F0/E0) by E0^2 gives

    -(p+1) P(p)/(4608 p^4),
    P(p)=3p^7+171p^6+83p^5-361p^4+273p^3+3489p^2-4935p+1341.

At p=2+x this polynomial has coefficients (in descending order)

    3, 213, 2387, 11569, 29745, 46159, 41561, 15819,

all positive. Thus Q2 cannot vanish. This elementary elimination works also for p=3 with finite nonzero u, without dividing by p-3. It excludes every finite-limit case of order one. The p=2 specialization recovers A71's two incompatible quadratic equations, up to nonzero constant scalings.

## 7. The p=3 small-lambda boundary: a fourth-order obstruction

It remains p=3 with A->0, i.e. lambda/e^2->0. Put c(z)=[x]F_z=c*+c1 z+c2 z^2+..., h_i(z)=[x^i]F_z, and write h_ij=[z^j]h_i(z). In this section D2*=h20-(c*)^2 and D3*=h30-(c*)^3 denote SHADOW coefficients. At p=3, d=0,v=4/3, and (19) simplifies to F_lim=(1+z)/(1+z exp(v xi)). Thus

    c*/e^2->0, c1/e^2->-4/3, h21/e^4->-8/9, h31/e^6->-v^3/6 !=0.

Also every fixed h_ij=O(e^(2i)) by the coefficientwise limit (and for i=0 all j>0 vanish). Expand the EXACT Psi equation (18) through orders two and three, with b0=c*-theta lambda. Clearing powers of lambda, the second coefficient zero gives

    D2*+c1 lambda+theta lambda^2=0.

Using this identity to eliminate D2* from the third gives

    D3*+c* c1 lambda+3c* theta lambda^2-c1 theta lambda^2+c2 lambda^2
        +h21 lambda-theta^2 lambda^3-theta lambda^3=0.        (20)

Both identities are purely rational algebra; see exact diagnostic and Lean core. Since lambda=o(e^2), divide by e^2 lambda and e^4 lambda respectively to deduce

    D2*/(e^2 lambda)->4/3, D3*/(e^4 lambda)->8/9.             (21)

Let q=q_e computed at W*. We have K*/e->1, so q=o(e^2). The exact second log coefficient (7) and the critical leading cancellation from the preceding proof give lambda_(j,2)=-gamma e^3+o(e^3), gamma=1/27, for j=e,e+r. Also q_j=q+O(e), g_i=O(e^i), and lambda_(j,k)=O(e^(k+1)) for fixed k>=2, by the connected-cumulant lemma. These estimates hold for W* (its log derivatives are O(e)). In particular

    D2*=-q^2/2+gamma e^3+o(e^3)+O(e|q|+e^2),
    D3*=g3-f3-c* g2+(c*-f1)D2*.

The second identity follows directly by substituting h2=(c*)^2+D2*, c*=g1-f1 into the quotient recursion. If |q|/e^(3/2) is unbounded, take a subsequence where it tends to infinity: D2*~ -q^2/2 and D3*=O(|q|^3), by f3=q^3/6+O(e q^2+|q|e^3+e^4). Then D3*/(e^2 D2*)->0 because q=o(e^2), contrary to (21). Thus q=O(e^(3/2)). Now D3*=O(e^(9/2)), so (21) gives lambda=O(sqrt(e)) and D2*=O(e^(5/2))=o(e^3). It follows q^2=(2gamma+o(1))e^3; f3=-q^3/3+o(e^(9/2)) by the same expansion, and hence D3*=q^3/3+o(e^(9/2)). Therefore |lambda|=Theta(sqrt(e)).

In the shadow at this critical scale, h_i0=O(e^(3i/2)) for i<=4: lambda_(j,1)=O(e^(3/2)), lambda_(j,k)=O(e^(k+1))=O(e^(3k/2)) for k>=2, so exponentiating, mixing and dividing give the bound. Also b0=c*-theta lambda=O(e^(3/2)). Examine the EXACT fourth coefficient of Psi, already forced zero. Multiply by lambda^4. A term from h_ij z^j x^i, after substitution x=z/(lambda+b0 z) and the prefactor in (18), has the form of a bounded constant times

    h_ij b0^n lambda^(4-i-n), i+j+n+s=4,

where s>=0 is the prefactor degree and n>=0 the binomial-series degree (for i=0 only the constant contributes). For j=0 its size is O(e^(2+i+n))<=O(e^6). For j>=1 and i<=2, it is O(e^(2+3i/2+n))<=O(e^6), since i+n<=3. The UNIQUE remaining term is i=3,j=1,n=s=0, equal to h31 lambda, which has magnitude Theta(e^(13/2)) by (19) and (21). Its sign in Psi is immaterial, and the linear term in Psi contributes no fourth coefficient. It cannot be canceled by the O(e^6) terms. This contradiction closes the p=3 boundary. Combining with Sections 4-6 proves Statement 1. In the fixed-S consequence, if an exceptional length has l/e->0, absorb it into the base (B0=o(e)); the support grid theorem excludes C=O(e). A positive epsilon follows by contradiction and subsequence compactness if the asserted bound failed for every epsilon>0. The same compactness argument applies to the uniform three-nonresonant consequence below.

## 8. Three nonresonant moving lengths

Suppose C/e<=1+o(1) and there are exactly three distinct linear lengths. The proof also covers more lengths in the explicitly stated subregimes. Let x_i=l_i/e tend to positive limits, each 1/x_i nonintegral. Necessarily each x_i<1. Set k_i=floor(e/l_i), d_i=k_i+1, P_i=d_i l_i-e. These integers d_i are constant on a subsequence and

    P_i/e->pi_i in (0,x_i), G_i=(-1)^(P_i) m_i l_i p^(-P_i).

All moving geometric expansions can be truncated at k_i, and the resulting center Z*=L by Section 3. The exact residual relation is

    beta0 sum_i G_i/(1+z_i) + (c-c*) = O(e^3 p^(-e)).        (22)

Let x_min=min x_i, pi_min=min pi_i; necessarily pi_min<x_min. Form the group I of indices with pi_i=pi_min. Divide (22) by p^(-P_min) where P_min=min P_i among this group. Terms from other groups, c-c*, the root error, and the additional denominator corrections G_i z_i/(1+z_i) are exponentially small. The remaining rational sum of G_i / p^(-P_min) has denominator dividing p^(max_I P_i-P_min)=p^o(e) and numerator integral. It must vanish EXACTLY. A group of one cannot vanish. A group of two also cannot vanish along an unbounded sequence: if P_i=P_j the signs agree; otherwise exact equality forces m_j l_j=p^D m_i l_i, D=P_j-P_i>0 after ordering, with D odd and bounded because both lengths are linear and multiplicities bounded. Pass to fixed D. Using d_i l_i=e+P_i gives

    m_j d_i (e+P_i+D)=p^D m_i d_j(e+P_i).

If the fixed coefficients of e+P_i differ, this bounds e; if equal, the remaining positive term m_j d_i D is impossible. Thus |I|>=3. For exactly three lengths this forces I to contain ALL lengths; all pi_i coincide, strictly below x_min, and sum_i G_i=0 exactly. For arbitrary many lengths with at most two in the minimal group the same argument already finishes. If all remainder rates are below x_min, successively remove every group (in increasing limiting rate) by the same rational-grid argument: the denominator corrections from all removed groups have rate at least pi_min+x_min>x_min, so they cannot affect any later group below x_min. In either case where all groups have been removed we have sum_i G_i=0 and every denominator correction is exponentially smaller than p^(-l_min).

Now take J to be the group attaining x_min. By (14), (22), and the just-proved cancellation of sum G_i, divide by p^(-l_min). The first-order rational sum

    sum_{i in J} m_i U(l_i) sigma_i p^(-(l_i-l_min))

is exponentially small; its height is subexponential because all length differences in J are o(e) and U(l) has that height. It is exactly zero. If J has one member, U(l)<0 excludes it. If two, opposite signs and the bounded ratios of |U(l_i)| force D=l_j-l_i to be bounded, positive and odd; pass to constant D. The derivative estimate in Section 3 shows U(l_j)/U(l_i)->1, so exact equality m_i p^D U(l_i)=m_j U(l_j) forces the fixed integers m_i p^D=m_j, then U(l_i)=U(l_j). This contradicts strict decrease, since l_i/e<=1/2+o(1) (indeed <=1/3+o(1) for three lengths) and both are linear. This proves the stated arbitrary-number regime when at most two lengths attain the minimum.

For three lengths the only remaining possibility is all three x_i equal, say x. Then all d_i=d, and since 1/x is not integral, sum m_i<=floor(1/x)=d-1 by C/e<=1+o(1). Order l_1<l_2<l_3. Their remainder rates are exactly ordered with P_i-P_1=d(l_i-l_1)>=d for i>1. Hence

    sum_{i>1}|G_i|/|G_1| <= p^(-d)(d-2+o(1)) <1,

using m_1>=1 and l_i/l_1->1. This contradicts the exact sum cancellation. Thus all three-length nonresonant regimes have been excluded, including coincident limiting slopes, arbitrary bounded multiplicities, and a base with B0=o(e). Notice why this proof does not claim to exclude resonances: at a limiting remainder rate equal to a length rate the c correction can enter the SAME exact rational cancellation group, and the first group argument no longer isolates G terms.

## 9. Evidence and limits

The exact checker [check_multi_moving_near_r_agent26.py](../sims/check_multi_moving_near_r_agent26.py) PASS: 440 compact-center beta comparisons, 1,100 variable-shadow coefficient identities, 759 geometric remainders, 888 limiting equations, 800 Psi coefficient identities, and exact polynomial positivity certificate. [Lean scalar core](../sims/DesaiMultiMovingAgent26.lean): ten declarations kernel PASS under Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. It checks the cleared rational polynomial algebra for these steps; the analytic/cumulant argument and asymptotic proof remain written mathematics, not an end-to-end Lean formalization. Independent review requested. The next frontier is mixed geometric/length resonances among three or more moving lengths and the pure adjacent-family alternative. No original count increment.
