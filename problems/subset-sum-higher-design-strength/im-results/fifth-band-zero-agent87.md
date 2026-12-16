# Fifth-band zero-active exclusion and completion for p ≥ 7 (A87)

2026-12-13. Author-level theorem, with exact finite remainder and supporting Lean arithmetic. Independent mathematical review and scoped priority assessment pending; no additional original-problem count.

**Theorem.** Let G be a finite abelian group of mixed-prime odd order, p its largest prime divisor, p≥7. Delete distinct points 0,b, prescribe t, and take 5p<k≤6p, 2k≤|G|−3. The singleton incidences of k-subsets of G minus {0,b} with sum t are nonconstant, even without positivity.

This finishes the p≥7 fifth band by combining the pinned [rank reduction](fifth-band-rank-agent87.md) (bb8bfe9176bcffa77d7942a74bf95a62f6785af6), [deep/zero-complement reduction](fifth-band-deep-agent87.md) (06e12e6d1723ccb9aafdf0f545f0ba0acbc88686), and [prime-active nonzero-data exclusion](fifth-band-primitive-agent87.md) (1c9966b5cdf30cfb43f02163c42db1ed1fb6883e). They leave precisely G=A×H, A=F_p^R with R=1 or 2, b_A=t_A=0, b_H≠0. We prove that remaining branch here. The largest-prime-five case is separate. This manuscript uses A69's independently reviewed order-three obstruction, A70's order-five leading signals and comparator, A131's exact higher-order quotient identity, and the A22/A67 prime-direction theorems specified below.

## 1. Scalar identity and singular vector

Write N=|A|, g=N/p, h=|H|, m=gh, n=pm, k=5p+r (1≤r≤p), B=<b_H>, D=ord(b_H). Define
```
U(z)=sum_(1≤i≤z, p not dividing i) (z-i+1),
C=U(r), B_j=U(jp+r), T0=U(k).
F=B_4-(m-1)B_3/2+(m-1)(m-2)B_2/6
  -(m-1)(m-2)(m-3)B_1/24+(m-1)(m-2)(m-3)(m-4)C/120.
```
In particular U(jp+r)=C+(p-1)(pj²/2+j(r+1)), and B_3≤9B_2/4. Put u0=floor(k/p) (5 or 6). For w in H, let S(w) count raw pairs i≥1,j≥0, i+j≤k, p not dividing i, satisfying iw+jb_H=t_H.

The signed forced incidence expansion is
```
F_inc(v,w)=1/n sum_chi sum_s (-1)^s C(n/Q,s)
                    sum_(i≥1,j≥0,i+j≤k-sQ) chi(i(v,w)+jb-t),
Q=ord chi.
```
(The signed incidence is (-1)^(k-1) times the ordinary incidence.) As in the preceding deep theorem, comparing v=0 with v≠0 at a complete w gives exactly
```
S(w)=g[F+E_3(w)/3+E_5(w)/5].                           (1)
```
The order-three term, if present, is E_3=3M_3-B_2 with M_3 the unit-i triangle of size 2p+r modulo 3H. The order-five term, if present, is E_5=f M_5-C, f=|H[5]|, M_5 the unit-i triangle of size r modulo 5H. This follows by summing the p and mixed qp characters: the difference of the active character sums at zero and nonzero is N, and the complementary character sums of exact prime order q are |H[q]| times the quotient congruence indicator minus one. The order-three quotient has dimension one by A69. Thus |E_3|≤2B_2, |E_5|≤hC. There are no other positive mixed layers because k≤6p and p≥7.

For any fixed nonzero v in A, every (v,w) is allowed, and its raw vector on H is
```
Q(w)=sum_(1≤s≤u0) #{0≤j≤k-sp : spw+jb_H=t_H}.          (2)
```
Uniformity makes the signed incidence constant on the entire H. Pure A contributions are constant in w; positive mixed contributions have complementary Fourier support only of order three or five.

## 2. Bound the deleted-direction order

We first show D<k for all p≥7. Choose a character eta of H of maximal order, taking a primitive Dth-root value on b_H, with eta(b_H)=exp(2 pi i p/D). Such a character exists by the primary-coordinate construction in the [independent order-three review](mixed-three-review-agent70.md), section 2: in each primary part simultaneously choose a maximal-order character and a primitive value on the direction, then choose a unit power giving the prescribed Dth root (units lift from D to the exponent). In particular eta is nontrivial on every primary socle H[q].

If D≥k, its order is at least k, so no positive pure-H layer can contribute to its coefficient (order exactly k also gives an empty triangle). Positive mixed layers cannot contribute either. Hence the coefficient of (2) must vanish. Every nonunit row s, gcd(s,|H|)>1, vanishes by kernel cancellation. For a unit s the Fourier coefficient is a geometric progression of length k-sp+1 with ratio eta(b_H)^(1/(sp)), up to phase and conjugation. In particular the s=1 modulus is
```
|sin(pi(k-p+1)/D)| / sin(pi/D).
```
Both k-p+1 and D-(k-p+1) are at least p-1. Thus the modulus exceeds 9 for p≥11,D≥56, and exceeds 5.7 for p=7,D≥36, by sin x≥x-x³/6 and sin x≤x (using 10 or 6 as the lower argument multiplier). For the unit rows s=2,3,4,5, the denominator sine is at least sin(pi/s)-pi/(sD): the modular inverse a satisfies sa=1+jD, where j is coprime to s. The lower bounds are respectively 9/10,3/4,2/3,1/2. If present, row 6 has length one. Thus other moduli sum to less than 10/9+4/3+3/2+2+1<7. For p=7 the only complementary primes are 3,5. If 3 is present rows 3,6 vanish; otherwise 5 is present and row 5 vanishes. In either case the other moduli sum to less than 5. This contradicts zero coefficient, proving D<k.

## 3. Force fifth-primary alignment, even when three divides the order

By A69's [order-three theorem](mixed-three-singletons-agent69.md) (478816f9ae54f2ecf254e424f3e7d8d610b30ca7), if 3|h, the 3-primary is cyclic generated by the direction, k=2 mod 3 and t_H=b_H mod 3H.

We need an analogous fifth-primary necessity for the unbounded tail. When 5|h but 3 does not divide h, it is exactly A70's [least-prime-five scalar exclusion](prime-scalar-exclusion-agent70.md) (c935559f1bbb50422f8e0b073f5c6cc09dd69300) and the [order-five leading theorem](orderfive-singletons-agent70.md). Suppose both 3 and 5 divide h. Put M=n/5≥3p, L=floor(k/5), u=k mod 5 and A0,B0,D0=binom(M-3,L),binom(M-3,L-1),binom(M-3,L-2). The leading all-layer order-five scalar when both phases are trivial is, up to sign,
```
14B0-6D0, A0-16B0+3D0, -3A0+16B0-D0,
6A0-14B0, -10A0+10B0
```
for u=0,1,2,3,4. These local coefficient formulas from A70 depend only on order five, not on the least prime of the group. For u=0,3,4 the scalar is nonzero (D0<B0 and M odd). For u=1,2 zero would require respectively, with v=k+1,
```
n²-18nv+21n+20v²-30=0,
3n²-22nv+21n+20v²-30=0.
```
In this band neither equation is possible: m=n/p is an odd multiple of 15, and x=v/p lies in (5,43/7]. Divide by p². Each quadratic is decreasing in x on this interval. In the first case, for 15≤m≤75 the upper bound m²-87m+500 is negative (convex, negative at both endpoints), while for m≥105 the lower bound m²-(774/7)m+20(43/7)²-1 is positive (positive at 105 and increasing). These ranges exhaust odd multiples of 15. In the second case m=15 gives upper bound 3*15²-110*15+500+3*15<0, and m≥45 gives positive lower bound 3m²-(946/7)m+20(43/7)²-1. The endpoint margins are kernel checked. The discarded constant -30/p² is greater than -1. Thus every scalar signal has magnitude ≥B0/[L(M-1-L)] after clearing the two binomial ratios. For other phase pairs the same leading coefficient table and five-point variance identity in A70 give a conjugate of magnitude ≥B0/2, except the primitive centered resonance u=4, eta(b)≠1, eta(t)=eta(b)^2.

For completeness the higher-order error bound allowing three is as follows. Every higher order supporting an order-five test is ≥15, as is the maximal exponent comparator. By the general [order-three review](mixed-three-review-agent70.md), the periodized summand with remaining size z has magnitude ≤min(Q,z+1) binom(n/Q-2,floor(z/Q)) (or z+1 if n/Q=1). All such binomials are ≤U1=binom(floor(M/3),floor(L/3)) by increasing-half monotonicity and the reduced size. There are fewer than n supporting characters, one index per character after periodization; the doubled comparator has bound k(k+1)U1. Therefore uniformity requires leading signal ≤J=(5M+k)kU1<n²U1. The comparator follows from the two hole spikes c0+c1 eta(b), choosing a maximal-order character with phase of b between pi/3 and 2pi/3. No least-prime-five restriction is used.

For p≥19, Vandermonde gives
```
B0/U1 ≥ binom(M-3-floor(M/3), L-1-floor(L/3))
      ≥ binom(31,12)(M/51)^12 > 25M^4/4.
```
Indeed both indices are at least twelve (L≥19, 2L≤M-1), M≥57, and each of the twelve numerator factors is at least its value at M=51 times M/51. The last inequality follows from 4 binom(31,12)>25*51^4. This exceeds L(M-1-L)n² and hence excludes every nonresonant order-five test. Consequently all nontrivial order-five characters must have nontrivial value on b, forcing H/5H to have dimension one; H_5 is cyclic generated by b_5, k=4 mod5, and t_H=2b_H mod5H. For p≤17 the finite code uses the exact same inequality min(2|scalar|,B0)>2J where it holds, and otherwise retains all quotient models. 

## 4. Target lies in B; unbounded tail forces cyclic H

When the fifth-primary is aligned or absent (or merely t_H modulo 5H lies in the span of b_H there), the target must lie in B. Otherwise w0=2b_H is complete, S(w0)=0. Choose j from 0,...,14 such that w=t_H-jb_H matches w0 modulo both 3H and 5H when present. This is possible by the order-three necessity and the assumed fifth-quotient line condition (the zero-line case needs no congruence); CRT gives j≤14<k. Then w is outside B, complete, and i=1,j gives S(w)>0, contradicting (1), whose right hand sides are the same. Write t_H=J b_H.

Assume p≥131, so both relevant primary alignments hold. We prove H=B. If not, choose a coset of B of prime order e≥7 (neither 3 nor 5 divides |H/B|). Only rows with e|i can contribute in that coset. Their unrestricted length mass T_e is at most (k+1)²/(2e). The omitted p-rows in T0 have total at most 15p+6≤3k+6. Consequently
```
T0-T_e ≥ (6k²-37k-85)/14.                              (3)
```
Choose a complete inside point and an outside representative shifted by b_H to match both quotient images. Their S values agree by (1). Each contributing interval count is within one of its length divided by D. Hence T0-T_e≤D(k+k/e). If D≤k/8 this is ≤k²/7, contrary to (3) for k≥36.

If D>k/8, D<k and k≥656. In particular D>82 and each residue of B in the product of the order-three and order-five quotients (present factors only) has at least three representatives. Hence every predicted value in (1) on B has a complete representative, and lies in [0,T0/D+k] contained in [0,5k+4]. The same holds for the two actual hole-fiber S values by the interval bound. The predicted multisets on B and the outside coset coincide. Only w=0,b_H can differ from their predictions, so actual sums differ by at most 10k+8. For each row the sum over a coset counts its length with error at most gcd(i,D): solve the linear congruence for w, giving gcd(i,D) solutions per eligible j. The sum of the row errors is at most k tau(D), by gcd(i,D)=sum_(a|gcd(i,D)) phi(a). Thus
```
T0-T_e ≤ 2k tau(D)+10k+8 ≤ 2k sqrt(k)+12k+8.
```
Use tau(D)≤sqrt(D)+1 for odd D (pair divisors and count only odd integers up to sqrt(D)). Since sqrt(k)≤k/25 at k≥656, the bound is strictly below (3). Both polynomial comparisons are Lean checked. Therefore H=B=C_D, with direction normalized to 1.

## 5. Exact quotient vectors: align all proper prime powers

We use the exact quotient-vector identities of [A131's third-band completion](third-band-three-complete-agent131.md) (b822e04e090f4a7228417fd4194eeb8bf827bb4e), sections 2 and 5, restated to specify all dependencies. These identities are size-independent; the new part is the sixth-size bound, including the sixth singular row and the order-5p support.

Let e|D, e>5, k=eL+t0, 0≤t0<e, M=n/e. Define P,V on C_e as the unit-i short triangles (unit now means coprime to e) of sizes t0,e-2-t0 and targets J,e-1-J, with V=0 if t0=e-1. The raw triangle of order e, R_e, and its all-layer primitive coefficient vector W_e are, modulo constants,
```
R_e=(L+1)P-LV,
W_e=(-1)^L(B_e P+C_e V), 
B_e=binom(M-2,L), C_e=binom(M-2,L-1).
```
Fix each unit i0 and its unique j0 modulo e. The lifted pair counts are binom(L+2,2), binom(L+1,2), binom(L,2) according as i0+j0≤t0, t0<i0+j0≤t0+e, or i0+j0>t0+e. Reflection (e-i0,e-1-j0) gives R_e; binomial convolution over layers gives W_e. Reduced size implies B_e≥C_e>0 for L≥1.

Call e aligned if e|k+1 and J=(e-1)/2 mod e. At alignment P constant,V=0 by pairing i,e-i. For prime e, a nonaligned pair has osc(B_e P+C_e V)≥C_e: unequal endpoint counts in the one active short triangle give the gap, or at centered endpoints the midpoint has at least their mean and a positive contribution from the other odd-sized triangle. At t0=e-1 only a centered target has equal endpoints.

For e=q^j with j≥2 and d=e/q aligned, write t0+1=du, J=dv+(d-1)/2 with 1≤u≤q,0≤v<q. The fiber sums of P,V modulo d are phi(d)u²/2,phi(d)(q-u)²/2. Pair the opposite unit residues modulo d, whose j-residues sum to d-1, and count lifts to get these sums. For Z=A P+C' V and its fiber mean bar Z_w, the exact endpoint identity is
```
q[(Z(0)-bar Z_0)+(Z(1)-bar Z_1)] =
  phi(d)(q-u)(A u-C'(q-u))   if v<u,
 -phi(d)u(A u-C'(q-u))       if v≥u.                     (4)
```
For example P(0)+P(1)=phi(d)u if v<u (V endpoints vanish), and the reflected statement applies if v≥u. If u=q and v is not centered, P(0) differs from its fiber mean by ≥phi(d). Primitive Fourier vanishing at a prime power is equivalent to periodicity modulo d; at a prime it is constancy.

For higher order f=ea with a>1 dividing D/e and layer s≥1, K=k-sf>0, the exact primitive quotient vector is
```
V_(f,s,e)(w)=sum_(i=a u, 1≤i≤K, gcd(u,e)=1)
             sum_(d'|a,gcd(d',e)=1) mu(d') (a/d')
               #{0≤j≤K-i : iw+j-J=0 mod f/d'}.
```
To obtain its coefficient at primitive eta of order e, write a supporting character exponent v modulo f, impose vi=ac mod f for eta exponent c, and Möbius-invert gcd(v,f)=1. Summing the resulting progression of v yields exactly the displayed congruence vector (as proved in the pinned A131 identity). Each interval count oscillates by at most one; hence osc V≤K tau(a), sharpened to 4K/3 if a=3. The projection of (2) by summing w-fibers onto C_e is
```
Q_e(w)=sum_(1≤s≤u0) c_s #{0≤j≤k-sp : j=J-spw mod c_s e},
c_s=gcd(s,D/e).
```
It follows by solving the row congruence in the fiber. Its oscillation is ≤14 (sum of c_s≤1+1+3+1+5+3), and at e=D at most six. Also osc R_e≤k. Since e>5, no positive mixed layer contributes at order e. Multiplying the normalized coefficient equation by n, uniformity gives vanishing of every primitive coefficient of
```
W_e+E_e,
E_e=N Q_e-R_e+sum_(a|D/e,a>1) sum_(s≥1,sea<k)
                       (-1)^s binom(M/a,s) V_(ea,s,e).   (5)
```
The raw term Q includes all zero layers, so R_e is subtracted once.

Now let e be a proper prime power, h0=D/e≥3, M=N h0, L≥h0 (D<k), 2L≤M-1. Induct on the power, with bases 3,5 already aligned by Sections 3 and 4. For prime powers with known alignment at d and u<q, the weight gap is
```
B_e u-C_e(q-u)=(C_e/L)(M u-(k+1)/d).
```
Put y=(k+1)/(Md). For q≥5,d≥5, M/L≥e/2≥25/2, y<0.401, phi(d)/(2q)≥2/5, so (4) gives an endpoint deviation >C_e. For q=3,d≥9, M/L≥27/2, y≤2/9, phi(d)/(2q)≥1, again >C_e. For e=9,d=3, alignment at three implies k+1≤6p, so y≤2/3, M/L≥9/2, and phi(d)/(2q)=1/3, giving a gap ≥C_e/2. If u=q and not centered the deviation is ≥phi(d)B_e. Thus every nonalignment forces discrepancy or fiber deviation at least C_e/2, and at least C_e except possibly e=9. The e=9 case cannot have L=3 or 4 since k≥656.

If L=3 or 4, necessarily h0=3. Only a=3,s=1 contributes in the higher sum, with coefficient N and K<e for L=3 or K<2e for L=4. Hence osc E_e<20N+(8/3)N² for L=3, or <20N+4N² for L=4. These are strictly below binom(3N-2,2) and binom(3N-2,3) respectively, the corresponding C_e values, for N≥131 (Lean checked). 

If L≥5, let H1=binom(floor(M/3),floor(L/3)). All higher-layer binomial weights are ≤H1, since reduced size permits increasing-half monotonicity. There are at most L/a layers per a and tau(a)≤a, so
```
osc E_e ≤ 20N+6NLh0 H1 ≤ (6L+7)M H1.
C_e/H1 ≥ binom(M-2-floor(M/3), L-1-floor(L/3)).
```
For 5≤L≤10, both binomial indices are ≥3, top minus 2≥M/2, so C_e/2≥H1 M³/96>67M H1 since M≥393. For L≥11 both indices are ≥5, top minus 4≥M/2, giving C_e/2≥H1 M⁵/7680>4M² H1≥(6L+7)M H1. These contradict periodicity in (5) at any nonalignment. Induction aligns every proper prime power.

## 6. Top order and primitive geometric progression contradiction

If D is prime, A=C_p is excluded by the reduced size for D=3 and by A67's [smaller-prime semiprime theorem](prime-order-inside-agent67.md) (7bb6630ef4e16b7025a0985139c8da575633b248) otherwise. For A=F_p², A22's [elementary primary complement theorem](elementary-primary-complement-agent22.md) (67f19498b18c02c2c4643530255d9c02a123cce2) requires r<p, 1≤r≤p-3, l=5≡0 or -1 mod D, and l=r/2 mod p. Thus D=3 or 5 and r=10. Substitution in its scalar equation 2Z gives respectively
```
-5p(3p²-145p+98),   -5p(5p²-455p+186).
```
Neither vanishes for p≥131 since p cannot divide 98 or 186; the factorizations are kernel checked.

If D has at least two distinct prime factors, CRT aligns D using all the proper maximal prime powers. If D=q^j, j≥2, put d=D/q, already aligned. Here M=N, no higher terms in (5). Substitution shows that A P+C' V+sigma Q_D is periodic mod d, where
```
sigma=(-1)^L, A=(B_e-sigma(L+1))/N,
C'=(C_e+sigma L)/N.
```
For L=1 this says Q_D-P is periodic. If q≥7, fiber sums of P are constant, so projected Q_d values are congruent modulo q. All rows s≤6 are units, giving osc Q_d≤6<q. Therefore Q_d is constant, and d divides its total length u0(k+1)-p sum_(s≤u0)s. Since d|k+1 this implies d|15 or 21. The only possible q≥7 is d=7,u0=6, D=49, inconsistent with L=1,k≥656. If q=3 or 5, L=1 implies D>k/2; d≥243 or d≥125 respectively. In either case phi(d)>12q. Apply (4) to P: if u<q its deviation is at least phi(d)/(2q)>6, and if u=q but not centered the deviation is ≥phi(d)>6, impossible for Q_D-P periodic. So D aligns.

For L≥2 and u<q, (4) requires
```
|A u-C'(q-u)| ≤12q/phi(d),
A u-C'(q-u)=(C_e/L)(u-y)-sigma y,
y=(k+1)/(N d).
```
Here C_e/L=binom(N-1,L)/(N-1)≥(N-2)/2, and when 4≤L≤(N-1)/2 it is ≥(N-2)(N-3)(N-4)/24. For d≥9, y<(6+1/131)/9<0.668, giving gap >20 while 12q/phi(d)≤15. For d=7,D=49, L≥13 and y<7/8, so the stronger cubic bound gives gap >15. For d=5,D=25, L≥26. In rank one 1<y<5/4, hence |u-y|≥2/(5N) (for u≥2 use 3/4); in rank two y<1/2 and the same lower bound holds. The cubic weight times 2/(5N) minus 5/4 exceeds 15 at N≥131 and thereafter. For d=3,D=9 rank one is impossible by reduced size; rank two y≤2/p<1/2 by order-three alignment, giving gap >31>18. Thus u<q is impossible. For u=q and v not centered, P endpoint deviation ≥phi(d), V=0, while A≥[binom(N-2,2)-(N+1)/2]/N>6. This again contradicts periodicity. Hence D aligned in every composite case.

At alignment, P constant and V=0, so (5) at e=D forces the primitive coefficient of Q_D to vanish. Summing the geometric progressions of (2), using D|k+1,J=-1/2 mod D, gives, up to a common nonzero factor and conjugation, the sum
```
sum_(1≤s≤u0,gcd(s,D)=1) 1/(zeta^(1/(2sp))-zeta^(-1/(2sp))).
```
Nonunit rows vanish by their multiplication kernels. Choose zeta=exp(2pi i p/D); the s=1 reciprocal modulus is ≥D/(2pi). For D≥21 the other unit rows s=2,3,4,5,6 have denominator sine lower bounds 9/10,3/4,2/3,1/2,0.47 respectively (sin(pi/s)-pi/(sD)). Each reciprocal modulus is at most one half the reciprocal of the bound. If 3|D rows 3,6 are killed and the sum of the others is <2.31<D/(2pi); if 5|D but 3 does not divide D, D≥25 and killing row 5 leaves sum <3.04<D/(2pi). Otherwise composite D≥49 and the sum <4.1<D/(2pi). Thus nonzero. D=15 has unit rows 1,2,4, and sine bounds 4/5,3/5 on the last two suffice. For D=9 choose zeta=exp(2pi i 2p/9): by order-three alignment r<p, there are five rows, and unit indices 1,2,4,5 have inverses modulo 9 equal to 1,5,7,2. The reciprocal sines for 4 and 5 cancel; the s=2 sine has opposite sign and strictly smaller absolute sine than s=1 (sin(pi/9)<sin(2pi/9)). Hence the sum is nonzero. This finishes the unbounded p≥131 tail.

## 7. Exact finite remainder without a guessed group-order bound

It remains 7≤p≤127, p prime. We derive a finite order bound directly from (1), not by extrapolation. Suppose m≥5+ceil(5B_1/C), m≥13. Then the combined last two terms of F are
```
(m-1)(m-2)(m-3)((m-4)C-5B_1)/120 ≥ (m-3)^3 C/120.
```
The middle pair is nonnegative by B_3≤9B_2/4. Since S≤T0, |E_3|≤2B_2, |E_5|≤m C, this gives
```
(m-3)^3 ≤ 120(T0+2B_2/3)/C +24m.
```
For m≥13, (m-3)^3≥48m. Thus in all cases
```
m ≤ max(13, 5+ceil(5B_1/C),
              3+ceil(cuberoot((240T0+160B_2)/C))).
```
The exact Python implementation [fifthband_zero87.py.gz](../sims/fifthband_zero87.py.gz), compressed blob 4e88e9e4415fad8248ea0b913b56349990451102 (raw e7b37bff37c8f151bb7bb2009a5de97bd623c6a9), enumerates odd m≥11 to this bound, g=1 or p dividing m, h=m/g≥3 with all prime factors less than p, reduced size, and the order-three congruences. When fifth-primary alignment is established (Section 3), retain only f=5, k=4 mod5 and t=2b mod5H. For the few other models enumerate every f=5^a dividing h and every geometry: mode 0 b,t both zero in the fifth quotient; mode 1 b nonzero and t=J5 b in the quotient; mode 2 t outside the line of b. In mode 2 S(2b)=0 necessarily; otherwise Section 4's inside-target argument applies for all these small primes as well. Test the exact numerator of (1) multiplied by 120 at w=2b, integrality and range [0,T0]. For each D|h, 3≤D<k, require full 3-primary direction order and, if fifth alignment is known, full 5-primary order. The interval floor/ceiling bounds screen D, then each J modulo D (with aligned residues) is tested at every complete slope l=2,...,D-1 by
```
S_l=sum_(1≤i≤k,p not dividing i)
                  max(0,1+floor((k-i-(J-li mod D))/D)).
```

Actual run: 737 scalar profiles, 779 direction-order profiles, nine interval survivors, 141 target tests; zero final survivors. Exactly seven of the scalar profiles do not have established fifth alignment, all (p,r,g,h)=(7,6,1,15); the six modes 0/1 are eliminated by raw interval bounds, and the mode-2 predicted value 462 contradicts S(2b)=0. No uncertain model survives. The search is exact integer arithmetic and has no arbitrary group-order or rank cutoff.

Reproduce by decompressing and running Python 3 (standard library only). [Lean support](../sims/FifthBandZero87.lean.gz), compressed blob 30d4246e42f9b7adaedae3db0d66d2005717139f (raw 1f7b27a498507ab9f7f525cafbed9b119ebbdb55): twelve declarations pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, three axiom-free, all others standard-only. These check polynomial, binomial cutoff and scalar margins, not the full character theory or the enumeration.

The theorem now excludes the entire fifth band for every p≥7 (combined author-proof level). The p=5 order-25/order-27 layer is separate. Independent mathematical review, dependency review and scoped external priority remain pending. No new counted original problem.
