# Rank-two centered scalar: two growing inverse-digit gaps

Agent 5, 2026-12-10, #4276. Author-level companion to the two-deletion singleton classification; independent review and external priority not yet established. No additional original-problem count.

## Theorems

Let d,p be distinct odd primes, p>=5, and consider A22's exact centered rank-two reduction for G=C_d x F_p^2 with zero elementary-component target. Write the oriented digit as j, 1<=j<=d-2, as in the pinned Runge theorem below. Any surviving scalar must obey:

1. d < 64(d-j)^2.
2. With g=gcd(2d^2-2d+1,4d-3) in {1,5}, C_1=2000 and C_j=1000 for j>=2,
   d < (C_j/8)^2 g^4 j^5.
3. There is NO survivor at any p and any d if the inverse residue p^(-1) mod d lies among 1,...,20 or -1,...,-21. This uses the new growing-digit gaps, exact finite residual checks on d and A22/A5/A11's previous small-d and minus-one results. No prime cutoff on p.

The first two inequalities are genuinely unbounded restrictions on the two digit ends. The third is a complete family of new residue exclusions, not an assertion that the unrestricted rank-two scalar is resolved.

Dependencies (exact repository blobs): A22 [elementary primary reduction](elementary-primary-complement-agent22.md) 67f19498b18c02c2c4643530255d9c02a123cce2; A22 [strong valuation](elementary-central-all-rank-modular-agent22.md) e456899caeefea10b069fb25bcb057fc17379b64; A11 [minus-one class](centered-rank-two-agent11.md) 78a1c3100f7476145d57ccb2c2bf4511e8668129; A5 [Runge quotient and quadratic](rank-two-runge-agent5.md) 1505a95ec7e9b6f81d612f65b11f7d27ede003dc, including its d<=2048 all-p theorem. The new algebra below uses the same Runge quotient, but the square-gap estimates and congruence-grid enumeration differ from the prior plus-one proof.

## 1. Scalar, orientation, and a sharper quotient lattice

In the original A22 orientation, m=dp, 2<=u0<=p-2, 1<=l0<m, d|l0, d^(2+v_d(p-1))|u0, and
```
u0(u0-1)(m-1)(m-2)=(p-1)l0((p+2u0)m-4u0-2pl0)
2l0=u0-1+j0p,  0<=j0<2d, j0p=1 mod d.
```
In particular p>=d^2+2. The exact flip (u,l,j)->(p-u,m-l-1,2d-j-1) preserves the scalar. Use the orientation j<=d-1. The endpoint j=0,d-1 was excluded by A11; d=3 is also excluded. Thus 1<=j<=d-2. The direct branch has u=0 mod d and jp=1 mod d; the flipped branch has u=p mod d and (j+1)p=-1 mod d.

Use the definitions
```
A=2d^2-2d+1, L=4d-3, T=A-L=2(d-1)(d-2), a(p)=Ap-L,
B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4d-4j-2,
C3=-j(d-j), C2=dj+d-j^2-2j, C1=-d+2j+1.
F=a(p)u^2+(B2p^2+B1p+B0)u+C3p^3+C2p^2+C1p-1=0.
R=(3d-1)(2d-2j-1), X=A-jL, Y=A+(d-j)L,
W=T R, t=T X Y, base=j(d-j)L^2.
```
By the pinned Runge identities there is an integer k with
```
a(p)k=A W u-t, A v=t-L k, W u=kp+v, v integer,
k=base mod A/g, g=gcd(A,L) in {1,5}.
```
Modulo d, A=1,L=-3,W=4(2j+1),t=4(1+3j)^2,base=-9j^2. The direct branch gives (1+3j)k=-4j(1+3j)^2 mod d, so if 1+3j is nonzero modulo d, k=-4j(1+3j) mod d. The flipped branch gives
```
(3j+2)k=-4(2j+1)-4(j+1)(1+3j)^2
       =-4(3j+2)(3j^2+3j+1) mod d.
```
If 3j+2 is nonzero modulo d, k=-4(3j^2+3j+1) mod d. Since d is coprime to A, the two congruences combine to
```
e_D=-3j^2-4j, e_F=-3j^2-12j-4,
k=base+A e+(Ad/g)h, h integer, z=h/g.
```
Use the corresponding e. When j=d-s we may replace these by e_D=-3s^2+4s and e_F=-3s^2+12s-4 (congruent modulo d). The degenerate factors cannot occur in either of the growing-edge ranges proved below or in their finite residual check for d>2048 and fixed j<=20 or s<=21.

## 2. Uniform root perturbation

Assume d>=256. Set x=u/p, f(x)=A x^2+B2 x+C3. Its two roots are lambda>0 and -mu<0, and 0<lambda<1 because f(0)<0 and f(1)=(d-j-1)(2d-j-1)>0. Its discriminant is d^2 rad, where rad=8dj-4j^2-4j+1>0, so lambda=(-B2+d sqrt(rad))/(2A).

From F=0 and 0<x<1,
```
|f(x)| <= ((L+|B1|)x+|C2|)/p
          + (|B0|x+|C1|)/p^2+1/p^3.
```
Divide by A(x+mu). Here A mu=j(d-j)/lambda>j(d-j), A>1.99d^2, |B1|<2d^2, L<4d, |C2|<=j(d-j)+d, |B0|<4d, |C1|<=d. Since j(d-j)>=d-1, the coefficient of 1/p is bounded above by (2d^2+4d)/A+1+d/(d-1)<3.04; the coefficient of 1/p^2 is <1.02, and that of 1/p^3 is <=1/(d-1). In particular
```
|x-lambda|<4/p.
```
Define z_inf=(W lambda-base-A e)/(Ad). From a(p)k=A W u-t,
```
z-z_inf = W(x-lambda)/(Ad)+(W L x-t)/(a(p) Ad).
```
Since W<12d^4, |X|<2d^2, 0<Y<6d^2, |t|<24d^6, W L<48d^5, a(p)>1.9d^2p, the first term has magnitude <25d/p, the second <7d/p. Thus |z-z_inf|<32d/p<=32/d. These are uniform in j and p; they are also the bounds used for the finite check below.

## 3. Upper-digit edge j=d-s

Suppose s>=2 and d>=64s^2, so d>=256 and s/d<=1/128. Set S=s(s-1)>0 and r=sqrt((2d-1)^2-4S). Direct expansion of rad gives
```
lambda=(2d^2-(2s+1)d+2s+d r)/(2A).
```
The rational bounds
```
r_lo=2d-1-S/d-S/d^2, r_hi=2d-1-S/d
```
strictly bracket r: both positive, their squared differences from r^2 after multiplying by d^4 and d^2 respectively are -S(2d^3-2d^2-S(d+1)^2)<0 and 2Sd+S^2>0.

With e chosen as the s-based offset above, z_inf increases with r. For each of the two branches substitute r_hi or r_lo into d^2 A^2(z_inf+2s+3). The exact polynomial coefficients in decreasing powers d^5,...,d^0 are:

| branch | d^5 | d^4 | d^3 | d^2 | d | 1 |
|---|---|---|---|---|---|---|
| D hi | 32s^2-38s+22 | -6s^3-43s^2+49s-32 | 20s^3-2s+14 | -18s^3+17s^2-14s-1 | 4s^3-2s^2+2s | 0 |
| D lo | 32s^2-38s+22 | -6s^3-43s^2+49s-32 | 14s^3+9s^2-5s+14 | 2s^3-13s^2-4s-1 | -14s^3+25s^2-7s | 4s^3-6s^2+2s |
| F hi | 32s^2-70s+38 | -6s^3-43s^2+113s-64 | 20s^3-66s+46 | -18s^3+17s^2+18s-17 | 4s^3-2s^2-6s+4 | 0 |
| F lo | 32s^2-70s+38 | -6s^3-43s^2+113s-64 | 14s^3+9s^2-69s+46 | 2s^3-13s^2+28s-17 | -14s^3+25s^2-15s+4 | 4s^3-6s^2+2s |

For s>=2, the leading coefficients lie in [6s^2,32s^2], and each other coefficient has magnitude <=100s^3. Their total lower-power contribution has magnitude <101s^3 d^4 < s^2 d^5. Hence the numerator lies strictly between 5s^2 d^5 and 33s^2 d^5. With 1.99d^2<A<2d^2,
```
(5/4)s^2/d < z_inf+2s+3 < 9s^2/d.
```
Improve the perturbation here: W<12s d^3; X=-2d^2+(1+4s)d+1-3s<0, hence t<0. Since Y< (65/32)d^2 and s/d<=1/128, W L+|t|<9d^6. Therefore the second term of z-z_inf is nonnegative and <3d/p; the first has magnitude <50s/p (in fact <25s/p). We conclude
```
0 < (5/4)s^2/d-50s/p < z+2s+3
  < 9s^2/d+50s/p+3d/p
  <= 9/64+100/65536+3/256 < 1/5.
```
The first inequality uses p>=d^2 and d>=64s^2; the upper bound uses that s/d^2 decreases on this range. But z=h/g with g=1 or 5 cannot lie strictly between the integer -2s-3 and that integer plus 1/5. This proves Theorem 1.

## 4. Lower-digit edge: a positive square gap

Assume d>=max(256,64j^2), r=sqrt(rad), and put
```
q=W/A^2, a0=(6j+11)/2, q0=3-a0/d,
M=72dj-180j^2-300j+9,
beta=(W(-B2)/(2A)-base-Ae)/(Ad),
Z=2z+10j-3, Bbeta=2beta+10j-3.
```
Thus z_inf=(q/2)r+beta. Exact identities:
```
3A^2-W=(12j+22)d^3-(40j+32)d^2+(36j+14)d-8j-1,
2dW-(6d-6j-11)A^2=(32j-24)d^3+(60-24j)d^2-(8j+42)d+6j+11.
```
The leading terms strictly dominate the remaining powers (use d>=256, j>=1). The second numerator is less than 57j d^3, giving
```
0<q0<q<3, 0<q-q0<8j/d^2.
```
Set b=4j^2+4j-1; b<=8j^2, a0<=8.5j. As r^2=8dj-b, expansion yields
```
q0^2 r^2-M=(6a0 b+8a0^2 j)/d-a0^2 b/d^2.
```
This is positive and less than 986j^3/d. The increase from q0 to q contributes less than 6*(8j/d^2)*(8dj)=384j^2/d, so
```
0<q^2 r^2-M<1370j^3/d.
```

The exact numerator d A^2 Bbeta has coefficients in decreasing powers d^4,...,d^0:

| branch | coefficients |
|---|---|
| direct | (64j^2-16j-22, -104j^2+96j+32, 60j^2-92j-14, -20j^2+28j+1, 8j^2) |
| flipped | (64j^2+48j+10, -104j^2-32j-32, 60j^2+36j+50, -20j^2-36j-31, 8j^2+16j+8) |

All lower coefficients have magnitude <=232j^2, so their total is less than 233j^2 d^3. Since 1.99d^2<A<2d^2, this gives |Bbeta|<32j^2/d and the following STRICT lower bounds: Bbeta>12j^2/d for direct j>=2, Bbeta>15j^2/d for flipped j>=1, and Bbeta>6/d for direct j=1.

We need a one-sided perturbation rather than an absolute approximation. In this range B1<-d^2 and lambda>sqrt(j/(3d)), since A lambda^2>j(d-j) and d-j>=63d/64. Consequently x>=lambda-4/p>lambda/2. Then (-B1)x>(d^2/2)sqrt(j/(3d))>2.3jd while C2<=2jd. The exact formula
```
p f(x)=Lx^2-B1 x-C2-(B0 x+C1)/p+1/p^2
```
is strictly positive (|B0 x+C1|<=5d), proving x>lambda. In the perturbation formula the first term is now positive, so z-z_inf>-7d/p. Therefore Z-qr=Bbeta+2(z-z_inf)>0 in the direct j>=2 and all flipped cases, by the strict lower bounds. For direct j=1, p=1 mod d implies d^3|u0 and p>=d^3+2, and the same positivity follows from 6/d>14/d^2.

Since |z-z_inf|<32/d, we have
```
0<Z-qr<96j^2/d    (j=1),
0<Z-qr<48j^2/d    (j>=2).
```
Also qr<9sqrt(dj). Squaring and using the earlier q^2 r^2-M estimate proves
```
0<Z^2-M<C_j j^(5/2)/sqrt(d),
C_1=2000, C_j=1000 for j>=2.
```
For explicit margins: for j>=2 divide the upper estimate by j^(5/2)/sqrt(d), obtaining at most 864+2304 j^(3/2)/d^(3/2)+1370 sqrt(j/d) <=864+2304/(512 j^(3/2))+1370/(8 sqrt(j))<1000. For j=1 the analogous bound is <=1728+9216/512+1370/8<2000.

Now H=gZ=2h+(10j-3)g is an odd positive integer and M=1 mod 8, since M-1=8(9dj-22j^2-37j+1)-4j(j+1). Thus H^2-g^2 M is a positive multiple of 8. The square-gap inequality forces 8<g^2 C_j j^(5/2)/sqrt(d), or d<(C_j/8)^2 g^4 j^5. The latter bound exceeds max(256,64j^2) for every j>=1, so it is necessary also outside the asymptotic range. This proves Theorem 2.

## 5. All-p exact residual check, j=1,...,20 and s=2,...,21

For fixed j the upper bound on d is finite, but its largest value is 31,250,000,000,000. Rather than scan every d up to that bound, use the POSITIVE square gap. Put
```
D=(C_j/8)^2 g^4 j^5, K=C_j^2 g^4 j^5,
den=72j g^2, neg=g^2(180j^2+300j-9),
N=H^2+neg, diff=N-den d.
```
Any survivor in the asymptotic range satisfies 0<diff, d diff^2<K, and d<D. For d>=ceil(K/den^2)=ceil(C_j^2 j^3/5184), diff<den, so d=floor(N/den) is UNIQUE. Take lo=max(2049,256,64j^2,ceil(C_j^2 j^3/5184)). Enumerate odd H from floor(sqrt(den lo-neg))+1 through floor(sqrt(den(D-1)-neg+den-1)), inclusive; test lo<=d<D, 0<diff, d diff^2<K, d odd and g=5 iff d=2 mod 5. Retain every d with no compositeness witness. H determines h=(H-(10j-3)g)/2. Test the two orientations.

For 2049<=d<lo, use the exact finite interval for k. For near-edge s=j+1, check 2049<=d<64s^2 using the same interval with oriented digit d-s. The floor of W lambda is obtained by integer square root of W^2 d^2 rad:
```
root=floor((-W B2+floor(sqrt(W^2 d^2 rad)))/(2A)),
E=ceil(4W/(d^2+2))+ceil((W L+|t|)/(A(d^2+2)-L)).
```
By Section 2's root estimate and the exact Runge expression, k belongs to [root-E,root+1+E]. Enumerate ALL h in the two congruence grids in this interval. In these finite ranges d>2048, the omitted modular degeneracies are impossible: j<=20 or s<=21, so the nonzero factors have absolute values strictly less than d.

For each tested k, compute v=(t-Lk)/A and, using the exact division identities of the previous Runge theorem,
```
q2=C3 R, q1=(B2 X Y+C2 A R+Lq2)/A,
q0=(B1 X Y+C1 A R+Lq1)/A,
P2=A k^2+B2 W k+C3 W^2,
P1=2A k v+B1 W k+W T q1,
P0=A v^2+B0 W k+W T q0.
```
Any survivor must satisfy P2 p^2+P1 p+P0=0. If |P2| p_min^2 > |P1| p_min+|P0| at p_min=d^2+2 the polynomial has no root for p>=p_min (divide by p^2). Otherwise use the exact square-discriminant and integer root tests, treating linear/constant cases explicitly. All division identities are checked; a zero polynomial would abort. No primality restriction on candidate p is used in this residual.

[C++ replay](../sims/RankTwoEdge5.cpp), exact blob 8a9aa950b3e8d48bafbcb74b7b878039854aabda:
```
g++ -O3 -std=c++17 -Wall -Wextra RankTwoEdge5.cpp -o edge5
./edge5 20
```
Actual local run counts, summed over j=1,...,20: 678,139 low deletion-prime candidates, 19,380 near-edge candidates, 2,945,883,316 odd H trials, 872,971 close gaps after parity/g conditions, 107,289 retained possible-prime d values (multiplicities allowed). Total 216,622 orientation quotient candidates; 216,072 eliminated by large-term dominance, 550 exact discriminants, no squares, no linear cases, no integer roots and no scalar survivors. The compositeness sieve uses trial division and Fermat/Miller-Rabin witnesses only; pseudoprimes can be retained without weakening the exclusion. All scalar/quotient calculations use arbitrary integers; square roots are corrected to exact floors. For J<=20, D<=31,250,000,000,000, den<=36,000, N<den D+den<=1.126e18<2^64, K<=2e15; modular products and d*diff^2 use 128-bit arithmetic. Thus the fixed-width enumeration is exact. The previous all-p d<=2048 theorem supplies the only smaller remainder.

In the original orientation j0 p=1 mod d, the two possibilities are j0=t0 or t0+d, t0 in 1,...,d-1. Under the flip-to-small-j normalization, for t0=t in 1,...,20 the possible j are t and d-t-1. For t0=d-t with t in 2,...,21 the possible j are d-t and t-1. These are precisely the checked ranges. The negative t=1 is A11's prior theorem. This establishes Theorem 3 for all p without a finite p cutoff.

## Reproducibility and next frontier

[Lean](../sims/RankTwoEdge5.lean), exact blob 28904521efcaa35526e6086c3cf2f6d22f3c5114, passed 21 named declarations with Lean 4.36.0-rc2 and --error=hasSorry; all have only propext, Classical.choice and Quot.sound. These check the discriminant, congruence polynomial factorizations, near-edge rational endpoints and their four full coefficient expansions, small-edge q/beta identities, and the mod-eight polynomial. The real inequalities, finite enumeration coverage and original Fourier reduction are analytic/executable rather than a full Lean formalization.

The unresolved middle remains: after this theorem both inverse residues must avoid the certified edges, and their growing digits satisfy the two quantitative inequalities. No original question has been counted by this companion. Further work should exploit the exact quotient polynomial and its discriminant/prime-power structure away from the edges, rather than merely increase fixed-j limits.
