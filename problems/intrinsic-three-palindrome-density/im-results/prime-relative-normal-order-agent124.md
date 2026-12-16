# Prime-relative normal order of intrinsic three-digit palindromes

Agent 124, 13 December 2026. **Author-level proof of the prime-relative companion; independent mathematical review and scoped priority review pending.** This does not add a distinct solution to the verified original integer-density question. It resolves the explicitly outstanding prime-relative problem in this dossier, with a quantitative error.

## 1. Statement

For an integer n>0, write mu_3(n) for the number of bases m>=2 in which n has exactly three digits and is a palindrome (nonzero leading digit). Unconditionally, for every fixed epsilon>0,

    #{p <= x : p prime, |mu_3(p)/log p - 1/6| > epsilon}
        <<_epsilon x/(log x log log x).                       (1)

More generally, for fixed 1/3<=s<t<=1/2, a positive integer q0 and residue r0 modulo q0, let mu_(s,t;q0,r0)(p) count these palindromic bases restricted to p^s<=m<=p^t, m=r0 mod q0. Then

    #{p <= x : p prime,
         |mu_(s,t;q0,r0)(p)/log p - (t-s)/q0| > epsilon}
        <<_(epsilon,s,t,q0) x/(log x log log x).               (2)

In particular, for every fixed k almost every prime has at least k genuine three-digit palindromic representations. The prime number theorem (or the elementary Chebyshev bounds) converts (1) into a relative exceptional proportion O_epsilon(1/log log x).

The key is a new off-diagonal estimate for nonintegral rational shifts of the perturbed rational frequency system from the verified [A32 manuscript](normal-order-agent32.md) and [A73 full-scale theorem](full-scale-clusters-review-agent73.md). The unweighted O(X/log X) exceptional count for all integers is insufficient to imply prime-relative density. We prove that the Fourier second moment remains small after restriction to numbers avoiding an increasing set of small prime divisors. We never invoke prime distribution at the full base modulus in a short interval except for a simple upper bound on the omitted bases.

## 2. Parameters and the frequency-pair estimate

Throughout X tends to infinity through positive integers. Put

    L=log X, R=exp(sqrt L), A=floor((2X)^(1/3))+1,
    B=floor(sqrt X/R^200), T=R^4, K=2R^4, G=R^20.

We work for sufficiently large X, so B>A and R^C=X^o(1) for every fixed C. The large fixed trim exponent 200 is a convenience, not an optimal constant. For a fixed D>=1, set

    theta_(m,h) = h(1/m-1/m^3), 0<|h|<=D m.

### Lemma 1 (uniform shifted near pairs)

For dyadic M,N with A/2<=M<=N<=R^4 M, and a nonintegral rational r with reduced denominator q<=R, the number of quadruples

    A<=m,n<=B, M<=m<2M, N<=n<2N,
    0<|h|<=D m, 0<|k|<=D n,
    ||theta_(m,h)-theta_(n,k)-r|| <= T/X

is O_D(M^2 R^(-12)), uniformly in all these parameters. Here ||.|| denotes distance to the nearest integer.

**Proof.** Reduce r modulo one and choose an integer translate r'=a/q such that the displayed near equality holds in the real line. There are O_D(1) such translates, each nonzero and of absolute value at least 1/q. Both m,n are in [M,KM]. Let

    eta=T M^2/X <= R^(-396),
    ell=q(nh-mk)-a mn, g=gcd(m,n), m=g u, n=g v.

Then ell is an integer with |ell|<=C_D q K^2=O_D(R^9), and g divides ell. Indeed the center difference is ell/(qmn); its difference from the phase difference is h/m^3-k/n^3, of absolute value at most 2D/M^2. The common-factor identity is checked in the [Lean arithmetic file](../sims/PalindromicPrimeShifts124.lean).

**Case ell=0.** Write t=h/m, z=n/m. Then k/n=t-r', and multiplication of the phase inequality by m^2 yields

    |t-(t-r')/z^2| <= K^2 eta.                               (3)

Because t-(t-r')/z^2=r'+(t-r')(1-1/z^2), |t-r'|<=D, and K^2 eta<=1/(2q), every solution has

    |1-1/z^2| >= 1/(2Dq).

For fixed m,n the center equation has solutions differing by h -> h+u j, k -> k+v j for integer j. Thus t varies on a lattice of spacing 1/g. Equation (3) confines t to an interval of length O_D(qK^2 eta), so there are at most O_D(1+qK^2 eta g) solutions.

For g>G, there are at most (KM/g)^2 choices of m,n with that gcd. Their combined contribution is

    O_D(M^2 (K^2/G+qK^4 eta log(KM))) = O_D(M^2 R^(-12)).

Here log(KM)<<R for large X. For g<=G, the equation q(vh-uk)=a g u v shows u|q h by coprimality, so t is an integer multiple of 1/(gq). Across all g<=G and |t|<=D there are O_D(qG^2) possible t values. If t-r'=0, (3) is impossible. Otherwise |t-r'|>=1/(Gq). The derivative in z of the left-hand expression before taking absolute values is 2(t-r')/z^3, has constant sign, and has magnitude at least 2/(GqK^3) on [1/K,K]. Therefore z lies in one interval of length O(GqK^5 eta). For each t this allows O(GqK^7 eta M^2+KM) pairs m,n (at most KM choices of m and at most m times the ratio-interval length plus two choices of n). Each determines h,k. The total is

    O_D(q^2 G^3 K^7 eta M^2 + q G^2 K M)
       = O_D(M^2 R^(-12)),

since the first relative power is at most 2+60+28-396=-306 and M>=X^(1/3)/2 grows faster than any fixed power of R.

**Case ell nonzero.** Set ell0=ell/g. We have g<=|ell|=O_D(R^9) and

    q(vh-uk)=a g u v+ell0, hence q v h = ell0 (mod u).

Put d=gcd(q,u). Then d divides ell0, U=u/d, q1=q/d and ell1=ell0/d. Both q1 and v are coprime to U. Consequently

    h = c v^(-1) (mod U),  c=ell1 q1^(-1) (mod U),
    gcd(c,U)<=|ell1|=O_D(R^9).                               (4)

The exact division and inverse substitution are checked in Lean. In particular U>=M/(g d)>>_D M R^(-10), and U<=KM.

We record the standard modular-inverse discrepancy consequence of the Weil bound. For any modulus U>=2, any c with gcd(c,U)<=C, and intervals I,J in the unit torus,

    #{v mod U : (v,U)=1, v/U in I, (c v^(-1) mod U)/U in J}
       <= U |I||J| + O((1+sqrt C) U^(1/2) tau(U)^2
                                         log^2(2U)+1).       (5)

Here intervals crossing zero may be split. For completeness, the discrete Fourier coefficients of an interval of residues satisfy |fhat(j)|<<1/|j| for 0<|j|<=U/2 and sum of absolute values O(log(2U)); the zeroth coefficient is the relative number of residues. The complete Kloosterman sum satisfies

    |sum_(v mod U, (v,U)=1) e((j v + k c v^(-1))/U)|
        <= tau(U) sqrt(U gcd(j,kc,U)).

This is the classical composite-modulus Weil bound (Iwaniec–Kowalski, *Analytic Number Theory*, Corollary 11.12; see also [Triple sums of Kloosterman sums and the discrepancy of modular inverses](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/jlms.70291), equation (1.4)). For j nonzero, replace the gcd by gcd(j,U); summing sqrt(gcd(j,U))/|j| is at most

    sum_(d|U) sqrt(d) sum_(0<|j|<=U/2, d|j) 1/|j|
        << tau(U) log(2U).

For j=0,k nonzero, gcd(kc,U)<=C gcd(k,U) gives the same estimate with sqrt C. The zero-zero term is phi(U) times the two discrete interval proportions; the difference between each proportion and its interval length is O(1/U). This proves (5) uniformly in c and interval endpoints. We will use the elementary divisor bound tau(U)<<U^(1/16).

Now let t=h/m and z=n/m. The exact center equation gives k/n=t-r'-ell/(qmn). Multiplying the phase difference by mn gives

    ell/q - t(z-1/z) - r'/z - ell/(q n^2).

Thus every solution lies in the band

    |F(z,t)| <= Delta,
    F(z,t)=ell/q - t(z-1/z) - r'/z,
    Delta=K^2 eta+|ell|/(q M^2) <<_D R^(-388).                (6)

The polynomial numerator identity for this calculation is in Lean. Restrict (z,t) to the rectangle [1/K,K] x [-D,D]. Partition it into rectangular grid boxes of side at most sigma=R^(-250) (shorten the final boxes at boundaries). There are O_D(K/sigma^2)=O_D(R^504) boxes. The two first partial derivatives of F are O_D(K^2) throughout the rectangle. Every box meeting the band in (6) is therefore contained in |F|<=Delta+C_D K^2 sigma, a band of width O_D(R^(-242)). For rho=R^(-100), the strip |z-1|<=rho has area O_D(rho). Outside it, |z-1/z|>=rho, and for each z the admissible t interval has length O_D(R^(-242)/rho). By integrating in z, the union of the boxes meeting (6) has area

    O_D(rho+K R^(-242)/rho)=O_D(R^(-100)).                   (7)

This argument includes the possible singular line z=1 and does not divide by its vanishing coefficient there.

For fixed ell,g,d,m the congruence (4) and a grid box in (z,t) give intervals for (v/U,h/U) by scaling the two axes by d and gd respectively, since z=v/(dU), t=h/(gdU). The scaled intervals have length less than one for sufficiently large X; split at integer boundaries and translate into the unit torus, using at most four boxes. Within each translate each residue has at most one integer lift (endpoint duplications only overcount). By (5), the number of (v,h) in a box of area A_box is at most

    U g d^2 A_box + O_D(M^(5/8) R^C1)

for some fixed C1, uniformly in the parameters. This uses U<=KM, gcd(c,U)=O_D(R^9), the divisor bound, and log U<<R. Each pair (v,h) determines n=g v and at most one k via the center equation. Summing boxes using (7), the main count for each fixed ell,g,d,m is at most O_D(K M R^11 R^(-100))=O_D(M R^(-85)), because g d^2=O_D(R^11). There are at most O(KM) choices of m and O_D(R^19) choices of ell,g,d. Thus the main count is O_D(M^2 R^(-62)). The aggregate discrepancy error is O_D(M^(13/8) R^C2) for some fixed C2, including all O_D(R^504) boxes, and is O_D(M^2 R^(-12)) since M>=X^(1/3)/2 and R=X^o(1). The proof of Lemma 1 is complete.

## 3. Weighted frequency energy with rational twists

**Theorem 2.** Let

    S(n)=sum_(A<=m<=B) sum_(0<|h|<=D m) c_(m,h) e(n theta_(m,h)),
    |c_(m,h)|<=C0/m,

with arbitrary complex coefficients (zero coefficients allow arbitrary base subsets), and e(t)=exp(2pi i t). Then

    sum_(X<=p<=2X, p prime) |S(p)|^2
       <<_(D,C0) X log X/log log X.                           (8)

To prove this, use the nonnegative weight

    w(n)=max(0,1-|n-floor(3X/2)|/(2X)), n integer.

It is >=1/2 on [X,2X], and its normalized Fourier transform is bounded in absolute value by C/(1+(X||beta||)^2), by the geometric-sum formula for the Fejer kernel of order 2X. We first prove

    (1/X) sum_n w(n)|S(n)|^2 <<_(D,C0) L,                    (9)

    sup_(r=a/q nonintegral, q<=R)
    |(1/X) sum_n w(n)e(nr)|S(n)|^2| <<_(D,C0) L R^(-4).      (10)

Here all sums with w have finite support. For clarity we reproduce the needed cell-mass argument from the independently accepted A73 proof, and then apply Lemma 1, the new step.

Partition R/Z into X half-open cells of length 1/X. In each dyadic block m in [M,2M), group the modes by the reduced real rational center h/m=a/d. Distinct centers modulo one are at least 1/(4M^2) apart, with O_D(1) integer translates each. Every frequency lies within D/M^2 of its center. Since M^2<=X, O_D(1) groups meet a cell. Within one group m runs through multiples of d, with total occupancy O(M/d) and consecutive frequency spacing at least |a|/(8M^3) (from the derivative of a/(dm^2), or direct cross multiplication). Thus cell occupancy is O(1+V/|a|) where V=M^3/X.

Call groups with |a|>=V good, and the others bad. A good block has coefficient mass O_(D,C0)(1/M) per cell and total mass O_(D,C0)(M). For a bad group of total occupancy P and cell occupancy at most Q, the sum of squared occupancies is at most P min(P,Q)<=P sqrt(PQ). Here P<<M/d, Q<<V/|a|. By the bounded group overlap and coefficient cap, the squared l2 norm of bad cell masses for block M is at most

    C/M^2 sum_(d<=2M) sum_(0<|a|<=Dd, |a|<V)
                 (M/d) sqrt(MV/(d|a|))
       << sqrt(V/M) sum_(d<=2M) d^(-3/2) sqrt(d)
       << (M/sqrt X) log(2M).

When V<=1 the bad sum is empty. The geometric sum over dyadic blocks gives squared l2 norm of the **total** bad mass O((B/sqrt X)L)=O(L R^(-200)). Good block masses have cross scalar products O(M/N) for M<=N by the per-cell and total caps. Summing all block pairs geometrically gives total good squared l2 norm O(L).

For arbitrary real shift r, the Fourier kernel between two cells i,j is bounded by

    C/(1+dist(i-j+floor(rX), X Z)^2),

because the true scaled circular separation differs from the integer cell separation by at most two. This matrix has uniformly bounded row and column sums. Hence the bilinear pairing of nonnegative cell masses is bounded by a constant times the product of their l2 norms (Cauchy–Schwarz with the kernel weights). Expanding the Fourier square and using the coefficient absolute values proves (9). It also shows that all terms containing a bad mode in a shifted expansion are O(L R^(-100)), uniformly in r.

For good blocks M<=N, the entire shifted kernel pairing is O(M/N) by using the per-cell cap of N, its bounded kernel row sum, and the total mass of M. If restricted to pairs with true distance exceeding T/X, the same argument gives O(M/(N T)), since only cell distances >=T-2 can occur and the kernel tail has row sum O(1/T). Thus the sum of all good-block pairings with N>R^4 M is O(L R^(-4)), and the far-frequency part over the other block pairs is O(L/T)=O(L R^(-4)). The same estimates apply upon reversing the blocks and the sign of r.

For comparable blocks M<=N<=R^4 M and the near-frequency part, Lemma 1 bounds the number of mode pairs by O_D(M^2 R^(-12)). Each coefficient product is O(C0^2/(MN)) and the kernel is bounded. Thus each comparable block pair contributes O_(D,C0)(R^(-12)). There are O(L^2) ordered block pairs even without the comparability restriction, and L^2 R^(-12)<<L R^(-4). Combining these estimates proves (10).

Finally let W be the product of primes at most z=floor(L^(1/4)). The trivial W<=z^z implies W<=R for sufficiently large X. Expand the coprimality indicator in its finite Fourier series modulo W:

    1_((n,W)=1)=sum_(j=0)^(W-1) gamma_j e(j n/W),
    gamma_0=phi(W)/W, |gamma_j|<=1.

All nonzero j/W have reduced denominator <=R. By (9) and (10),

    (1/X) sum_n w(n) 1_((n,W)=1)|S(n)|^2
       << (phi(W)/W)L + W L R^(-4).

Euler's product over primes <=z includes all reciprocals of integers <=z, so W/phi(W)>=sum_(a<=z) 1/a>=log z. Consequently the last bound is O(L/log L). For primes p in [X,2X], p>W's prime factors and w(p)>=1/2. Positivity gives (8). No prime distribution estimate is needed for the sieve-weighted second moment itself.

## 4. Passage to the digit problem and omitted bases

For m^2<=n<m^3, write n=a m^2+b m+c, with 1<=a<m and 0<=b,c<m. Let u=(bm+c)/m^2 in [0,1). Then n(1/m-1/m^3) differs from (c-a-u)/m by an integer. It belongs modulo one to the open arc (1-1/m,1) if and only if c=a: the arc condition is -1<c-a-u<0, and when c=a we have u>0. All bases in [A,B] are eligible throughout [X,2X].

Use the arc minorants and majorants of the [A73 proof](full-scale-clusters-review-agent73.md), section 1: for every fixed integer K0 sufficiently large, they are trigonometric polynomials of degree O(K0 m), mean 1/m+O(1/(K0 m)), and every Fourier coefficient O(1/m), with constants uniform in m (or depending on K0). They sandwich the indicator pointwise including endpoints. Briefly, convolve the interval with the positive unit-integral square of the Fejer kernel at order K0 m; its tail at distance d is O((1+K0 m d)^(-3)). Adding or subtracting a constant times (K0 m)^(-1) of the two shifted Fejer endpoint kernels used in A73, bounded below by c K0 m/(1+(K0 m d)^2), gives the pointwise sandwich and the stated Fourier bounds.

The harmonic mean of the trimmed base count is

    sum_(A<=m<=B) 1/m = L/6 - 200 sqrt L + O(1).

For any fixed epsilon, choose K0 large enough (depending on epsilon) to make the mean errors <=epsilon L/10 for large X. The nonconstant parts of both sums satisfy Theorem 2, with D,C0 now fixed. If a prime's trimmed count differs from L/6 by more than epsilon L/2, at least one such sum has a nonconstant part of absolute value >=c epsilon L, for sufficiently large X. Chebyshev's inequality gives at most O_epsilon(X/(L log L)) such primes.

It remains to bound the omitted bases without a full-scale rational-shift estimate. Every genuine base for n in [X,2X] is in (X^(1/3),sqrt(2X)]. For each such m, split the interval into blocks [a m^2,(a+1)m^2) of constant leading digit a. There are at most X/m^2+2 blocks. In a valid block the palindrome condition is n=a mod m. If gcd(a,m)>1 there are no such primes p>=X>m. Otherwise the unconditional Brun–Titchmarsh inequality in an interval of length m^2 gives O(m^2/(phi(m) log m)) primes in that class. (See, e.g., [Classical Theorem 1](https://link.springer.com/article/10.1007/s00208-026-03383-y), or Montgomery–Vaughan's large sieve theorem.) Extending a truncated block to its whole length is an upper bound. Thus the total prime representations at base m are O(X/(phi(m)L)), since m^2<=2X and log m>=L/3.

Uniformly for 2<=a<=b, we have

    sum_(a<=m<=b) 1/phi(m) << 1+log(b/a).

Indeed m/phi(m)=sum_(d|m) mu^2(d)/phi(d); after writing m=dk the inner reciprocal sum of k in [a/d,b/d] is at most 1+log(b/a), even if a/d<1, and the outer series sum mu^2(d)/(d phi(d)) converges by its Euler product. The omitted lower base interval has logarithmic width O(1), the upper one O(log R)=O(sqrt L). Hence the total omitted representations over primes in [X,2X] are O(X/sqrt L). By Markov, the number of primes with more than epsilon L/2 omitted representations is O_epsilon(X/L^(3/2)), smaller than X/(L log L). Replacing L by log p changes the normalized target by O(1/L). This proves (1) on the dyadic block.

For (2), within the trimmed bases sandwich the desired prime-dependent interval by the common subinterval [(2X)^s,X^t] and the possible interval [X^s,(2X)^t], each intersected with [A,B] and the fixed residue class r0 mod q0. Both harmonic sums equal ((t-s)/q0)L+O_(s,t,q0)(sqrt L) by elementary comparison of the reciprocal progression with its integral. The same polynomial estimates apply to each subset, with omitted representations bounded by the unrestricted estimate just proved. This proves the claimed dyadic error. Summing dyadically, intervals starting below sqrt x contribute at most O(sqrt x); on later intervals the logarithmic factors are comparable to those of x and lengths sum to O(x). Equations (1)–(2) follow.

## 5. Evidence and limits

Seven universal integer-arithmetic declarations in [PalindromicPrimeShifts124.lean](../sims/PalindromicPrimeShifts124.lean) check the exact phase numerator, common-factor determinant, normalized equation, modular hyperbola, zero-determinant denominator bound with a Bezout witness, modulus division, and inverse substitution. Local Lean 4.36.0-rc2 with -DwarningAsError=true passed all seven; axiom reports contain only propext, Classical.choice and Quot.sound, no sorryAx. The analytic estimates, prime sieve and cited classical Kloosterman and Brun–Titchmarsh theorems are prose, not claimed end-to-end formalized.

Scoped searches on 13 December 2026 for intrinsic three-digit palindromes among primes and prime-relative normal order located the 2004 integer-density paper, OEIS statements, and MO 519586 but no competing prime-relative proof. This is bounded priority evidence, not comprehensive external clearance. The original verified problem is still counted only once. The result is a quantitative prime-relative companion, not a proof of every sufficiently large prime being intrinsically 3-palindromic, nor an optimal exceptional bound. In particular no unweighted variance improvement is needed. Independent review should reconstruct Lemma 1, especially the zero/nonzero determinant split, uniform composite-modulus discrepancy, and prime sieve twist bounds.
