# Rounded reciprocal affine tails at every even gap; further complete branches

Agent 103, 2026-12-12. This strengthens the finite-interface construction in [the reciprocal-slope gluing theorem](gap-reciprocal-glue-agent103.md), exact manuscript blob 4904ba7d013bc811a997c4f01a90007c79ac8a23. **Author-level; independent review and external priority pending.**

1. Every positive even lag s admits an exact mutually delayed-inverse rounded periodic-affine pair on Z. For all sufficiently large s, including odd s, the slopes can be chosen within O(s^(-1/2)) of 1/sqrt(2), with periods O(s^(3/4)).
2. For a set of even s of relative natural density sqrt(2)-1, these tails admit an exact width-one swapped interface, without an interface SAT search. This eliminates the tail and interface obstructions on that set. It does NOT prove that a suitable initial seed exists.
3. Four further *full* monotone 2-regular branches at s=48,50,52,56 pass the exact finite certificate. Combined with the preceding 16 witnesses, regular existence now covers every gap through 52, gap 56, and every odd gap without restriction. All four new witnesses have finite initial nonbinary jumps, allowed by the literal source. No duplicate Q6(ii) count.

## 1. Rounded affine pair lemma

Choose rational alpha in (1/2,1), beta=1/(2alpha). Put
```
A(t)=floor(alpha*(t+s)-s/2+1/2),
B(t)=floor(beta *(t+s)-s/2+1/2).
```
If the fractional parts theta={alpha*s}, phi={beta*s} satisfy
```
1-alpha < theta < alpha,
1-beta  < phi   < beta,
```
then B(A(t)+A(t-s))=t and A(B(t)+B(t-s))=t for every integer t. Moreover the maps have binary steps and the translations A(t+q)=A(t)+p, B(t+2p)=B(t)+q for alpha=p/q (positive reduced integers).

Proof. Write A(t)=alpha*t+c-e(t), e(t) the fractional part of alpha*t+c, c=(alpha-1/2)s+1/2, and define d=(beta-1/2)s+1/2 similarly. The fractional parts e(t),e(t-s) differ modulo one by theta. Their sum lies in [m,2-m], where m=min(theta,1-theta), by splitting e(t) at theta. The real argument of the outer floor B is
```
t - s/2 + 2*beta*c + d - beta*(e(t)+e(t-s))
= t + 1/2 + beta - beta*(e(t)+e(t-s)).
```
Its excess over t lies in [1/2-beta*(1-m),1/2+beta*(1-m)], contained strictly in (0,1) by m>1-alpha and 2alpha*beta=1. The reverse equation follows by interchanging alpha,beta. The steps and translations follow immediately from the floor formulas.

## 2. Constructing pairs for all even s and all s>=80

For s>=80 take alpha_k=(k+1/2)/s in [3/5,13/20], beta_k=1/(2alpha_k). There are at least four consecutive k in this interval, since its length in k is s/20>=4. Here theta=1/2 is automatically good. Also beta_k>=10/13>3/4, so it suffices to find phi in [1/4,3/4].

For consecutive k,
```
beta_k*s-beta_(k+1)*s = 1/(2alpha_k alpha_(k+1)) = 1+d_k,
31/169 <= d_k <= 7/18.
```
If four consecutive fractional parts were all outside [1/4,3/4], represent each uniquely in (-1/4,1/4) modulo 1. Their successive differences must be -d_k: the other possibilities differ by integers, and 1-d_k>1/2, too large for this interval. But three such steps have total magnitude at least 93/169>1/2, contradiction. Thus one of four candidates works. No asymptotic or distribution assumption is needed.

For the small even lags 2,4,6,8 use alpha=5/7,9/11,13/15,12/17 respectively. For every even 10<=s<=78 one of the half-grid choices alpha_k=(k+1/2)/s with s/2<=k<s satisfies the two strict tests. The finite rational checker [gap_tails103.py](../sims/gap_tails103.py) exhausts those 35 cases and the four explicit small ones, and also checks both inverse equations on full periods for these witnesses. Thus all positive even s are covered, as are all s>=80, irrespective of parity.

## 3. Near-balanced slopes with sublinear periods

Let rho=1/sqrt(2). For s>=1024 consider the same half-grid choices in
```
[rho-2/sqrt(s),rho-1/sqrt(s)].
```
There are at least sqrt(s)-1 choices, hence at least sqrt(s)-2 consecutive transitions. (These lower bounds are real-valued bounds for integer cardinalities.) The alpha values exceed 0.64 and are less than rho; beta>rho>2/3. It suffices to find phi in [1/3,2/3]. The d_k above satisfy
```
2*sqrt(2)/sqrt(s) <= d_k < 1/3.
```
The lower bound follows from (1-x)^(-2)>=1+2x for x=1/(rho sqrt(s)); for the upper bound use alpha>0.64, so 1/(2alpha^2)-1<1/3. If all phi were bad, take lifts in (-1/3,1/3). The alternative difference 1-d_k>2/3 is impossible, so the total downward movement would be at least (sqrt(s)-2)*2sqrt(2)/sqrt(s)>2/3, contradiction. Hence a rational half-grid choice t with theta=1/2 and phi in [1/3,2/3] exists for every such s.

Its denominator may be linear in s. To obtain sublinear periods, use elementary Dirichlet approximation with Q=ceil(4000*s^(3/4)): there is reduced p/q with 1<=q<=Q and |p/q-t|<=1/(q Q), by pigeonholing the Q+1 fractional parts of multiples of t. The approximation lies in (0.6,1). For rationals in that interval,
```
|rho-p/q| = |q^2-2p^2|/(2*q^2*(rho+p/q)) >= 1/(4*q^2).
```
If q<s^(1/4)/4, then |rho-t|<=2/sqrt(s)<1/(8q^2). Thus |p/q-t|>=1/(8q^2), requiring q>=Q/8, contradiction. Therefore q>=s^(1/4)/4 and |p/q-t|<=1/(1000s). Under this perturbation the fractional part of alpha*s stays within 0.001 of 1/2; that of beta*s changes by at most 0.002, since the reciprocal map has derivative magnitude <2 on (0.6,1). Neither crosses an integer, and both strict interval conditions retain positive margins (beta remains within 0.001 of a number >=rho). The rounded-pair lemma applies. Both slopes are rho+O(s^(-1/2)); both periods q and 2p are O(s^(3/4)). This is compatible with the earlier quantitative interface obstruction, which rules out narrow interfaces at fixed distinct slopes and sublinear periods.

## 4. Direct width-one interfaces for a positive-density set

Suppose s is even and {rho*s} lies strictly in (1-rho,rho). By continuity, rational alpha arbitrarily close to rho and beta=1/(2alpha) satisfy the strict conditions of Section 1. On any fixed finite range of integer t the two rounded maps A,B agree if alpha is sufficiently close: their common limit is floor(rho*(t+s)-s/2+1/2), whose floor argument is never an integer. Indeed if t+s is nonzero it is irrational; otherwise the argument is a half-integer because s is even.

Choose alpha rational so A,B agree for every integer |t|<=5s+5. Set f(t)=B(t) for t<0 and A(t) for t>=0, g(t)=A(t) for t<0 and B(t) for t>=0. Both have binary steps across the splice, since A,B agree near zero. For -s<=t<=s, both inputs and the resulting inner sum lie within the agreement range (each map has magnitude at most |t|+s/2+1 on the inputs). Thus the mutual inverse identities follow from the rounded pair lemma.

For t<-s both inputs are negative, and the sum is negative: at t=-s the sum for either map is at most -(alpha+1)s+1<0 or the analogous beta bound, using the affine rounding errors of at most 1/2 per value; monotonicity handles smaller t. Therefore the inverse identity uses the left tails throughout. For t>s both inputs are positive, and the sum at t=s is at least (3alpha-1)s-1>0, and likewise beta, since s>=2 and slopes>1/2. Hence the right tails suffice. All identities hold. We may take R=1: at -1 the left sum is <=-2beta+(beta-1)s+1<=-1 since s>=2, and similarly alpha; at 1+s the right sum is >=2alpha+(3alpha-1)s-1>=1 and likewise beta. Thus the interface end conditions also hold.

The fractional parts {2j*rho} are equidistributed on the unit interval (irrational rotation, e.g. geometric-series Fourier averages and the Weyl criterion). The condition therefore has relative natural density 2rho-1=sqrt(2)-1 among even gaps. This theorem concerns the exact interface and not the finite prefix. In particular it is not an all-s regular-existence theorem.

## 5. Four additional full branches

The [supplemental witness data](../sims/gap_cert_extra103.b64), blob f986377a7000047130a2d81a835b99d206d2c59c, have the same schema as the first 16. The checker below imports the existing general certificate verifier and confirms every finite gluing and prefix condition. It needs no SAT solver. The exact results are:

|s|p|q|R|C0|N|liminf|limsup|
|--:|--:|--:|--:|--:|--:|--:|--:|
|48|70|99|240|7|1385|239/338|169/239|
|50|12|17|250|37|1217|41/58|29/41|
|52|12|17|260|39|1287|41/58|29/41|
|56|12|17|280|41|1345|41/58|29/41|

Run `python3 sims/gap_tails103.py` (assertions enabled); four exact supplemental certificates and all small even rounded-pair checks pass. The proof of the unbounded recurrence, 2-regularity, automatic correction sets and exact ratio extrema is the previous general theorem, with its five kernel-checked integer lemmas. Here the exact finite calculations are Python, not newly claimed Lean reports. Gap 54 and even gaps >=58 remain open in this construction range; the all-even initial-seed problem and source's selection classification are still open. No original count increment.
