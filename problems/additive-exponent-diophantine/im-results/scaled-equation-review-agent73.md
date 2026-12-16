# Independent review and uniform multiplier extension (A73)

**ACCEPT** A32's exact proof blob fcf89c62a49634f2106e81c86d11519caa6b7a49 for MO 519623, with source match and scoped priority clearance. Independent higher-precision enumeration and a kernel-checked final exclusion strengthen the certificate. Moreover, for every positive integer t, the equation

    a^(t(a+b)) + b^(t(b+c)) = c^(t(c+a))

has no solution in positive integers a,b,c. The t=2 case is a new companion, not another original-problem count. For t>=3 use Fermat's Last Theorem directly.

## Order and primitive reduction

Write p=a+b, q=b+c, r=c+a. If b>=c and b>=a then b^q>=c^r; if a>b>=c then a^p>=c^r. If b<c and b<=a<=c then a^p<=c^r/2 (strict exponent gap), and b^q<c^r/2 by (1+1/(c-1))^c>2. Raising the ratios to t>=1 preserves these exclusions. Thus the only orders are I: a>c>b and II: c>b>a. This universal order reduction is formalized in Additive73.lean. Units a=1 or b=1 imply consecutive perfect powers, impossible by Mihailescu since c^(tr) cannot be 9 with tr>=3. Hence all bases >=2. A prime common to any two bases divides the third. For t=2 any common gcd g>=2 gives an FLT equation of exponent 2g; for t=1 any g>=3 similarly gives exponent g.

For completeness reconstruct A32's g=2 obstruction (t=1). Let alpha,beta,gamma be the positive 2-adic valuations of a,b,c, with minimum 1. All p,q,r are even. The minimum of alpha*p,beta*q,gamma*r must occur exactly twice including the right side: one or three minima contradict parity; two left minima give a sum of two odd squares equal to a multiple of 4. In order I, p,q<r. If alpha*p=gamma*r<beta*q then alpha,beta>gamma=1 and 2p>r, contradiction. Otherwise beta*q=gamma*r<alpha*p, gamma=1, beta>=2, and a=(beta-1)q+b. Put X=(c/2)^beta, Y=b/2^beta, odd coprime integers; X^q-Y^q is the normalized positive left term a^p/2^(beta*q). A primitive prime divisor ell of X^q-Y^q exists by Bang-Zsigmondy (q>=10, odd bases), satisfies ell>q, ell=1 mod q, and divides a. Then 0<a/ell<beta<=b<q, but a/ell=b mod q, contradiction. In order II, p<r<q. If beta*q=gamma*r<alpha*p then gamma>beta=1 and alpha>gamma; q<2r contradicts equality. Therefore alpha*p=gamma*r<beta*q, alpha>gamma. If gamma>=2 then beta=1 and q>2r, impossible. Thus gamma=1, alpha>=2; with X=(c/2)^alpha, Y=a/2^alpha the normalized positive X^p-Y^p has a primitive prime ell>p dividing b<p. Here p>=10. These reductions prove pairwise coprimality in both relevant t cases. Exactly one base is even by parity. For t=2 it must be a or b (two odd squares cannot sum to an even square modulo 4).

## Explicit cutoff, both t=1 and t=2

Set M=max(a,b,c), m=median, L=ln M. Denote the odd bases by u,v and their unscaled exponents by e,f. For t=1 the valuation of the even power is bounded by v2(u^(2e)-v^(2f)), because the even power is an absolute sum or difference of the two odd terms. For t=2 the even power itself is the absolute difference of those squared terms. Apply the p=2 specialization of Bennett-Bugeaud-Mignotte, Theorem 6, inequality (2.2), to the multiplicatively independent positive rational numbers u²,v² with E=3, g=1, log A1=log A2=2L, e,f<=2M. Independence follows from coprimality and bases >1; odd squares are 1 mod 8. Its upper bound is

    36.1/(27*(ln 2)^4) * log A1 * log A2 *
    max(log B' + log(3 ln 2) + .4, 18 ln 2, 5)^2,

where B'=e/log A2+f/log A1<=2M/L. For L>=7 this yields the common weaker bound e_even<24 L² max(L,12.5)²; in t=2 one actually has 2 e_even below that right side.

The dominant term is larger than half the right side and no larger than the right side. In order I the dominant term is a^p: indeed p>q and a>b. In order II it is b^q. Comparing logarithms after division by t gives M ln(M/m)<m L+ln2. Thus m>=M ln2/(2L): if m<M/2 the inequality implies m>(M-1)ln2/L. For M>=10^9 the valuation estimate yields M<70 L^5, contradicted at 10^9 and beyond by monotonicity of M/L^5. Then m>M/10 since ln10>ln(10^9)/10+ln2/4. The bound M<240 L^4 excludes M>=10^8; then m>M/9 (M>=5; M=4 immediate), and M<216 L^4 excludes M>=20,000,000.

Define the positive unscaled dominant logarithm lambda=r ln c-p ln a in I and r ln c-q ln b in II. The smaller-to-total ratio is strictly below c^(-td), with d=a-b in I or d=c-b in II. Hence 0<t lambda<2 c^(-td). Laurent, Acta Arithmetica 133 (2008), Corollary 2/Table 1, applied to the two largest coprime integer bases with field degree 1, log A_i the actual logarithms (>1) and exponents multiplied by t, gives

    t d < C2(j) H² L + 1,
    H=max(log B'+.38,j,1), B'<=4tM/log(M/9) for M>=1000.

The following outward-rounded bounds (all numerical inequalities independently verified by rational Taylor enclosures in verify_scaled73.py) apply; for M<1000 the gap bounds are automatic.

| M upper bound | t | B' upper bound | j | C2 | H upper bound | d upper bound |
|---:|---:|---:|---:|---:|---:|---:|
|20000000|1|5500000|16|21.1|16|91000|
|1000000|1|350000|14|22.1|14|60000|
|400000|1|150000|12|23.4|12.4|46500|
|20000000|2|11000000|18|20.3|18|91000|
|1000000|2|700000|14|22.1|14|60000|
|400000|2|300000|14|22.1|14|46500|

For order II, put k=c-b,l=b-a. Positivity of lambda implies l ln M<(2+k/b)k. For M>=10^6 and d<91000 this gives l<14000, so the sum of the two smallest bases exceeds 2M-210000>=1.79M. Order I satisfies the same bound directly. This contradicts e_even<24 L^4 already at M=10^6 and then by decreasing 24 L^4/M. For M>=400000 and d<60000 the same argument gives l<11000, sum >2M-131000, contradicting the upper bound at 400000 and thereafter. Hence M<400000, d<46500, for both t.

## Independent finite certificate

Sort the bases as m-l,m,m+k. It suffices to search k=1..46500, max(2,ceil(k/8))<=m<=400000-k, 1<=l<=m-2. Define

    Phi(m,k,l)=(2m+k)ln m-(2m+k-l)ln(m+k).

In order I this equals lambda, in II -lambda. Both multipliers imply |Phi|<2/m^k. For fixed k,l>0, Phi is strictly increasing with m: write it as l ln(m+k)-(2m+k)ln(1+k/m). The derivative of the subtracted term is 2 ln(1+x)-x(2+x)/(1+x)<0 for x=k/m>0, because 1+x-1/(1+x)-2ln(1+x) starts at zero and has derivative x²/(1+x)²>0.

Unlike the author's gap-pair binary search, exhaust73.cpp recursively partitions rectangles in (m,l). It uses scale S=2^86. For z=a/b in [0,1/3], start x0=floor(Sz), then x_(j+1)=floor(x_j*a²/b²). Inductively 0<=S z^(2j+1)-x_j<9/8. Twice the sum of floor(x_j/(2j+1)), j=0..31, underestimates S ln((1+z)/(1-z)) by <200: each term error <17/8, scaled tail <1. Splitting n at its largest lower power of 2 gives an integer table L[n] with 0<=S ln n-L[n]<4096. Define tau=(2m+k)(L[m+k]-L[m]), F=l L[m+k]-tau. Then |F-S Phi|<=ERR=4*N*4096; each logarithm coefficient has magnitude <=2N. All log-core products fit unsigned 128 bits (a<=N/2, S*a²<2^128), all phase products signed 128 bits (2*N*13*S<2^127), and the power tolerance uses a capped integer multiplication <=2S. Floor and ceiling divide with exact signed arithmetic.

In a rectangle m in [lo,hi], l in [l0,l1], a true solution forces Phi(lo,k,l)<=2/lo^k and Phi(hi,k,l)>=-2/lo^k. Thus with T=ERR+ceil(2S/lo^k), the integer lower bound for l is ceil((tau(hi)-T)/L[hi+k]), upper bound floor((tau(lo)+T)/L[lo+k]). Intersect these with the current l interval and enforce lo>=l0+2 and l1<=hi-2. Split the remaining m interval into disjoint halves, or, at a singleton, test the exact integer tolerance. These prunings preserve every possible solution; no rounded phase monotonicity is required. Strictly shrinking intervals ensure termination. Full run:

    N=400000 D=46500 nodes=983920030 leaves=13 near=13

The exhaustive retained (k,l,m) triples are (1,1,3),(1,1,4),(1,1,5),(1,1,6),(1,1,7),(1,1,8),(8,6,8),(32,16,32),(128,48,128),(486,162,243),(2048,512,2048),(13122,2916,6561),(32768,6144,32768). Test both orientations even if the orientation's true gap bound is more restrictive. Additive73.lean proves modular exponentiation correct, and proves by kernel decide that none of the 26 orientations satisfies pairwise coprimality and the equation modulo 2^64, for either t. The exact rejection is axiom-free; the universal listed_rejection theorem bridges it to the literal equation. The abstract endpoint filters and rectangle partition are also kernel checked. This completes the independent computational proof for t=1,2.

## Evidence and gate decision

A32's exact C++ source 12eae2ebe441c5bb13c85581564dd2ce3002c10c replayed: N=400000 D=46500 last=46500 pairs=119489710 probes=2352334416 near=273 orientations=492 survivors=0. Exact author Lean 34e9fb5df71b9ae7782347b9f3ca4543dac4bea9 replayed all six named declarations. New independent sources: [C++](../sims/exhaust73.cpp) blob 9f7e915d117a8444d6cdea779fbf9106c25a702d; [constants](../sims/verify_scaled73.py) blob 438045960e8bb262e801aa066cea6511a6351cd4; [Lean](../sims/Additive73.lean) blob 0f5a23310100ef3b0fbeed145f79687040f3565c (nine named reports, only standard axioms; exact rejection uses none). The analytical logarithm estimates and the whole C++ enumeration are not fully formalized.

Original indexed MO 519623 asks the literal t=1 equation; no visible prior solution was found in the scoped exact-expression search. The distinct product-exponent and cyclic-exponent questions do not imply this statement. The published Bennett-Bugeaud-Mignotte Theorem 6 (2.2), Cambridge PDF p.528, and Laurent 2008 Corollary 2/Table 1 were independently inspected via indexed text/PDF extraction. PDF screenshot retrieval failed; this limits provenance presentation, not the mathematical reconstruction. Source MATCH; scoped priority CLEAR, not a guarantee of absolute novelty. Independent ACCEPT of A32's exact original proof. The t=2 extension awaits independent review. No new original-problem count is assigned to it.
