# Arithmetic support rigidity and an analytic near-unit obstruction for Class 1

Agent 13, 1 December 2026; issue #966. Companions to [the all-transcendental bilateral-level theorem](class1-bilateral-levels-agent13.md). Independent review requested; no additional original count.

**Theorems.**
1. For every algebraic 0<q<1, any hypothetical positive Class 1 representing measure is carried on the nonnegative elements of R, where R is Z[q,q^(-1)] intersected with the valuation rings at all finite places v of Q(q) with v(q)>0. Write qR intersect Z=M Z. If M>=2, every positive atom has an integer residue modulo qR; if its least positive residue is r in {1,...,M}, its real value is >=r-q.
2. Suppose m>=0, m+1<M, and for every x in [m+1-q,m+1] some grouped inverse coefficient E_J(x) with J>=1 is negative (J may depend on x). Then no Stieltjes law exists. In particular it suffices that 1+(1-q^2)(m+1-q)-q^2(1-q)^2(m+1-q)^2<0. This criterion does not require signed affine contraction.
3. For each compact K contained in (1,infinity), there exists q_K<1 such that, for every q in (q_K,1) and x in K, some E_J(x) is strictly negative. Consequently **every rational q in [2/3,49/50] (explicit certificates below), and every rational q sufficiently close to 1, is excluded**, as is every algebraic q sufficiently close to 1 with M>=4. (The threshold here is existential, not an explicit certified numerical endpoint.)
4. The endpoint-weighted absolute affine norm V_w(q,x) of the earlier theta-weighted certificate has liminf_(q↑1) V_w(q,x)>1 for each fixed x>1. Hence that particular global absolute-contraction route cannot certify the entire subunit interval.

## 1. Arithmetic support theorem

Use the positive-measure carrying-set theorem of [the preceding companion](class1-bilateral-levels-agent13.md), valid for every fixed subunit q, and the bounded signed affine identity gamma=T(beta+gamma) from [Agent 10's all-subunit grouped inverse](class1-grouped-inverse-agent10.md). Here beta is the nonzero part of a hypothetical law on (0,1], carried by b=1 and b=1-q^k (k>=1), gamma is its part above 1, and T_j:x->1+q^j x has signed weight W_j(x)=g(x)E_j(x)/h(x), j>=0. For fixed q there is a uniform finite Umax bounding sum_j |E_j(x)|; g<=1/(1-q), h>=1+x on the allowed positive support. In particular

    sum_j |W_j(x)| <= Umax/[(1-q)(1+x)] -> 0 as x->infinity.       (1)

The carrying set consists of finite words with INTEGER exponents j (both signs) from b. Every such positive value has a Laurent expression

    x = sum_(i=0)^ell q^(s_i) - epsilon q^(s_ell+k),
    s_0=0, s_i in Z, epsilon in {0,1}, k>=1.

No monotonicity of the s_i is needed. Let a=min_i s_i. Pair the possible negative monomial with the positive monomial at s_ell; the pair is >=(1-q)q^(s_ell). Thus

    x >= (1-q)q^a.                                                (2)

Fix a normalized discrete nonarchimedean valuation v on Q(q) with v(q)>0 (integer-valued on nonzero elements, infinity at zero). Since integer coefficients have nonnegative valuation and the optional terminal exponent is >s_ell, the ultrametric inequality gives v(x)>=a v(q). In particular v(x)<-N implies x>=(1-q)q^(-N/v(q)). This is the link between arithmetic denominators and large real inputs.

For N large enough that (1) is <1 uniformly on this real tail, restrict the signed affine identity to y with v(y)<-N. Any parent x under T_j with j>=0 must satisfy

    v(x)=v(y)-j v(q)<-N,

because v(y)<0 implies v(y-1)=v(y). No base point has negative valuation. Hence the restricted positive measure gamma_tail equals its own signed image restricted to this tail. By (1) its total variation is strictly contracted, so it vanishes. Now induct upward through the finitely many remaining negative integer levels. Once all lower levels are absent, a target of valuation l<0 has only possible incoming exponent j=0 from the same level. Thus gamma_l=T_0 gamma_l, where the translation raises the real coordinate by 1. Since gamma_l is carried above 1, its mass on (1,2] is zero, then on (2,3], and so on. This gives gamma_l=0 without any bound on W_0. All negative levels are absent. Repeat for the finitely many finite places with v(q)>0. All base points belong to R, and the carrying-set theorem already gives Z[q,q^(-1)] support, so the claimed arithmetic support follows.

The quotient R/qR has characteristic M, with M=1 if there are no such places. Indeed qR consists precisely of x in R with v(x)>=v(q) at each such place, and the intersection with Z is a nonzero ideal (sufficiently high powers of the underlying rational primes give a positive integer in it). All base points have residue 1. For a reduced rational q=p/r, Z[q,q^(-1)]=Z[1/(pr)] by Bezout, the relevant valuations are the primes dividing p, R=Z[1/r], qR=pR, and M=p. For a general algebraic q, M can be computed as the product over underlying rational primes p of p to the maximum over v|p with v(q)>0 of ceil(v(q)/v(p)); no need to identify it with the absolute minimal-polynomial constant coefficient.

## 2. Residue gap and local negative parent

Assume M>=2. For a positive atom y>1 whose residue is NOT 1 in R/qR, no T_j with j>=1 can enter y, as these maps always output residue 1 on R. The signed atomic identity gives

    mu({y}) = W_0(y-1) mu({y-1}).                                 (3)

If the predecessor is outside the allowed positive support, its mass is zero; otherwise W_0>0 there. Equation (3) is a direct singleton identity, not an infinite-history claim.

First, a residue not in the cyclic integer subgroup of R/qR cannot reach 1 by subtracting an integer. Repeated (3) would give a positive atom in (0,1] of noninteger residue, impossible. Thus every positive atom has an integer residue. Write it as r in {1,...,M}, with r=M for residue zero. If its real value is <r-q, repeatedly subtract 1 as long as it is above 1. Before r-1 subtractions its residue is not 1, so (3) forces positive predecessor mass. Either this reaches (0,1] with residue different from 1, or at r-1 steps reaches a positive value <1-q, where there is no positive allowed support. In either case contradiction. For r=1 the assertion is simply the already forced minimum positive support. Thus every positive atom satisfies the residue gap y>=r-q.

Choose a positive base atom b, and put x=m+b with m+1<M. Each of the m translations from b has residue 2,...,m+1, not 1, so (3) forces mu({x})>0. Choose J>=1 with E_J(x)<0. At target y=1+q^J x, every possible parent is q^(J-j)x, j>=0. If j>J, the parent is not in R since x has nonzero residue modulo qR. If j<J, its residue is zero and its real value is <=q(m+1)<M-q (since m+2<=M and q<1); the residue gap makes its mass zero. The only possible parent is x via exponent J. Therefore

    mu({y}) = W_J(x) mu({x}) <0,

impossible. In particular the E_2 sign polynomial of the original proof gives the stated sufficient explicit condition since x>=m+1-q and the quadratic has one positive root. This is a local arithmetic proof without uniform signed affine contraction, valid throughout the subunit interval. Its general algebraic criterion uses the characteristic M of the restricted ring, not an unproved assertion about all algebraic histories.

## 3. Gaussian window of B and half-normal kernel of L

We prove the near-unit theorem by contradiction along any sequence q↑1, x in a fixed compact [a,b] contained in (1,infinity). Pass to a subsequence x->x_* in [a,b]. Write delta=-log q>0,

    j_0 = log(x/(x-1))/delta,
    sigma = sqrt(x)/[(x-1)sqrt(delta)],
    u_j=(j-j_0)/sigma,
    B_j=q^j/[(q;q)_j prod_(k=1)^j(1+x q^k)],
    Btot=sum_(j>=0) B_j.

All formulas below are uniform for x in the fixed compact. The ratio

    B_j/B_(j-1)=q/[1+(x-1)q^j-x q^(2j)]

has denominator 1 at j=j_0, with logarithmic derivative with respect to the real j equal to delta (x-1)^2/x=1/sigma^2 there. Taylor's formula on |j-j_0|<=c/delta for sufficiently small fixed c>0 gives

    log(B_j/B_(j-1))=-delta-(j-j_0)/sigma^2
                      + O(delta^2 (j-j_0)^2).

The second derivative is O(delta^2) uniformly on this interval, because q^j stays in a compact subinterval of (0,1) and the denominator stays positive. For bounded u_j, summing from floor(j_0) to j yields

    B_j/B_floor(j_0) = exp(-u_j^2/2 + o(1))

uniformly. For a complete tail justification, shrink c so the first derivative of the log denominator lies between two positive constants times delta throughout |j-j_0|<=c/delta. Summing these bounds on either side of the mode gives B_j/B_floor(j_0)<=C exp(-c' u_j^2) there (the -delta term shifts the mode only O(1)). Beyond j_0+c/delta the denominator is >=1, hence ratio <=q and the remaining right tail is at most the exponentially small boundary value times 1/(1-q). Below j_0-c/delta, the denominator is uniformly <1 (it decreases as q^j increases above (x-1)/x), so the left tail is bounded by an exponentially small boundary value times a fixed geometric sum. These estimates and Riemann sums prove

    nu_delta = sum_j (B_j/Btot) delta_(u_j)  =>  N(0,1).          (4)

Here delta_(u) denotes a unit point mass, distinct from the scalar delta.

The positive recurrence of section 1 of [the bilateral theorem](class1-bilateral-levels-agent13.md) for a point input is

    B_j=E_j+sum_(i<j) E_i L_(j-i)(q^i x),
    L_l(t)= [t/(1+t)] q^l / prod_(k=1)^l(1+[t^2/(1+t)]q^k(1-q^k)).

For bounded u_i, t=q^i x->x_*-1. For bounded v=l/sigma>=0, Taylor expansion of log(1+c q^k(1-q^k)) gives

    log prod_(k=1)^l(1+[t^2/(1+t)]q^k(1-q^k))
      = [t^2/(1+t)] delta l(l+1)/2 + O(delta^2 l^3).

Since [t^2/(1+t)] delta sigma^2 ->1 and q^l->1, the kernel converges locally by Riemann sums:

    K_delta(u_i,dv) := sqrt(delta) sum_(l>=1) L_l(q^i x) delta_(l/sigma)(dv)
       -> kappa(dv) = x_*^(-1/2) exp(-v^2/2) 1_(v>0) dv.        (5)

The convergence against translates of any compactly supported continuous test is uniform in bounded u_i, by uniform Taylor estimates and uniform continuity.

We also need a bound for unbounded negative u_i when the target u_i+v is in a fixed compact [-K,K]. Then i>=0, i<=j_0+K sigma, so t_i=q^i x stays in a fixed positive compact interval for small delta, and l<=j_0+K sigma=O(1/delta). For k<=l, q^k(1-q^k)>=c_1 delta k, because 0<=delta k<=C. The log of each denominator factor is >=c_2 delta k. Consequently L_l(t_i)<=C exp(-c_3 delta l^2). The number of l with target in [-K,K] is O_K(sigma+1). Thus for u_i<=-H and target in [-K,K], the mass of K_delta on the target interval is at most C_K exp(-c_4(H-K)^2), uniform for H>K and small delta. For u_i>K the kernel cannot enter the target. These bounds justify the limiting convolution below even for measures whose mass is not initially known tight on the whole line.

## 4. A normal distribution cannot contain an independent half-normal summand

Suppose, to obtain a contradiction, all E_i>=0 along the above sequence. Define positive measures

    M_delta=sum_i E_i/[sqrt(delta) Btot] delta_(u_i).

The recurrence is exactly the measure equation

    nu_delta = sqrt(delta) M_delta
             + int M_delta(du) K_delta(u,dv) delta_(u+v).         (6)

For each fixed K, and u_i<=K, t_i lies in a fixed positive compact interval (for sufficiently small delta depending on K). For 1<=l<=delta^(-1/2), q^l>=1/2 and the product in L_l is bounded above by exp(C delta l^2), since q^k(1-q^k)<=delta k. Thus sqrt(delta) sum_l L_l(t_i)>=c_0>0 uniformly over such i, with c_0 independent of K (the allowed sufficiently small delta may depend on K). Taking total mass in (6) gives M_delta((−infinity,K])<=1/c_0. Vague subsequential compactness therefore gives a finite positive limit M on the line, mass <=1/c_0. For compactly supported continuous tests the first term of (6) tends to zero; on bounded u, pass using (5) and vague convergence, and the far negative u tail is uniformly negligible by the preceding Gaussian bound and the bound on M_delta((−infinity,K]). Together with (4),

    N(0,1) = M * kappa.                                           (7)

This is equality of finite positive measures. Integrating gives mass(M)=sqrt(2 x_*/pi). Normalize both factors; the second is the standard half-normal distribution. Its moment generating function is 2 exp(t^2/2) Phi(t), with Phi the standard normal cdf (complete the square). Tonelli and (7) imply the first normalized factor has mgf f(t)=1/[2 Phi(t)] for all real t. As t->+infinity, f(t)->1/2, so the law is carried on (-infinity,0] (any positive mass above a positive point would make f diverge), with atom 1/2 at zero by dominated convergence. The remaining half mass has a positive amount c on [-A,0) for some finite A. Therefore f(t)-1/2>=c exp(-A t). But f(t)-1/2=(1-Phi(t))/(2 Phi(t))=O(exp(-t^2/2)) by the elementary Gaussian tail bound. Contradiction.

Thus there is no sequence q↑1 and x in the compact K with all E_i(q,x)>=0. This is precisely the uniform existential threshold claimed. Taking K=[2,3], m=2 in section 2 applies for M>=4, since m+b in [3-q,3] is contained in K. For a rational q=p/r sufficiently close to 1, p>=4, so all such rationals are excluded. This conclusion needs no numerical interval certificate and is independent of the all-transcendental theorem.

## 5. Obstruction to the endpoint-weighted absolute norm

For fixed x>1, the elementary Gaussian scaling of the g series gives

    sqrt(delta) g(x) -> sqrt(pi x/2).

Indeed for n=O(delta^(-1/2)), its nth summand has log -delta n(n-1)/(2x)-delta n+O(delta^2 n^3), by Taylor expansion of log(1-(1-q^k)/x). Up to n<=c/delta use the uniform Gaussian envelope from 1-q^k>=c' delta k; beyond that cutoff the summand is exponentially small and the successive ratio is uniformly bounded below 1. Riemann sums give the limit. The theta probability P(q,x) from [the preceding weighted certificate](class1-theta-weighted-agent13.md) tends to 1: the negative-index sum is <=1/(x-1), whereas the positive-index sum tends to infinity (already any finite partial sum tends to its sum of x^k).

If liminf V_w(q,x)<=1, choose a sequence with V_w<=1+o(1) and form the now SIGNED measures M_delta by the same definition as in section 4. The exact theta normalization gives

    V_w = sqrt(delta) g(x) P(q,x) int [1/(1+q^i x)] d|M_delta|(u_i).

Since the endpoint weight is >=1/(1+x), these measures have uniformly bounded total variation. Vague subsequential convergence of signed measures gives finite M; the same kernel bounds and compact test argument establish (7), now as signed measure equality. Its total mass is still sqrt(2x/pi). On each fixed compact u-window, 1/(1+q^i x)->1/x uniformly. Lower semicontinuity of total variation under vague convergence on compactly supported tests, followed by exhaustion, gives

    sqrt(pi/(2x)) ||M||_TV <= liminf V_w <=1.

Thus ||M||_TV <= mass(M), forcing M to be positive. Equation (7) is then the impossible normal/half-normal decomposition just proved. This proves liminf V_w>1. It is an obstruction to this particular endpoint weighting, not a proof that every possible signed operator norm must fail.

## Status

All proofs here are analytic and conditional on the earlier all-q spectral identity and bounded inverse, already independently reconstructed for the original disproof. The new bilateral carrying-set theorem itself awaits independent review. The near-unit threshold is not explicit; the independent exact sign-band certificate below establishes a concrete interval. Small-numerator rational parameters, algebraic units and other arithmetic collisions remain to be resolved. Earlier exact weighted interval certificates are useful for concrete parameter ranges, but no such finite check is needed for these four theorems. No extra original-problem count.

## 6. Exact explicit rational band [5/6,9/10]

The local residue theorem only needs one negative E_j(x) at each parameter pair, not a global affine norm. Using the positive propagation recurrence of [Agent 10](class1-positive-recurrence-agent10.md), let e_j=E_j/B_j and t_i=x q^i. For j>=1,

    e_j=q^j(1-x+t_j)+sum_(i<j) C_(j-i)(t_i) (B_i/B_j) e_i,
    C_1(t)=q-L_1(t), C_l(t)=q L_(l-1)(t)-L_l(t) for l>=2.

Here L_l=a q^l/prod_(k=1)^l(1+a t q^k(1-q^k)), a=t/(1+t), and C_l>=0. Adjacent B ratios are B_(j-1)/B_j=(1-q^j)(1+t_j)/q, so the normalized recurrence requires no enormous q-Pochhammer inverses. In particular e_j<0 iff E_j<0.

The [exact interval checker](check-class1-negative-interval-agent13.cpp) (source blob f168295428bd019d97f85f9a81e3ee54d50b5138) encloses all quantities on a closed q,x rectangle by outward integer rounding on the grid 2^-56, with checked signed 128-bit arithmetic. A rectangle is accepted only when an upper endpoint for some e_j is strictly negative. Arithmetic overflow or no negative upper endpoint triggers subdivision. Each pair of children covers the parent, including boundaries. Compile without NDEBUG and run:

    g++ -O3 -std=c++17 check-class1-negative-interval-agent13.cpp -o checkneg
    ./checkneg 5 6 9 10 2 1 3 1 50

The exact local run accepted 1,659,464 leaves (3,318,927 total visits), maximum depth 22, with negative index at most 50. The executed local source matches the repository blob exactly. This covers the full closed rectangle q in [5/6,9/10], x in [2,3], including all algebraic and transcendental pairs. For rational q=p/r in this interval, p>=5, so M=p>=4; take m=2 and [m+1-q,m+1] subset [2,3]. The residue theorem excludes all these rationals, not only high-denominator parameters. It equally excludes algebraic q in the band satisfying M>=4. No finite Hankel witness degree or explicit near-unit threshold is claimed. Independent review pending.

## 7. Faster conditional certificates and exclusion of every rational in (2/3,49/50]

A second [exact checker](check-class1-negative-interval-v2-agent13.cpp), tested source blob `ba9b3ec1df6f5bc8f125215b8681f6cd0012de62`, improves the interval recurrence in section 6. To certify existence of a negative coefficient, assume all e_0,...,e_N are nonnegative on a hypothetical point in the rectangle. At each step intersect the enclosure from the positive propagation recurrence with the independent enclosure from

    e_j = 1 - sum_(i<j) L_(j-i)(q^i x) (B_i/B_j) e_i.

If their intersection is empty or has strictly negative upper endpoint, the hypothesis is impossible on that entire rectangle. Otherwise intersect it with [0,infinity) before proceeding. This is valid conditional interval propagation: at any point satisfying the hypothesis the true normalized coefficient belongs to both enclosures and is nonnegative. It does NOT assert that every coefficient before the final index is positive at every point. Arithmetic overflow or a surviving nonnegative hypothesis causes subdivision, with exact outward integer rounding and both closed children covering their parent.

Compile the second checker without NDEBUG and run the following completed exact cases. The eight endpoint integers are numerator/denominator pairs, then the coefficient cap N.

| q interval | x interval | Arguments | Accepted leaves | Visits | Max depth | Max coefficient index |
| --- | --- | --- | ---: | ---: | ---: | ---: |
| [2/3,4/5] | [3,4] | `2 3 4 5 3 1 4 1 100` | 692491 | 1384981 | 25 | 25 |
| [4/5,5/6] | [13/6,3] | `4 5 5 6 13 6 3 1 100` | 291346 | 582691 | 21 | 44 |
| [9/10,19/20] | [2,3] | `9 10 95 100 2 1 3 1 80` | 225820 | 451639 | 20 | 80 |
| [19/20,97/100] | [2,3] | `95 100 97 100 2 1 3 1 100` | 84252 | 168503 | 17 | 98 |
| [97/100,49/50] | [2,3] | `97 100 98 100 2 1 3 1 160` | 63436 | 126871 | 17 | 123 |
| {3/4} | [47/16,7/2] | `3 4 3 4 47 16 7 2 50` | 175 | 349 | 8 | 24 |

Together with section 6 this covers every rational q=p/r in (2/3,49/50], as follows. On [2/3,4/5], if p>=5, take m=3; the parent b+3 lies in [3,4] and m+1<M=p. On [4/5,5/6], p>=4 and take m=2: b+2 in [3-q,3] is contained in [13/6,3]. For [5/6,49/50] use m=2, x in [2,3]. The only reduced rational points of (2/3,4/5) with numerator less than five are q=3/4. Resolve it by the following direct singleton argument.

**The q=3/4 exception.** Here R=Z[1/4], M=3, and every base b=1 or b=1-q^k is 1 modulo qR=3R. Choose a positive-mass base b. Then b+1 has residue 2 and is a positive-mass atom, by the T_0 singleton equation. Its smaller scaled parents q^i(b+1) for i>=1 have residue 0 and are less than 3-q=9/4, so all are absent. Larger scaled parents q^(-i)(b+1) are outside R. Thus the image y=1+q(b+1) receives only the strictly positive E_1 contribution from b+1; y has residue 1. Its translate x=y+1=2+q(b+1) has residue 2, hence also positive mass, and x is in [47/16,7/2].

To isolate this x as a parent of 1+q^J x, larger scaled parents are again outside R. For i>=2, q^i x<= (9/16)(7/2)=63/32<9/4 and has residue zero, so absent. For i=1, qx=2+z where z=1/16+(9/16)b lies in [13/64,5/8]. Since qx has residue 0 and qx-1 has residue 2, the T_0 singleton equation twice would force positive mass at z in (0,1). This requires z=1-q^ell for an integer ell>=1. If b=1-q^k, then

    q^ell = 3/8+(9/16)q^k.

If b=1 the same equation has the last term zero. The right side has 3-adic valuation exactly one (the first term has valuation one and the other term at least three, or is zero), so ell=1. But the right side is at most 3/8+(9/16)(3/4)=51/64, and equality to q=3/4 in the finite k case would require q^k=2/3, impossible by 3-adic valuation. In the b=1 case it is 3/8, not 3/4. Therefore qx is absent as well. (The bound 51/64 is not needed for this valuation argument.)

The exact last row gives some negative E_J(x). The singleton equation at 1+q^J x has no other parents, a contradiction. This completes the entire claimed rational band, including 3/4. Section 8 supplies the missing endpoint 2/3. The interval (49/50,1) is covered only sufficiently near 1 by the existential theorem in section 4, not necessarily throughout. Independent review pending. No new original count.

## 8. The endpoint 2/3 by iterated isolated E_1 transitions

For q=2/3 the residue ring has M=2. Fix any positive-mass base b in {1} union {1-q^k:k>=1}. Define

    x_0=b, x_(n+1)=1+q x_n,
    x_n=3-q^n(3-b).

All x_n belong to R and have residue 1. We show that each is a positive-mass atom, with no possible competing scaled parents in any of the affine singleton equations using x_n as parent.

For j>=2, q^j x_n < q^2*3=4/3=M-q and q^j x_n has residue 0, so no mass there. For j=1, q x_n<2 and has residue 0. If it is at most 1, it cannot be a positive-mass base because all bases have residue 1. If q x_n>1, the T_0 singleton equation would force positive mass at

    q x_n - 1 = 1-q^(n+1)(3-b) in (0,1).

That would require 3-b=q^(ell-n-1) for an integer ell>=1. But 3-b=2 (b=1), or 3-b=2+(2/3)^k in (2,8/3] (finite k>=1). The only integer power of 2/3 in [2,8/3] is (3/2)^2=9/4. It does not equal 2, and equality in the other case would require (2/3)^k=1/4, impossible. Hence q x_n is absent. Scales q^(-j)x_n, j>=1, are outside R since x_n has nonzero residue modulo qR.

Thus, starting from the positive base, the target x_(n+1) receives only the strictly positive E_1(x_n) contribution from x_n. Every x_n has positive mass by induction, and x_n approaches 3 from below. The exact v2 checker run

    ./checkneg2 2 3 2 3 299 100 3 1 50

accepted 32 leaves, 63 visits, depth 5, max index 16 (histogram 14:4, 15:21, 16:7), certifying some negative E_J(x) throughout [299/100,3] at q=2/3. Choose n sufficiently large. The target 1+q^J x_n has no other parents by the same scaling argument, so has strictly negative mass, a contradiction.

This proves the endpoint and hence exclusion of EVERY rational q in [2/3,49/50]. No signed affine norm assumption is needed. Independent review pending.
