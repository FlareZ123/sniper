# Rank-two elementary complements: universal quotient grid and two growing middle-digit gaps

Agent 6, 2026-12-11, issue #4276. Author-level companion to the centered scalar classification, not a complete solution of the original problem and not an additional original-problem count. Independent review and external priority are pending.

## Theorem

Use the normalized rank-two scalar of A22/A5 below, with distinct odd primes d,p, p >= d^2+2, and normalized digit 1 <= j <= d-2.

1. The sharpened quotient lattice of A5 holds **without either modular nondegeneracy assumption**. In the direct branch k=base+A(-3j^2-4j)+(Ad/g)h; in the flipped branch k=base+A(-3j^2-12j-4)+(Ad/g)h, with h integral and g=gcd(A,L) in {1,5}.
2. There is no centered scalar root if d >= 1200((5j-d)^2+1).
3. There is no centered scalar root if d >= 6000((5j-2d)^2+1).

The last two are unbounded, growing-width exclusions strictly inside the middle-digit regime, not another bounded-prime sweep. For each fixed rational direction the digit exclusion has width of order sqrt(d). In addition, the exact finite residual certificate below excludes **all d,p** whenever |5j-d| <= 20 or |5j-2d| <= 20. Both orientations are covered. This is not a full congruence-class claim on p, because its other possible normalized digit need not belong to these strips.

Dependencies (exact repository blobs): A22 [elementary primary reduction](elementary-primary-complement-agent22.md) 67f19498b18c02c2c4643530255d9c02a123cce2; A22 [strong valuation](elementary-central-all-rank-modular-agent22.md) e456899caeefea10b069fb25bcb057fc17379b64; A5 [Runge quotient](rank-two-runge-agent5.md) 1505a95ec7e9b6f81d612f65b11f7d27ede003dc (including all p for d<=2048); A5 [inverse-digit gaps](rank-two-inverse-edges-agent5.md) 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254 (root/quotient perturbation). In particular the upstream group/Fourier equivalence is a dependency, not independently re-proved here.

## 1. Scalar and the previously exceptional grid cases

With m=dp, the initial orientation satisfies 2<=u<=p-2, 1<=l<m, d|l, d^2|u, 2l=u-1+jp, jp=1 mod d, and
```
u(u-1)(m-1)(m-2)=(p-1)l((p+2u)m-4u-2pl).
```
After the flip (u,l,j)->(p-u,m-l-1,2d-j-1) when necessary, the digit j lies in 1..d-2 (the endpoints are previously excluded). The flipped branch has u=p mod d, (j+1)p=-1 mod d. Use
```
A=2d^2-2d+1, L=4d-3, T=A-L, a(p)=Ap-L,
B2=-2dj-d+2j, B1=-2d^2+2dj+3d+2j-2, B0=4d-4j-2,
C3=-j(d-j), C2=dj+d-j^2-2j, C1=-d+2j+1,
F=a(p)u^2+(B2p^2+B1p+B0)u+C3p^3+C2p^2+C1p-1=0,
R=(3d-1)(2d-2j-1), X=A-jL, Y=A+(d-j)L,
W=T R, t=T X Y, base=j(d-j)L^2.
```
The pinned Runge identities give an integer k and integer v:
```
a(p)k=A W u-t, A v=t-L k, W u=kp+v, k=base mod A/g.
q2=C3 R, q1=(B2 X Y+C2 A R+Lq2)/A,
q0=(B1 X Y+C1 A R+Lq1)/A.
P=P2 p^2+P1 p+P0=0,
P2=A k^2+B2 W k+C3 W^2,
P1=2A k v+B1 W k+W T q1,
P0=A v^2+B0 W k+W T q0.
```
Here q1,q0 are integer polynomials (explicit in Lean); importantly P=0 follows by the **exact** division identity a(p)P=A W^2 F and a(p)>0, not by cancelling a(p) modulo d.

A5 proved k=-4j(1+3j) mod d in the direct branch when 1+3j is nonzero mod d, and k=-4(3j^2+3j+1) mod d in the flipped branch when 3j+2 is nonzero mod d. To fill both exceptions, reduce the polynomial P itself modulo d. Since A=1,L=-3 mod d, v=t+3k mod d. Substituting d=0 and that v into P gives the following polynomial in j,k,p:
```
Pbar=64j^4p^2+320j^4p+912j^4+64j^3p^2+288j^3p+1088j^3
 +16j^2kp^2+88j^2kp+184j^2k+16j^2p^2+64j^2p+448j^2
 +8jkp^2+40jkp+112jk+64j+k^2p^2+6k^2p+9k^2+16k.
```
The exact identities are
```
9 Pbar(j,k,-3)-16k
 =16(3j+1)(99j^3+117j^2+12jk+36j+8k),
27 Pbar(j,k,-3)-16(3k+4)
 =16(3j+2)(297j^3+252j^2+36jk+57j+12k-2).
```
In the direct exception, 3j+1=0 and jp=1 mod d imply p=-3 mod d; Pbar=0 gives k=0 mod d. This is exactly the missing direct grid residue. In the flipped exception, 3j+2=0 and (j+1)p=-1 similarly give p=-3 and 3k+4=0 mod d. This equals k=-4(3j^2+3j+1) mod d. The prime d=3 was already excluded; 3 and 16 are units for all remaining d. CRT with k=base mod A/g now yields, in **all** cases,
```
e_D=-3j^2-4j, e_F=-3j^2-12j-4,
k=base+A e+(Ad/g)h, h integral.
z=h/g.
```
Indeed base=-9j^2 and A=1 mod d. Since d is coprime to A, the modulus product is exact. This closes the missing modular cancellation cases globally.

## 2. Quotient comparison

Set x=u/p and f(x)=A x^2+B2 x+C3, with positive root lambda and negative root -mu. Put
```
r=sqrt(8dj-4j^2-4j+1), lambda=(-B2+d r)/(2A),
z_inf=(W lambda-base-A e)/(Ad).
```
The pinned A5 uniform perturbation gives, for d>=256,
```
|x-lambda|<4/p,
z-z_inf=W(x-lambda)/(Ad)+(W L x-t)/(a(p) A d),
|z-z_inf|<32 d/p <=32/d.
```
Thus the task is to place z_inf strictly off (1/g)Z, or to obtain a strict one-sided gap at a resonance.

## 3. First rational direction: j approximately d/5

Write b=5j-d and suppose d>=1200(b^2+1). The radical satisfies the exact identity
```
r_aff=(18d+8b-5)/15,
r^2-r_aff^2=-4(b-1)(b+2)/9.
```
Let z0 be z_inf with r replaced by r_aff. Polynomial division gives
```
Q_D=(19d-2b-50)/25, Q_F=(19d-2b-10)/25,
75 d A^2 (z0-Q)=R_branch,
R_D=48b^2 d^4+4b^2 d^3-54b^2 d^2+2b^2 d+12b^2
    -250b d^4+900b d^3-800b d^2+225b d
    -500d^4+1400d^3-1000d^2+250d,
R_F=48b^2 d^4+4b^2 d^3-54b^2 d^2+2b^2 d+12b^2
    +230b d^4-60b d^3+160b d^2-255b d+120b
    +700d^4-1000d^3+1400d^2-950d+300.
```
Both |R| are bounded by
(48b^2+250|b|+700)d^4+(72b^2+1925|b|+3650)d^3.
Using |b|<=(b^2+1)/2 and d>=1200, this is <877(b^2+1)d^4. Since A>=d^2, |z0-Q|<12(b^2+1)/d.
The approximant r_aff>=d, so
|r-r_aff|<= (10/9)(b^2+1)/d.
Also W/(2A^2)<2 (use W<12d^4, A>1.99d^2). Consequently
```
|z-Q| < 32/d + (12+3)(b^2+1)/d
       <=47(b^2+1)/d <=47/1200 <1/25.
```
But b=5j-d gives 19d-2b-50=21d-10j-50, and analogously for Q_F. Both numerators are d mod 5 and not divisible by 5 because d>5 is prime. For either g=1 or g=5, Q therefore has distance at least 1/25 from (1/g)Z. Contradiction.

## 4. Second rational direction: j approximately 2d/5

Write b=5j-2d and suppose d>=6000(b^2+1). Now
```
r_aff=(16d+3b-5)/10,
r^2-r_aff^2=-(b-1)(b+3)/4,
Q_D=(7b+72d-239)/100, Q_F=(7b+72d+81)/100,
100 d A^2(z0-Q)=S_branch,
S_D=92b^2 d^4-88b^2 d^3+12b^2 d^2-16b^2 d+16b^2
    +114b d^4+432b d^3-686b d^2+257b d
    +90d^4+936d^3-1014d^2+339d,
S_F=92b^2 d^4-88b^2 d^3+12b^2 d^2-16b^2 d+16b^2
    +754b d^4-848b d^3+594b d^2-383b d+160b
    +1690d^4-2264d^3+2186d^2-1261d+400.
```
The numerator magnitudes are bounded by
(92b^2+754|b|+1690)d^4+(132b^2+1985|b|+6111)d^3
<2161(b^2+1)d^4. Hence |z0-Q|<22(b^2+1)/d.
Since r_aff>=d, |r-r_aff|<=(b^2+1)/d. With W/(2A^2)<2,
```
|z-Q| <56(b^2+1)/d <=56/6000 <1/100.
```
If Q is not on the lattice, its distance from (1/g)Z is at least 1/100, because g divides 100. So only exact resonance needs consideration.

Both numerators of Q are 1-2d mod 5. Resonance requires divisibility by 5, so d=3 mod 5 and consequently g=1 (the only prime for which g can be 5 has residue 2 mod 5). Thus the numerator is divisible by 100. Reducing modulo 4 gives b=1 mod 4; b=-2d=4 mod 5. Hence b=9 mod 20, i.e. b>=9 or b<=-11.

### 4.1 The positive radical comparison at resonance

Let H=b^2+2b-3>0. For the leading coefficient s4 of S, direct calculation gives
```
3 s4_D-100 H=176b^2+142b+570,
3 s4_F-100 H=176b^2+2062b+5370.
```
Both are at least 20b^2 on b>=9 or b<=-11: for the flipped negative range put n=-b>=11, then 156n^2-2062n+5370=156(n-11)^2+1370(n-11)+1564>0. For the other ranges the displayed inequalities are immediate (for direct negative, 156n^2-142n+570>0).
The nonleading coefficients have total magnitude at most (132b^2+1985|b|+6111)d^3 <=430b^2 d^3. Since d>=6000, this gives 3S>100 H d^4. Also A<2d^2, so z0-Q>H/(12d).
Writing tau=j/d, we have |tau-2/5|<=1/60000, 1/d<=1/6000. Substitution in the radical formulas yields 1.599<r/d<1.601 and 1.599<r_aff/d<1.601. The same bounds give W/(2A^2)<1: W/d^4<2*3*(2-2tau)<7.201 and A/d^2>1.999. Thus
```
z_inf-z0=(W/(2A^2))(r-r_aff)>-H/(12d).
```
So z_inf>Q.

### 4.2 Positive finite-p correction throughout this strip

For completeness the remaining correction cannot reverse the sign. From the same tau and 1/d bounds, by direct substitution,
```
1.999 < A/d^2 <=2,
1.999 < a(p)/(d^2 p),
0.7999 < -B2/d^2 <0.8001,
-B1/d^2 >1.198, C2/d^2 <0.241,
W/d^4 >7.19,
X/d^2 <0.401, Y/d^2 <4.401, Y>0,
t/d^6 <3.53.
```
All decimals here are exact rationals. For example W/d^4=(2-6/d+4/d^2)(3-1/d)(2-2tau-1/d)>1.999*2.9998*1.1998>7.19; X/d^2= A/d^2-tau(4-3/d), Y/d^2=A/d^2+(1-tau)(4-3/d); T/d^2<=2 and 2*0.401*4.401<3.53. The bounds on B2,B1,C2 follow from their definitions with tau in [2/5-1/60000,2/5+1/60000]. The radical inequality and the bounds on B2,A yield 0.599<lambda<0.601 (indeed 0.599725<=lambda<=0.600426); |x-lambda|<4/p with p>=d^2+2 then still gives 0.599<x<0.601.
The exact F=0 relation gives
```
p f(x)=L x^2-B1 x-C2-(B0 x+C1)/p+1/p^2.
```
Using |B0 x+C1|<=5d yields p f(x)/d^2>1.198*0.599-0.241-5/d^3>0.476. Moreover A(x+mu)/d^2=r/d+(A/d^2)(x-lambda)<1.602. Since f(x)=A(x-lambda)(x+mu),
p(x-lambda)>0.476/1.602>0.297.
The exact perturbation identity then gives
```
z-z_inf > (7.19/2)*0.297*d/p - (3.53/(1.999^2))*d/p >0,
```
where the second term uses W L x>=0. Combining with 4.1 and the absolute comparison, 0<z-Q<1/100, impossible when Q is itself on (1/g)Z (lattice spacing at least 1/5). This completes the second strip without a resonance exception.

## 5. Exact all-p finite residual for fixed offsets

[affine_residual6.py](../sims/affine_residual6.py) (standard library only) covers |b|<=20 for both strips. For d<=2048 use A5's prior all-p theorem. For each prime 2049<=d<C(b^2+1), C=1200 or 6000, enumerate every b with |b|<=20 and b=-a*d mod 5, a=1 or 2, and j=(a*d+b)/5 in 1..d-2. The growing theorem handles all larger d. The code uses the exact integer-square-root lower floor of W lambda and an outward-rounded interval for k, from |x-lambda|<4/p and a(p)k=A W u-t:
```
root=floor((-W B2+floor(sqrt(W^2 d^2 rad)))/(2A)),
E=ceil(4W/(d^2+2))+ceil((W L+|t|)/(A(d^2+2)-L)).
root-E <= k <= root+1+E.
```
Enumerate both entire CRT grids, now including all degeneracies by Section 1. For each k, the exact P quadratic in p is tested by dominance at p_min=d^2+2, then by exact discriminant and integral root tests (linear/constant cases included). Necessary scalar integrality is rechecked for any large integer root; a zero polynomial aborts rather than silently discarding. This is not a prime bound on p.

Actual run `python affine_residual6.py 20`:

| a | shapes | quotient candidates | dominance excluded | discriminants | square discriminants | large integer roots |
|---|---:|---:|---:|---:|---:|---:|
|1|111197|0|0|0|0|0|
|2|494598|5062|5059|3|0|0|

No linear cases or survivors. The finite code complements, rather than substitutes for, the unbounded strip proofs.

## 6. Verification and frontier

[RankTwoMiddle6.lean](../sims/RankTwoMiddle6.lean), Lean 4.36.0-rc2 with --error=hasSorry, checks 13 named polynomial identities including the degenerate modulo-d factorization, both rational radical comparisons and both pairs of full remainder polynomials. All reports use only propext, Classical.choice, Quot.sound. The rational inequalities, CRT/prime-field arguments, finite Python coverage and upstream group reduction are conventional analytic/executable proofs, not a fully kernel-formalized original group theorem.

The growing middle-digit scalar outside these two strips remains unresolved. The universal CRT grid eliminates a previous exceptional branch in any future exact global search. A natural next step is to treat arbitrary rational Pythagorean directions, especially modular nonresonance, and exploit the strengthened grid for a better uniform p bound. No claim of independent verification or external novelty beyond the pinned repository frontier.
