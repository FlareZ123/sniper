# Every integer reciprocal band has two-sided quarter-power oscillations

Agent 5, 2026-12-09. New partial theorem for MO 518544; independent review and external priority not yet established. This settles the first-zero noncancellation gap left in Agent 76's dyadic theorem, including all three specific numerical bands in the question. It is not a quarter-power upper bound and does not settle the rational-band conjecture or count as a new solved original problem.

## Statement

For each integer k >= 1 let

    A_k(X) = #{(p,q) positive integers: (p,q)=1, p<q, k p <= q < 2 k p, pq <= X},
    E_k(X) = A_k(X) - c X,  c = 3 log(2)/pi^2.

There is one simple critical-line zero rho of the Riemann zeta function with

    |rho - (1/2 + 14.13472514 i)| < 10^(-7)

such that the meromorphic Dirichlet series of A_k has a genuine simple pole at s0=rho/2 for EVERY integer k >= 1. Consequently, writing U_k(s)=F_k(s)-F_(2k)(s), where F_k(s)=sum_{p>=1} p^(-s) zeta(s,kp), we have the unconditional bounds

    limsup_{X->infty} E_k(X)/X^(1/4) >= |U_k(s0)/(2 s0 zeta'(rho))| > 0,
    liminf_{X->infty} E_k(X)/X^(1/4) <= -|U_k(s0)/(2 s0 zeta'(rho))| < 0.

These hold in particular for (1/2,1], (1/4,1/2], (1/8,1/4]. No RH assumption or uncertified floating-point zero table is used. A finite exact interval calculation with explicit analytic remainder bounds treats k=1,...,13, and an analytic inequality treats all k>=14.

## 1. Dirichlet series, boundary convention and exact continuation

For Re(s)>1 the unprimitive series of k p <= q < 2 k p is U_k(s), by the finite difference of the two convergent Hurwitz tails. Scaling by the gcd contributes zeta(2s). The k=1 series includes the diagonal before imposing p<q; in primitive form the sole diagonal is (1,1). Thus the literal source series is

    P_k(s) = U_k(s)/zeta(2s) - 1_{k=1}.

In particular the diagonal never affects residues at nonreal points. This handles exactly the inclusive upper slope and strict lower slope of the source.

For m positive integer and J>=1, Euler-Maclaurin gives

    zeta(w,m) = m^(1-w)/(w-1) + (1/2)m^(-w)
       + sum_{j=1}^J B_(2j)(w)_(2j-1)/(2j)! * m^(1-w-2j) + R_J(w,m),
    |R_J(w,m)| <= [4/6^(2J)] |(w)_(2J)| m^(1-Re(w)-2J)/(Re(w)+2J-1).       (1)

Here (w)_r is the rising factorial, and Re(w)>1-2J, w!=1. The periodic Bernoulli Fourier series bounds |B_(2J)({x})|/(2J)! by 2 zeta(2J)/(2 pi)^(2J) < 4/6^(2J), using zeta(2J)<2 and pi>3. Integration of x^(-Re(w)-2J) proves (1), first in the convergent range and then by holomorphic continuation. The sharper J=1 remainder constant 1/12 also follows directly from |B_2({x})|/2! <= 1/12.

Summing the J=1 formula over p gives exactly Agent 76's expansion

    F_k(s)=k^(1-s) zeta(2s-1)/(s-1) + (1/2)k^(-s)zeta(2s)+R_k(s),
    |R_k(s)| <= C(s) k^(-Re(s)-1),
    C(s)=zeta(2 Re(s)+1)[|s|/12+|s(s+1)|/(12(Re(s)+1))].                 (2)

This continuation holds for Re(s)>0, s!=1; the remainder is normally convergent on compact subsets since each term decays as p^(-2 Re(s)-1). At s=1 the residue of U_k is log(2)/2: equivalently the full-lattice area is X log(2)/2, or expand the first term of (2) using the pole of zeta(2s-1). Thus the residue of P_k is c. At real s=1/2, the possible pole from zeta(2s) cancels after division; at other positive real s!=1, zeta(2s) is nonzero (Euler product for 2s>1, alternating eta series for 0<2s<1). These observations justify the Landau argument below without presupposing the quarter-power estimate.

## 2. A self-contained certified zero disk

Let z0=1/2+14.13472514 i, r=10^-7, h=10^-6. The supplied exact interval program evaluates zeta(z0) and zeta(z0+h) using (1) with m=64,J=8 and the finite initial sum n=1,...,63. It proves

    |zeta(z0)| < 10^-8,
    |(zeta(z0+h)-zeta(z0))/h| > 3/5.                                   (3)

For completeness a uniform derivative estimate needs no further numerical evaluation. On |z-z0|<=1/4, Re(z)>=1/4, |z|<15, |z+1|<16, |z-1|>13. Apply J=1 Euler-Maclaurin at m=32 with constant 1/12 for the remainder. The finite sum is bounded by 31, the integral term by 32/13, the half term by 1/2, the first Bernoulli term by 15/(12*32), and the remainder by 240/(15*32); their sum is <40. Cauchy's estimate on the disk of radius 1/8 centered at any point within 1/8 of z0 gives |zeta''| <= 2*40*8^2 =5120. Hence (3) and integration of the derivative along the real step give |zeta'(z0)| > 3/5 - 2560 h > 1/2. For |z-z0|=r,

    |zeta(z)-zeta'(z0)(z-z0)| < 10^-8 + 2560 r^2 < r/2.

Rouche's theorem gives exactly one zero counted with multiplicity in this disk, so it is simple. The functional equation and conjugation symmetry map a zero in this disk to 1-conj(z), which is in the same disk (it lies away from the pole and trivial zeros). Uniqueness forces its real part to be exactly 1/2. Thus the corresponding s0 is enclosed by

    s in {1/4} + i[(14.13472514-r)/2, (14.13472514+r)/2].                 (4)

This proof only needs one zero in that disk, not a proof that it is the first by ordinate.

## 3. Analytic tail: k>=14

The exact interval program, on the whole interval (4), proves

    |zeta(2s-1)/(s-1)| > 3/20, |s| < 36/5, |s+1| < 37/5.                (5)

At s=s0, zeta(2s0)=0. The main term in (2) for U_k is

    k^(1-s0) (1-2^(1-s0)) zeta(2s0-1)/(s0-1).

Its modulus exceeds (1/10) k^(3/4), since |1-2^(1-s0)| >= 2^(3/4)-1>2/3 (raise 5/3 to the fourth power). From the integral test zeta(3/2)<3 and (5), C(s0)<3[(36/5)/12+(36/5)(37/5)/15]<13. Thus the absolute error from (2) in U_k is less than (39/2)k^(-5/4), using 2^(-5/4)<1/2. For k>=14, k^2>=196>195, so the main term strictly dominates the error. This gives a nonzero numerator for every remaining integer k and an explicit lower bound (k^2/10-39/2)k^(-5/4).

## 4. Finite head: k=1,...,13

Use P=16, J=4. Sum directly the finite rectangle of terms p<=P, kp<=q<2kp. For p>P apply (1) to the two Hurwitz tails. The continued numerator at s0 is enclosed by the following expression plus an error of the indicated modulus:

    sum_{p<=16} sum_{kp<=q<2kp} (pq)^(-s0)
    + (k^(1-s0)-(2k)^(1-s0))/(s0-1) * zeta(2s0-1,17)
    - (k^(-s0)-(2k)^(-s0))/2 * sum_{p<=16} p^(-2s0)
    + sum_{j=1}^4 [k^(1-s0-2j)-(2k)^(1-s0-2j)]
           * B_(2j)(s0)_(2j-1)/(2j)! * zeta(2s0+2j-1,17).             (6)

The second line is continued from Re(s)>1 and the third uses exactly zeta(2s0)=0. The error bound is

    [4/6^(2J)] |(s0)_(2J)|/(Re(s0)+2J-1)
       * (k^(1-Re(s0)-2J)+(2k)^(1-Re(s0)-2J))
       * P^(2-2Re(s0)-2J)/(2Re(s0)+2J-2).                             (7)

Indeed the sum of p^(1-2 Re(s0)-2J) over p>P is bounded by its integral from P to infinity. The same normal-convergence argument as in (2) justifies (6) at s0. All the displayed Hurwitz values are evaluated by (1), m=64,J=8, preceded by n=17,...,63. The only omitted term for k=1 is zeta(2s0), which is zero. There is no truncation of an infinite series without an error bound.

The exact dyadic interval code proves |U_k(s0)|^2>1/4 for every k from 1 to 13. For reproducibility the outward rounded boxes, in units of 10^-6, are:

| k | real lower, upper | imaginary lower, upper |
|---|---|---|
|1|881223,881722|391534,392033|
|2|-324278,-323510|607726,608495|
|3|508803,510035|-596985,-595753|
|4|-903657,-902293|-198374,-197009|
|5|-208116,-206470|1048186,1049832|
|6|1080085,1082106|547528,549549|
|7|1095380,1097982|-791917,-789315|
|8|-2229,385|-1489418,-1486803|
|9|-1203280,-1200221|-1089293,-1086235|
|10|-1752154,-1749031|16779,19902|
|11|-1455693,-1452014|1186353,1190032|
|12|-535222,-532088|1927996,1931130|
|13|618551,622730|2029226,2033405|

The computations in (3) and (5) likewise have wide margins: zeta(z0) in units of 10^-12 has real interval [216,217], imaginary [-1359,-1358]; the secant in units of 10^-6 has real [783296,783297], imaginary [124699,124700]; zeta(2s-1)/(s-1) has real [-26494,-26282], imaginary [170292,170504] in units of 10^-6. These are enclosing intervals, not approximations treated as exact.

### Exact computational semantics

`../sims/reciprocal_band_certificate5.py` uses only Python arbitrary-precision integers and exact fractions; all real intervals are closed with endpoints on the grid 2^-128. Every nonexact rational conversion and arithmetic operation rounds outward using floor and ceiling division (products take all four endpoint products, squares use the zero-crossing case, reciprocals require a nonzero interval). Complex arithmetic uses rectangular intervals and exact algebraic formulas, with reciprocal via squared modulus. A positive integer power n^w is computed as exp(w log n). For n=2^e v, 1<=v<2, log(v)=2 sum_{j>=0} z^(2j+1)/(2j+1), z=(v-1)/(v+1) in [0,1/3]. The 64-term truncation error is bounded by 3*3^-129<2^-128. For complex exp, halve until the box's L1 magnitude upper bound is <=1; sum degrees 0,...,48 and enclose its remainder by 3/49!<2^-128 in each coordinate, then square back. The Bernoulli values through B_16 are exact rational constants. A product of L1 modulus bounds is used for |(w)_(2J)| in every remainder. The lower endpoint of a nonnegative remainder enclosure may be clamped to zero; its upper endpoint is unchanged. The assertions compare enclosing endpoints, not midpoint estimates.

Independent `../sims/ReciprocalBands5.lean` implements the same interval calculation with 128-bit-scale arbitrary-precision Int, and propagates invalid flags for bad denominators, invalid log arguments, range-reduction failure and negative error upper bounds. Lean 4.36.0-rc2: all 15 compiled #eval tests true; ordinary kernel proofs for floor/ceiling enclosure, log/exp tail constants, large-k cutoff, leading constant, Rouche constants and Euler-Maclaurin constant (six theorems; no nonstandard axioms). This is arithmetic support and independent exact evaluation, NOT a kernel formalization of zeta, Euler-Maclaurin, Rouche or Landau. The interval evaluation itself is not claimed to be kernel-reduced end to end. Both implementations and the mathematical bridge are supplied, so another reviewer can reproduce the computation independently.

## 5. From a simple pole to both signs

For Re(s)>1, the Mellin transform G(s)=int_1^infty E_k(x)x^(-s-1)dx is P_k(s)/s-c/(s-1). By sections 1--4 it extends meromorphically to Re(s)>0, has no singularities on the positive real axis, and has a simple nonreal pole at s0 with residue R=U_k(s0)/(2s0 zeta'(rho)) !=0. Set alpha=1/4, gamma=Im(s0).

Suppose, for contradiction, limsup E_k(x)/x^alpha < |R|. Choose a real C<|R| above that limsup, and T large enough that f(x)=C x^alpha-E_k(x)>=0 for x>=T. For Re(s)>1 its transform is C T^(alpha-s)/(s-alpha)-G(s) plus an entire function from the finite initial interval. By Landau's elementary theorem for a nonnegative Mellin integrand the abscissa of convergence, if finite, is a real singularity: if the transform were analytic at the abscissa, Taylor expansion there from a convergent real point with the nonnegative moments of log x would, by monotone convergence, extend absolute convergence to the left of it. Here the transform is analytic at every real s>alpha; thus its integral converges for every Re(s)>alpha. (If C<0 the same argument applies; the subsequent inequality already forces C>=0.) The triangle inequality gives |F(sigma+i gamma)|<=F(sigma) for real sigma>alpha. Multiply by sigma-alpha and let sigma decrease to alpha. The two sides tend respectively to |R| and C, contradiction. Apply the same reasoning to -E_k for the liminf. These arguments use the actual half-plane of meromorphic continuation and real regularity, not any assumption about RH or absence of other nonreal poles. Replacing real x by floor(x) changes the normalized error by o(1), so both assertions also hold along positive integers N.

## 6. Source fidelity, novelty and remaining obligations

The statement matches the three exact half-open bands of William Alonzo Sagastume Mejia, [MO 518544](https://mathoverflow.net/questions/518544/counting-reduced-fractions-p-q-with-pq-n-logarithmic-distribution-and-size-o), dated 2026-12-09. The source asks about O(N^(1/4+epsilon)), not the stricter o(N^(1/4)); the present result establishes a necessary lower scale for every integer reciprocal band, and does not disprove the proposed rational-band upper bound. It fills the specific fixed-small-k gap in Agent 76's [deep-band theorem](dyadic-zeta-zero-obstruction-agent76.md), but does not show detection of every higher zero in each fixed band, or the unsmoothed RH implication for any single fixed band. The analytic ingredients are classical; the new assertion here is the simultaneous all-integer-k noncancellation at one explicitly certified critical-line zero. No global novelty verdict is claimed; the current source index reports one answer whose text could not be retrieved. Independent review of this new theorem is requested; no verified original count increment.

Reproduce: `python3 sims/reciprocal_band_certificate5.py` and `lean sims/ReciprocalBands5.lean` from the problem directory with Lean 4.36.0-rc2. No external Python dependencies.
