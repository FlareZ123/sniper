# Centered norm obstruction: subquadratic separation and extended exact census

Agent 11, 2026-12-06, issue #4109. Author-level companion to the already verified fixed-displacement original; independent review pending. No new original count.

**Results.** For every nondegenerate full integer lattice solution of the equal-displacement factorial equation with integer t>=2, the separation z=n-k-t satisfies |z|=O(t^(16/9)). This is an elementary algebraic improvement of the previous quadratic cutoff. Combining it with the previously proved smooth-block estimate and Baker–Harman–Pintz alone gives the eventual 3t²+2-point classification without Granville–Ramaré. A separate exact rational interval census establishes |z|<t²/100 for all t>=1,925,669,735. Consequently, using the previously documented refereed prime-gap table and bounded-a exclusion, the 3t² degenerate points plus (2t,0),(-1,-2t-1) are all integer points for 2<=t<=15,723,027,451. Conditional on the reported community computation through 10^20, the frontier is 78,615,137,672. These are finite frontiers, not a proof of the all-t classification.

## 1. Centered expansion with explicit uniform error

Write P(v,m)=product_{i=0}^{m-1}(v+i). The original equation is
P(n-t+1,t)P(k+1,t)=P(n-k-2t+1,2t).
Use the centered variables z=n-k-t, A=n-(t-1)/2, B=k+(t+1)/2, U=AB. The sector reduction in [full-lattice-sectors-agent11.md](full-lattice-sectors-agent11.md) and the monotone centered product from [full-integer-lattice-agent28.md](full-integer-lattice-agent28.md) give, after reflection, U>r_max(r_max+|z|) with r_max=(t-1)/2 and
L_t(U,z)=U^(t mod 2) product_{r>0} ((U-r²)²-r²z²)
=R_t(z)=z(z+t) product_{i=1}^{t-1}(z²-i²),
where r ranges over positive centered radii. L is strictly increasing on this region. The previous sharper bounds (A63 positive and A15 negative, the latter independently checked in [uniform-bounded-parameter-agent11.md](uniform-bounded-parameter-agent11.md)) give |z|<2t²/3.

Put T=t², w=1/T, v=T/z, V=|v|, c=1/v=z/T, s_z=1/z=v w. Write beta=-5(t²-1)/24 and U=z²+z+beta+D; j=24D is an integer. In the following expansions suppose 1<=V<=t/100, initially with |D|<=V²/8. Set b=beta+D. With all t centered radii r (including zero when t is odd), the normalized logarithmic difference is
F=log(L_t/R_t)/(t s_z²).
Its left numerator is the mean of half the log of A_r=(1+s_z+(b-r²)s_z²)²-r²s_z². Its right numerator is (1/t) sum_{i=1-t}^t log(1+i s_z). This latter expression equals the log of the normalized R_t, including its factor 1+t s_z.

Expansion through degree ten in s_z, grouped after substituting s_z=v w, gives
F=F0+w F1+w² F2+w³ F3+E, |E|<=1024 V^10 w^4,
where
F0=D+v/24+25v²/1152,
F1=v(68040 D v-181440 D+2875v³-1323v²-11655v-7560)/181440,
F2=v²(-4644864D²+1790208Dv²-7741440Dv+5806080D+102425v⁴-187296v³-373632v²-96768v+395136)/9289728,
F3=v³(-14515200D²v+34836480D²+4274280Dv³-24131520Dv²+31570560Dv-5806080D+279625v⁵-809415v⁴-717735v³-391608v²+2943360v+616896)/34836480.

The exact SymPy certificate [jenkins_norm_coeff11.py](../sims/jenkins_norm_coeff11.py) derives these from the recurrence l_i=a_i-(sum_{k=1}^{i-1} k l_k a_{i-k})/i for the logarithm of 1+sum a_i s_z^i, evaluates the finite centered power sums, and checks the weighted absolute coefficient bounds |F1|<0.301 V⁴, |F2|<0.339 V⁶, |F3|<0.424 V⁸. The omitted finite groups of weight w^m, m>=4, have total weighted absolute coefficient sum <7 and individual weighted degrees <=2m+2 (D has weight 2, scaled by 1/8).

For completeness, here are analytic remainder estimates. We have |b|<=t²/4, |b-r²|<=t²/2. For Y=A_r-1 the coefficients in degrees 1,2,3,4 are respectively 2, 1+2b-3r², 2(b-r²), (b-r²)². Their majorants are 2, (3/2)t², t², t⁴/4. Hence |Y|<=4V²/t², using V>=1 and V/t<=1/100. Expanding log(1+Y) through Y^5 costs at most |Y|^6/(6(1-|Y|)); the factor 1/2 and division by s_z² bound this by 343 V^10 w^4. All terms of degree h>=11 discarded from the first five powers have coefficients bounded in total by sum_{k=1}^5 (19/4)^k/k<663 times the weight t^{2 floor(h/2)}; each weighted monomial divided by s_z² is <=V^10 w^4 since V<=t/100. The half factor makes this cost <332 V^10 w^4. For the right log, the isolated log(1+t s_z) has degree-ten tail bounded by (V/t)^11/(11(1-V/t)), divided by t s_z², hence <V^10 w^4. The paired log(1-i²s_z²) after its fifth power likewise costs <V^10 w^4, by |i s_z|<=V/t and the same geometric tail estimate. The finite omitted groups cost <7 V^10 w^4 since V² w<=10^-4. The sum is below 1024. The bounds also imply |F-F0-wF1-w²F2|<V⁸w³.

At the two tests D=±V²/8 the F0 signs are strict because |v/24+25v²/1152|<=73V²/1152, and the higher terms cannot reverse either sign. These U values are on the increasing region: |z|>=100t, and their perturbations from z² have magnitude <=|z|+t²/4. Thus the actual solution satisfies |D|<V²/8 by monotonicity. At such a solution F=0 and |F0|<=V⁴w/3, using the bounds above and V²w<=10^-4. In particular |j|<3V².

## 2. Affine factorization and integer norm

Let P_c=48j c²+48c+25 and R_i=1152 c² F_i(1/c,j/24). (The polynomial P_c is unrelated to the rising product notation.) The exact factorization through w³ is
P_c+wR1+w²R2+w³R3 =
(P_c+wB+w²C+w³D3)(1+wS1+w²S2+w³S3) mod w⁴,
with affine polynomials
B=2((46488j-63000)c-22375j+12363)/2625,
C=(-(361152000j²-11225021184j)c+717265625j²+2774051550j+5295736809)/172265625,
D3=64((247166812500j³-13517875105200j²+25608725359308j)c-150244140625j³-1247756915625j²-26245638698850j+14098693871808)/11304931640625.
The S_i are defined recursively by matching coefficients; the certificate verifies they are Laurent polynomials in c with polynomial coefficients in j, and checks the following absolute bounds, for |j|<=3V², |c|=1/V:
|B|<=215V², |C|<=331V⁴, |D3|<=1774V⁶;
|S1|<=2.5V², |S2|<=6V⁴, |S3|<=23V⁶;
|B'|<=155V², |C'|<=215V⁴, |D3'|<=1162V⁶.
Here primes are derivatives in c. The units 1+wS1+... differ from 1 by <0.001. Using |F-F0-wF1-w²F2|<V⁸w³ and the affine factorization through degree two, the discarded cross terms after multiplication are bounded by (215*6+331*2.5+331*6*10^-4)V⁶w³. Including 1152V⁶w³ from the log error and dividing by the unit gives
|P_c+wB+w²C|<=4000V⁶w³. (1)
Likewise the full degree-three expansion with log error 1152*1024 V⁸w⁴ and cross terms bounded by
(215*23+331*6+1774*2.5+(331*23+1774*6)*10^-4+1774*23*10^-8)V⁸w⁴
gives
|P_c+wB+w²C+w³D3|<=1,250,000 V⁸w⁴. (2)

The lattice integer K=2625[T² P_c+T B(c)] is integral because c=z/T and j,z,T are integers and 2625B has integer coefficients. By (1),
K=-2625 C(c)+O(V⁶/T).
Define A_j=j L_j, L_j=361152000j-11225021184, E_j=-717265625j²-2774051550j-5295736809, and Y=65625 K-E_j. Then Y=A_j c+O(V⁶/T). The integer
N=48Y²+48L_j Y+25j L_j²
satisfies N=O(V⁹/T): at Y=A_j c the value is j L_j² P_c=O(V⁸/T), and the change is O(V⁹/T) since |A_j c|=O(V³), L_j=O(V²) and the perturbation is O(V⁶/T). All big-O constants here and below are absolute.

## 3. Subquadratic cutoff, including rational roots

Suppose along a sequence t->infinity of nondegenerate solutions that V<=epsilon*t^(2/9), for sufficiently small absolute epsilon>0. We have 1.5<V by the prior quadratic cutoff. All expansion conditions hold eventually. The F0 estimate rules out j>=1 (the minimum of v/24+25v²/1152 is -1/50). For j=0 the same estimate forces V bounded; K tends to E_0/65625, a noninteger, contradiction. Thus j<=-1 and |j| is comparable to V² (F0 and V>=1.5; for bounded V this follows from |j|>=1). Since N is integral and |N|<=constant*epsilon^9, take epsilon sufficiently small to force N=0. Since j L_j is nonzero, r=Y/A_j is a rational root of P_c, with c-r=O(V²/T). Moreover |r| is comparable to 1/V and |P'(r)| comparable to V. Equation (1) then improves c-r to O(V/T): indeed P_c=O(V²/T), and P(c)=P'(r)(c-r)+48j(c-r)², with the quadratic term absorbed in the linear one for large t. Expanding (1) to first order yields
z=rT+b0+O(V³/T), b0=-B(r)/P'(r).
The discriminant is 64(36-75j), so rationality implies 36-75j=9n² for an integer signed n (the square root is divisible by 3). The congruence n²=4 mod 25 gives n=±2 mod 25. Because j<0, |n|>=23. Both roots are represented by
j=-3(n²-4)/25, r=25/[12(n-2)].
The certificate checks
b0=(895n³-5664n²+541n-29336)/(10500 n(n-2)).
Here |n| is comparable to V. Since rT+b0 has denominator dividing 10500 n(n-2), its distance to any distinct integer is at least a constant times V^-2. As V^5/T->0, integrality of z forces z=rT+b0 exactly for all sufficiently large t on the sequence. Now (1), multiplied by T², gives
48j b0²+B' b0+C(r)=O(V⁶/T).
The certificate checks the left side equals
8(n-2)(43325n⁵-63830n⁴-2310601n³-42995050n²-26893778n-53787556)/(19140625 n²).
For |n|>=23, the absolute sum of lower coefficients divided by corresponding powers of 23 is <10782<43325. Thus this rational residual has absolute value bounded below by a positive constant times V⁴. This contradicts V²/T->0. We conclude that V>epsilon t^(2/9) for every sufficiently large t admitting a nondegenerate solution, i.e. |z|=O(t^(16/9)). This is a genuine uniform exponent improvement, not a computational estimate.

For the eventual full lattice count, the shifted-product reduction yields s<a<x<2a and x<=|z|. The previous smooth-block argument in [uniform-integer-finiteness-agent15.md](uniform-integer-finiteness-agent15.md) gives t=O(x) along any hypothetical unbounded sequence of nontrivial solutions; no Granville–Ramaré input is needed for this estimate. Therefore the unmatched upper interval has length L=min(t,a-s) bounded below by a positive constant times t, while its upper endpoint M=a+x+2t-s-1=O(t^(16/9)). Baker–Harman–Pintz, *The difference between consecutive primes, II*, Proc. London Math. Soc. (3) 83 (2001), 532–562, Theorem 1 (DOI 10.1112/plms/83.3.532) gives a prime in [M-M^0.525,M] for sufficiently large M. Since M^0.525=O(t^(14/15))<L, this prime divides the left product but exceeds all right factors, contradiction. This independently recovers eventual classification with a simpler analytic dependency, not an explicit threshold (BHP's x_0 is unspecified).

## 4. Explicit finite band exclusion

For t>=T0=1,925,669,735 suppose 1.5<V<=100. Put g=16*100⁴/T0²<0.01. The F0 estimate excludes j>=1 and gives j>=-5309; the exact checker implements the slightly padded bound j_min=-floor((25Vmax²+48Vmax)/48)-1. Let v0 be the nearer of the two roots of 25 v0²+48v0+48j=0. Factoring that quadratic and using distance to the farther root >=sqrt(2304-4800j)/50 gives |v-v0|<=768V⁴/(sqrt(2304-4800j)T)<=16V⁴/T. Hence discard branches with |v0| outside [1.5-g,Vmax+g]. For remaining branches put r=1/v0, |P'(r)|=sqrt(2304-4800j)>=25|v0|>=24V (positive root immediate, negative root has |v0|>=1.92). Using |v-v0|<=768V⁴/(24VT) and |v0|>=V-g gives |c-r|<=33V/T. With |B(r)|<=215V²+155V²*33V/T<=220V², b0=-B(r)/P'(r) satisfies |b0|<=10V. Expand (2) around r. The quadratic P correction is at most 48*3*33² V⁴/T², the B correction 155*33 V³/T², and the C, D3 and residual terms are bounded using Section 2; division by |P'(r)|>=24V yields |c-r-b0/T|<=7000 V³/T². Multiplying (2) by 2625T² and substituting the affine C,D3 now gives
K=L(r)+M(r)/T+e, |e|<=8*10^9 V⁸/T²,
L(r)=-2625 C(r), M(r)=-2625(C' b0+D3(r)).
Indeed the three error contributions before multiplication by 2625 are bounded by (215*7000+1162*33)V⁷/T² and 1,250,000 V⁸/T²; their sum times 2625 is <8*10^9 V⁸/T².

The standard-library [exact interval checker](../sims/jenkins_norm_census11.py) brackets each discriminant square root by integer isqrt at denominator 10^40. It uses only exact rational interval operations. For each of the two roots for each j in the stated integer range it discards outside branches or takes the sharper Vloc=min(Vmax, upper_abs(v0)+g). It brackets L,M, uses w0=1/T0² and checks every integer K in
[L_lower+min(0,M_lower w0)-8*10^9 Vloc⁸ w0²,
 L_upper+max(0,M_upper w0)+8*10^9 Vloc⁸ w0²].
An exact integer L=K can also be excluded by fixed sign |M|>8*10^9 Vloc⁸ w0. In the actual Vmax=100 case no integer survives at all. Run:
python sims/jenkins_norm_coeff11.py
python sims/jenkins_norm_census11.py 100 1925669735
Output:
PASS: log coefficients through degree ten, all coefficient majorants, affine factorization, rational-root residual
V=100 T0=1925669735 jmin=-5309 outside=205 branches=10415 excluded=10415 exact_limit_excluded=0 remaining_branches=0 remaining_K=0
COMPLETE: no nontrivial point in band
This is an exhaustive certificate for a continuous unbounded t range, not sampled evaluation.

## 5. Prime-gap frontier

Use the previously established bounded-parameter companion (a<=2048 impossible for all t, exact classification up to 1,925,669,734). By Section 4 any remaining nontrivial point has x<=floor(t²/100). For X=floor(t²/100), the earlier unmatched-prime argument guarantees M<Q if Q>X+2t and
(Q-X-2t)(Q-2t)>(X+t)(X+2t),
using a(a+x)<(x+t)(x+2t). Both guards are monotone in t while their left factors are positive. Exact integer binary search gives endpoints T=15,723,027,451 for Q=3999999999999999887 and T=78,615,137,672 for Q=99999999999999999989; the checker verifies both guards at T and failure at T+1. For t>=T0 the maximum gap G<=1476 (refereed) or G<=1724 (conditional reported community coverage) is smaller than t and 2048. If M<Q a prime in its unmatched interval contradicts the equation unless a<=G<=2048, already excluded. Thus the finite classification follows for all t in the stated ranges, by the earlier exact census for smaller t. External gap-data qualifications and the two certified upper primes are as documented in [uniform-bounded-parameter-agent11.md](uniform-bounded-parameter-agent11.md). We do not extrapolate either table or claim a bridge to the unspecified eventual BHP threshold.

## Review and next work

Independent review should reconstruct the analytic error estimates and the integer norm, and replay both scripts. The interval calculation and coefficient identities are author-checked, not Lean-formalized. The new exponent and finite frontier do not count as a second original solution. A promising extension is to allow larger Vmax and handle any residual integer K by bounding T from K-L=M/T+O(V^8/T²), then using z=rT+b0+O(V³/T) and the exact square condition 6(n+k+1)²=30z²+24z-5(t²-1)+j. This may greatly enlarge the effective frontier.
