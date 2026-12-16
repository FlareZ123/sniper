# Complete exclusion of the empty-common-tail near-r family

Agent 50, 2026-12-07; issue #4107; author-level companion theorem. Independent review and external priority pending; no additional original-problem count.

## Statement

Let two distinct odd cycle profiles have the same first separation moment I0, with smallest differing cycle length L>=32 and R=floor(N/L)>=4 after maximal common cancellation, in the notation of [the uniform near-r theorem](uniform-near-r-agent50.md) (exact proof blob 8d1bb933c1debdc3f0f41ddf973556ac232a7286). If their common tail is empty, the non-pure alternative of that theorem is impossible.

Equivalently, every disjoint odd equal-moment pair in this regime has a population alpha=(L,(L+1)^k), k>=1, with beta of minimum >=L+2. No bound on L, N, or the residual count is imposed. Together with [A26's disjoint-triple exclusion](odd-triple-arithmetic-agent26.md), this excludes all the non-pure large-minimum, arbitrary-count empty-common-tail alternatives. It leaves the pure alternative, nonempty common tails, and small L open.

The proof is an unbounded-parameter arithmetic exclusion with a finite parameter certificate (50,092 pairs), NOT a census through a total-mass cap. The key is a second-order rational center, including its long-singleton perturbation when the offset is close to the residual count.

## 1. Exact singleton equation

By the preceding theorem, the non-pure alternative has

    alpha=(L,(L+1)^(r-2),L+e+r),  beta=((L+2)^(r-1),L+e),
    e>=2 even, r>=4, R in {r,r+1},
    e+r<5L/8+13/8, L>(2/5)(r/2)^e.

Equal mass N=r(L+2)+e-2, empty common tail and odd parity imply r odd and L even (since N+r is odd). Put p=r-1, so p is even and p>=4. Define

    a=2p+e, T=N-L=pL+a, H=N-2L=(p-1)L+a,
    D=(p-1)e+p^2+1, E=e^2+3ep-2e+2p^2-p+1.

The full beta integral with W=y and odd residual sign delta=-1 gives, for the folded singleton ratios of the preceding theorem,

    g_j = (H-2j)/H * product_(i=1)^j ((L+i)/(T-i+1)).

For example, the full integral G_h equals 2(N-2h)/[(N+1)(N+2) binom(N,h)]. All singleton exponents here lie below N/2. The exact equality, including nonsingleton subsets, is

    B(L) := 1-(p-1)g_1-p g_2 = g_e+g_(e+r)-eta,            (1)
    |eta| <= eps := ((p+2)^3/2)(2/p)^L.

The error bound follows from R in {r,r+1} and the preceding exponential nonsingleton estimate. In particular eps is an upper bound even when R=r. Direct factorization gives

    B(L) = (((p+1)L+a+2)(D L+E))/(H T(T-1)).               (2)

The preceding theorem also gives B(L)>=(p+e)/T. For any j<=e+r<L, reordering the binomial denominator into increasing order gives

    0<g_j<= product_(i=1)^j ((L+i)/(T-j+i)) <= (2/r)^j,    (3)

since T-j>=pL+p-1 and i<=L. This is used only for the short-offset large-count and offset-two proofs; the long-offset proof retains the sharper p^(-j) expansion.

## 2. Offset e=2, all even p>=4

Here beta is pure (L+2)^r, but alpha is non-pure. Put U2(L)=B(L)-g_2=1-(p-1)g_1-(p+1)g_2. It is strictly decreasing in L>0: the prefactors (H-2j)/H and the first two factors (L+i)/(T-i+1), i=1,2, are increasing, since their derivative signs are positive (a+1-(p+1)i>0 for i<=2). The numerator of U2 with denominator H T(T-1) is

    -L^3 p+L^3+L^2 p^3+3L^2 p^2-4L^2 p+4L^2
       +4L p^3+15L p^2+4L p+5L+4p^3+18p^2+18p+8.

Let L0=p^2+4p+4, an even integer. At L0 and L0+2 the numerator is respectively

    7p^4+52p^3+163p^2+246p+156,
    -2p^5-7p^4+4p^3+121p^2+326p+398.

For p>=6, 4p^3+121p^2+326p+398<=p^5 and T(L0+2)<2p^3 (divide by the right power of p and compare at 6). Hence U2(L0)>7/(8p^5), U2(L0+2)<-1/(8p^4). Equation (3) gives p^5 g_(p+3)<=2^(p+3)/p^(p-2)<=512/6^4<1/2, since this expression decreases with integer p>=6. Also p^5 eps<=2^33/p^24<1/8, using L>=32 and (p+2)^3/2<2p^3. If L<=L0 the singleton difference is too positive to satisfy (1); if L>=L0+2 it is too negative even after the error. These two alternatives cover all even L.

For p=4, U2(36)> (2/5)^7+108/2^32, U2(40)<-108/2^32, and

    U2(38)-g_7(38)=-29443217/472446542736,

whose absolute value exceeds 108/2^38. Monotonicity and (3) cover all even L>=32 outside the single L=38, which the exact gap excludes. These rational comparisons are included in the diagnostic.

## 3. Analytic coefficients and their majorants

Let x=1/L, and write g_j=p^(-j) F_j(x) with

    F_j(x) = [1+(a-2j)x/(p-1)]/[1+a x/(p-1)]
             * product_(i=1)^j [1+i x]/[1+(a-i+1)x/p].

Write F_j=1+A_j x+B_j x^2+... . The exact first coefficient and the second logarithmic coefficient are

    A_j = (p+1)j(j+1)/(2p)-j(a+1)/p-2j/(p-1),
    Q_j = -sum_(i=1)^j i^2/2
          +sum_(i=1)^j ((a-i+1)/p)^2/2
          +2j(a-j)/(p-1)^2,
    B_j = A_j^2/2+Q_j.

For j<=e+r, set S=4(e+p+3)^2. The sum of absolute linear-factor parameters in numerator and denominator of F_j is at most S: with m=e+p+3, j<m, the numerator-index sum is <=m(m+1)/2, the denominator-index sum <=m^2/2, and the two prefactor parameters sum to <=2m. For any product of such factors, if the sum of absolute parameters is <=S, the absolute coefficient of x^k is <=S^k. Indeed replace every linear numerator factor by its positive geometric majorant, then use the multinomial bound on the resulting complete homogeneous sum. Thus truncating F_j after degree k incurs error <=2(Sx)^(k+1) at 0<=Sx<=1/2. The same coefficient bound for positive degrees holds for B(L)=1-(p-1)F_1/p-F_2/p, and for every convex combination of F_j's.

Write B(L)=b1 x+b2 x^2+b3 x^3+... and put U=b2/b1, V=b3/b1. Factorization (2) gives

    b1=(p+1)D/[p^2(p-1)],
    L B(L)=b1 (1+alpha x)(1+beta x)/
                  [(1+gamma x)(1+delta x)(1+zeta x)],
    alpha=(a+2)/(p+1), beta=E/D,
    gamma=a/(p-1), delta=a/p, zeta=(a-1)/p.

Let q=1+e/p. Then q<=b1<=3q, alpha,beta<=gamma<=(8/3)q, delta,zeta<=2q. For beta use E<=(e+p)(e+2p) and D>=(p-1)(e+p). If s=gamma+delta+zeta<7q, the degree-two reciprocal denominator coefficient is <=s^2. Thus

    U=alpha+beta-s<0, |U|<7q,
    V<=alpha beta+s^2<57q^2, |V|<100q^2.                 (4)

Here U<0 follows from gamma<delta+zeta. We also use the following exact rearrangements, obtained by clearing denominators:

    U=e/(p+1)+(e-1)(e+p+1)/D-(e+2)/(p-1)-2-(2e-1)/p,
    A_e=e(e-3)/2-2e/(p-1)-e(e+1)/(2p),
    A_(e+r)-A_e = Delta = e(p+1)+(p^2-5)/2-4/(p-1)>0.   (5)

## 4. All e>=64: explicit second-order center

Assume e>=64, p>=4. Define

    K=1+p^(-r), F=(F_e+p^(-r) F_(e+r))/K,
    F=1+c1 x+c2 x^2+...,
    A=b1 p^e/K, Z=A+U-c1,
    J=V-U^2+U c1-c2.

Here A is the leading center, Z the first-order center, J the second-order coefficient. We prove that any root of (1) must obey

    A/4<=L<=4A,
    |L-Z|<50 S^4/A,
    |L-Z-J/A|<=1000 S^6/A^2,
    -1<L-Z<0.                                             (6)

First note A>=p^e/2, A<=p^(2e), L>=8S^2, A>=256000 S^6, eps<=1/(4A^4). The first two inequalities follow from q<=b1<=3q and K<=2. For the next two, compare the structural L>(2/5)(p/2)^e and A>=p^e/2 with the respective powers (e+p+3)^4 and (e+p+3)^12. The ratio p^e/(e+p+3)^k increases in p for e>=k; at p=4 the respective base inequalities are 2*2^64>5*128*71^4 and 4^64>2*256000*4^6*71^12. They persist as e increases because 2(71/72)^4>1 and 4(71/72)^12>1. Also L>(2/5)2^e implies L/2>=8e+6; eps<=2p^3 p^(-L/2)<=2p^(-8e-3)<=1/(4p^(8e))<=1/(4A^4). These scalar comparisons hold on the entire parameter regime.

Since L>=8S^2, the coefficient majorants give B(L) between (3/4)b1/L and (5/4)b1/L and F between 3/4 and 5/4. The error eps is smaller than K p^(-e)/4. From (1), B=K p^(-e)F-eta, so A/4<=L<=4A.

Expand B to degree three, F to degree two, and multiply (1) by p^e L/K=A L/b1. This gives

    L=A-c1+A U/L+A V/L^2-c2/L+err,
    |err| <= (128 S^4+32 S^3+1)/A^2 <=161 S^4/A^2.

Indeed the two series remainders are <=2A S^4/L^3 and <=2 S^3/L^2, while A L eps/b1<=1/A^2. The coefficients obey |U|<=S^2, |V|<=S^3, |c1|<=S, |c2|<=S^2. The displayed equation gives |L-A|<6S^2. Subtract Z and use |A/L-1|<=4|L-A|/A to get |L-Z|<50S^4/A. Subtract J/A as well: the term -U(L-A)/L differs from -U(U-c1)/A by at most 248 S^6/A^2, using |L-Z|<50S^4/A and |1/L-1/A|<=24S^2/A^2. The V term differs from V/A by <=480S^5/A^2, and the c2 term by <=24S^4/A^2. Including err gives the second-order bound in (6).

For j=e,e+r, j>=e and p>=4 give A_j>=3j^2/8-55j/24>=j^2/4 for j>=32. Also Q_j>=-j^3/2 because j<=a and its other terms are positive. Hence B_j>=j^4/32-j^3/2>=j^4/64. It follows c1>0, c2>=e^4/64. By (4), V<=57q^2<7e^2 (q<=e/3), and U<0. Thus

    J <= 7e^2-e^4/64 <= -e^4/128.

The error in (6) is <=1/(256A) since A>=256000 S^6. Therefore L<Z, and the first-order bound gives Z-L<1. This proves (6).

## 5. All e>=64: three rational-grid regimes

Let

    Z0=b1 p^e+U-A_e, d0=2p(p-1)(p+1)D,
    Z=Z0-(b1 p^e+Delta)/(p^r+1).                           (7)

Formula (5) shows d0 Z0 is an integer; also d0(p^r+1) Z is an integer. The point of the following split is to use the correct rational lattice without paying an exponential denominator when the long term is small. Set k=e-r, necessarily odd.

### 5a. k>=24

Here e>=p, d0(p^r+1)<=8e p^(r+4). If e<=2p then p>=32, S<=40p^2 and the product of this denominator and 50S^4/A is <=4096000000 p^(r+13-e)<1, since e-r>=24.

If e>=2p then S<=25e^2 and the product is <=312500000 e^9/p^(e-r-4). For p<=e/4, the denominator p^(e-r-4) is at least 2^(3e/2-10); for e/4<=p<=e/2 it is at least 2^(2e-20), which is no smaller. The comparison 312500000*64^9<2^86 persists for all even e>=64 by 8*64^9>66^9. So the product is again <1.

If Z is nonintegral, no integer L can lie within less than one lattice spacing of it; if Z is integral, (6) puts L strictly between Z-1 and Z. Contradiction.

### 5b. k<=-24

Here p>=e+23>=87, S<=25p^2, d0<=4p^5, b1<=6, Delta<2p^2. By (7), |Z-Z0|<=8p^(e-r), so d0 |Z-Z0|<=32p^(-19)<1/2. Similarly d0*50S^4/A<=156250000 p^(13-e)<1/2. Hence |L-Z0|<1/d0. If Z0 is nonintegral this excludes integer L; if integral then L<Z<Z0 and Z0-L<1. Contradiction.

### 5c. |k|<24 (the long-term transition)

Here p>=40, e<=2p, S<=40p^2, d0<=6p^5, b1<=9, p^2/3<Delta<3p^2. Use a corrected lattice center

    Zk=Z0-b1 p^k,
    dk=d0 p^max(0,2-k),
    Z-Zk=(b1 p^k-Delta)/(p^r+1).

Then dk Zk is integral. The product dk|Z-Zk| is at most 72 p^(5+max(0,2-k)+max(k,2)-r). If k>=2 the exponent is <=-13; otherwise it is 9-e<=-55. Also dk*50S^4/A<=1536000000 p^(13+max(0,2-k)-e), with exponent <=-26. Each product is <1/4. Thus |L-Zk|<1/dk. If Zk is nonintegral the contradiction is immediate.

Suppose Zk is integral. If k<=1 then b1 p^k<=9p<Delta, so Z<Zk and L<Z; impossible. The other possible odd k satisfy k>=3. In that case b1 p^k-Delta>=p^k-3p^2>p^k/2, so Z-Zk>p^(k-r)/4. We need the sharper upper bound |J|<e^4/4: (4) gives |U|<21, |V|<900. Since p>=40, e<=2p, S^2 p^(-r)<1. Thus c1<=e^2/2+1 from (5). The logarithmic coefficient Q_e<=10e (the positive terms are at most 8e and 2e), so c2<=e^4/8+10e+1. Consequently

    |J| <= 900+441+21(e^2/2+1)+e^4/8+10e+1 < e^4/4.

The second-order error in (6) is <=1/(256A), giving |L-Z|<e^4/(3A)<11p^(4-e). This is strictly less than p^(k-r)/4 since 44 p^(4-2k)<=44/p^2<1. Therefore L>Zk, again impossible with |L-Zk|<1. This completes the proof for all e>=64. The oddness of k matters: the potentially critical k=2 is absent.

## 6. All e>=4, p>=max(256,2(e+4)^2): large-count exclusion

This covers the other unbounded direction, especially the small offsets not handled above. Put S0=(e+4)^2<=p/2. For j<=e the sum of absolute factor parameters of F_j is <=S0, and for j=1,2 it is <=20 (a/p<=3, a/(p-1)<=4). The structural lower bound yields L>p^4/40>p^2. Thus

    |B-b1/L-b2/L^2|<=16000/L^3, |b2|<=400,
    |F_e-1-A_e/L|<=2S0^2/L^2, |A_e|<=S0.

Here 1<=b1<2, using e/p<=1/2 and p>=256. By (3), g_(e+r)<=(2/r)^(e+r)<=p^(-(3e+2)), since p>=5e+3. Also eps<=2p^3 p^(-L/2)<=p^(-(3e+2)). The total long/error charge is <=2p^(-(3e+2)). As |F_e-1|<=2S0/L<1/4, equation (1) makes B between p^(-e)/2 and 2p^(-e). From (2) or the preceding base lower bound B>=(p+e)/T>=1/(2L), and the expansion gives B<3/L. Hence p^e/4<=L<=6p^e.

Multiplying (1) by p^e L now shows

    |L-(b1 p^e+b2 p^e/L-A_e)|<=E1,
    E1=(256000+8S0^2+12/p^2)/p^e<1.

Replace b2 p^e/L by b2/b1=U: since |L-b1 p^e|<=1600+S0+E1, the additional error is <=1600(1600+S0+E1)/p^e. Therefore

    |L-Z0| < (2817612+1600S0+8S0^2)/p^e
           <= (2817612+800p+2p^2)/p^e < 1/p.

The last polynomial comparison follows by dividing by p^3 and comparing at 256, with e>=4.

The integer-coefficient division of (p+1)D p^(e-2) by p-1 has remainder 4, so b1 p^e=Q(p)+4/(p-1), where Q is an integer polynomial for each e>=2. Formula (5) now yields

    Z0 = Q(p)-2-e(e-3)/2 + delta0,
    delta0 = e/(p+1)+(e-1)(e+p+1)/D+(e+2)/(p-1)
             +(e-2)(e-1)/(2p).

All four summands are nonnegative, and delta0>1/p. Also delta0<=(e^2/2+6e+4)/p<=S0/p<=1/2. The first three terms of Z0 form an integer (e even). Hence the distance estimate forces L strictly between consecutive integers. This proves the claimed large-count exclusion.

## 7. Exact finite parameter certificate, with no bound on L

It remains only e=4,6,...,62 and even 4<=p<max(256,2(e+4)^2). There are exactly 50,092 parameter pairs. For each, the structural theorem gives an initial lower bound on even L:

    L>=32, L>(2/5)((p+1)/2)^e, L>(8(e+r)-13)/5.

The [standalone exact interval checker](../sims/near_r_disjoint_certificate.py) propagates the identity

    L = p^e [L B(L)]/[F_e(1/L)+p^(-r)F_(e+r)(1/L)-p^e eta]

on an interval of possible even integers L. Initially the upper endpoint is infinity. Every factor of (2) after multiplying by L, and of F_j, is a linear-fractional function of 1/L with positive numerator and denominator, hence is bounded by its two endpoint values (with 1/L=0 at infinity). The implementation encloses those values on a dyadic grid by exact integer division, rounding all interval multiplications outward. The scale is 2^(2 bit_length(p^e)+64), and the scale cancels in the ratio used to update the integer bounds. For the long term at r>=e+30, if L>=2 times the sum-majorant of its absolute linear-factor parameters, it uses F_(e+r)<=2, otherwise it retains every factor. For the nonsingleton error it uses the exact rational bound with exponent min(L_lower,4e+80), which only enlarges eps.

Each iteration intersects the prior even-integer interval with the resulting lower ceiling and upper floor. An empty interval is a certificate of impossibility. If a single integer remains, the checker computes the singleton gap exactly as a Fraction and compares it with the rigorous exponential error. If a non-singleton interval ceases shrinking, the algorithm divides it into two even-integer subintervals; this was never needed in the actual replay. The first iteration already bounds L above, however enormous that bound may be, so no finite-mass assumption is used.

The complete replay under Python integer/Fraction arithmetic passed:
- e=4..48: 24,794 pairs, 49,590 interval steps, 3 exact integer candidates, no unresolved.
- e=50..56: 13,008 pairs, 26,016 steps, no unresolved.
- e=58..62: 12,290 pairs, 24,580 steps, no unresolved.

Total: 50,092 pairs, 100,186 interval steps, zero splits, three exact candidates excluded. No floating-point arithmetic enters the certificate. Run in these three chunks if the execution platform has a short single-call time limit. Together with Sections 2, 5 and 6, this exhausts every allowed parameter pair of the empty-tail near-r theorem, including arbitrarily large L.

## Evidence scope

[Lean scalar core](../sims/DesaiDisjointNearRAgent50.lean): ten principal declarations kernel PASS under Lean 4.36.0-rc2; one axiom-free, all others standard propext, Classical.choice, Quot.sound. It checks factorization (2), endpoint numerator identities, scalar threshold comparisons, negative second-order sign, strip margins and large-count error polynomial. The analytic expansion, lattice reasoning and finite checker correctness remain written mathematics; the finite integer replay is executable, not fully Lean formalized.

This resolves the full non-pure empty-common-tail alternative from the preceding large-minimum structural theorem; it does not assert universal odd single-moment injectivity. Pure adjacent-length populations and nonempty common tails remain the substantive next frontier. No original count increment.
