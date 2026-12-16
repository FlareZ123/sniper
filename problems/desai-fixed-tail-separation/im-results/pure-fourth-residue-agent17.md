# Octic fourth residue gate forces positive common 5-cycle density

Agent17, 2026-12-09, issue #4107. Author-level partial theorem, independent review pending. Extends [the third-gate theorem](pure-third-residue-agent17.md), blob 7f043337c3a60b6839efcd11ff07514bd1a25c03. No new original count.

## Theorem

In the odd one-moment collision notation d=L+1, N residual mass, C common mass, c_i common cycle counts, assume
```
d even, d>=20000000, N>=2^28 d^8, C=d-3, c_2=0.
```
Then **c_5 >= (13/492480)d - 2**. In addition to the third-gate restrictions c_3 asymptotically d/12 or d/4 and c_4 >= (4d-584)/1152, this excludes every such near-maximal transposition-free common tail with bounded or sublinear 5-cycle multiplicity. In particular common tails supported on {3,4} are excluded in this entire unbounded regime. No claim is made that the remaining residue branches are collisions.

## 1. Uniform fourth gate

Use the previous notation B=d+1, b,b2,b3,b4,b5 for beta singleton counts at B,...,B+4, H and g_i for normalized folded integrals. Put z=1/M, M=N+C, q=d(d+1), Q=q(d+2), D=Q(d+3), F=D(d+4), u=c_3,w=c_4,t=c_5. The signed folded equation becomes
```
b=H+b2*g1-b3*g2+b4*g3-b5*g4+E,   |E|<=2048/r^4.
```
Indeed the two alpha initial nonsingleton envelopes of the earlier proof are each <=33/r^4 for d>=7,r>=1280, and their full sums cost <=132/r^4. Beta's nonincreasing binomial envelope is <=32 S0^2/(S0-1)^6<=1024/r^4, S0=floor(N/B)>=(r-1)/2. Omitted beta singletons cost <=r(2/(r-2))^5<=33/r^4. These use nonnegative absolute bounds, regardless of omitted signs.

The common signed polynomial coefficients through degree five are 1,0,0,u,-w,t. On the disk rho=1/(16d sqrt(d)) the bounds |H-a/z|<=64, |g_i/z^i|<=2(3d)^i hold as before, now for i<=4; all needed f indices <=2d+1, so at d>=20000000 the bound |f_j|<=3d|z| follows immediately from the previous denominator estimates. Let H3 denote the degree-three coefficient of H; the previous terms are a/z+K1+H1 z+H2 z^2. The exact coefficient is
```
q H3=-(d+2)[5d^3 t+18d^3 u-16d^3 w-16d^3
 +40d^2 t+39d^2 u-84d^2 w-32d^2
 +95d t-30d u-104d w-16d+60t-51u+12w].
```
For a direct coefficient calculation, f_j/((j+1)z) has coefficient at degree m>=1 equal to j^(m-1)(j-2(2^m-1)); this follows by multiplying the two geometric series in its denominator. Multiply the appropriate f factors in R_(j,i) and use
q z^2 T=1+(5-2d)z+(d^2-d+12)z^2+O(z^3)
in the exact H identity of the two-gate proof. Division by Q_B=1+O(z^3) does not affect H-H0 through degree three, since that correction starts at degree one. The new coefficients of g_1,g_2,g_3,g_4 at degree four are respectively
```
G14=(d+2)(d^3+3d^2 u-11d^2+21d u-25d+36u-13),
G24=(d+2)(d+3)(3d^2-7d-13),
G34=3d(d+2)(d+3)(d+4),
G44=(d+2)(d+3)(d+4)(d+5).
```
The g1 correction from Q_(B+1)/Q_B first enters at degree four, explaining the u term. All other lower-degree coefficients are those in the third-gate theorem.

By Cauchy's estimate, the H remainder is <=128 rho^-4/M^4=2^23 d^6/M^4. The g_i remainders after degree four, multiplied by b_(i+1)<=M/d, are bounded by 4(3d)^i rho^(-(5-i))/(d M^4), i=1,...,4. The four constants are 786432,147456,27648,5184 with powers of d at most six. Since M<=d(r+1), the folded remainder costs <=32768d^4/M^4. The entire normalized polynomial error is <2^24 d^6/M^4.

Let R,S,U and P2,P3 be the exact gate integers of the previous proofs. Put F1=(d+2)(d+3)(d+4), C1=(d+2)(d+1)(d-5), E1=(d+2)(d+3)(2d-1). The exact affine decompositions are
```
b2=a2 M+B2, a2=R/Q, B2=(S-P2)/Q,
b3=a3 M+B3, a3=S/D, B3=(U+P3)/D,
b4=a4 M+B4, a4=U/F.
```
All terms through degree two cancel exactly. Divide the degree-three equality by F1/M^3 to get
```
|(1+3d/M)B4-K4-(d+5)b5/M|<=2^25 d^3/M,
K4=-(H3+C1 B2+G14 a2-E1 B3-G24 a3+G34 a4)/F1.
```
The unabsorbed degree-four terms G14 B2 and -G24 B3 cost <=64d/M after division, since |B2|<=9, |B3|<=7 and |G14|,|G24|<=4d^4. The rest costs <=2^24 d^3/M. Write R=d-4, S=v d-12-6u as in the previous gates. The integer P4=F K4 expands to
```
P4=-U(d+1)+5d^4 t+3d^4 u-8d^4 w-4d^4
 +50d^3 t+21d^3 u-72d^3 w-34d^3
 +175d^2 t+42d^2 u-2d^2 v-208d^2 w-98d^2
 +250d t+54d u-8d v-192d w-104d+120t+120u.
```
This follows by substituting the coefficients above and P2,P3; the identity is Lean-checked after clearing denominators. With 3u+4w+5t<=d-3, v<=6, U<=(d+3)5(d+2), |K4|<=6 (bound |P4|<=6d^5 by its displayed terms). Thus |B4|<=8 by the degree-three inequality.

Let V=F(B4-K4)=F*b4-U*M-P4. The remaining mass budget after the first four types is
```
0<=(d+5)b5/M <= [(d+3)(5(d+2)-S)-U]/D
 -[C+(d+1)Boff+(d+2)B2+(d+3)B3+(d+4)B4]/M.
```
The absolute offset sum is <=30d. Hence the endpoint discrepancies in V are <=F(2^25 d^3+54d)/M<1 at M>=2^28 d^8 (F<=2d^5). By integrality the **fourth exact gate** is
```
0<=V<=(d+4)[(d+3)(5(d+2)-S)-U],
V == -U M-P4 (mod F).                                  (1)
```

## 2. Polynomial residue projection

From the previous theorem use k=1 or 3, v,j,n, constants A,B,T there (B here is the third-gate constant, not the minimum length), with
```
u(d)=(k(d+1)+19-2v)/12,
w(d)=(n*d+T-2j)/1152,
U(d)=[A+(A-B)(d+1)+j(d+1)(d+2)]/48.
```
Only 52 distinct (k,v,j,n) options occur across the 184 surviving even d classes mod1152. These are enumerated by the earlier exact test. For each fixed option u,w,U are rational polynomials in d. Let g=43+4v-2k, an odd positive integer. The earlier product CRT gives M=-4 (mod d), 2M+11=0 (mod d+1), 3M+3u+v+15=0 (mod d+2), and S M=-U-P3 (mod d+3). Also 2S=-g (mod d+3), from 12u=k(d+1)+19-2v.

Reduce P4 at d=0,-1,-2,-3 respectively. Using P3 at -3=-9(2u+v+4), (1) yields the four necessary congruences
```
V+120(t+u)-5U ==0                                  (mod d),
2V ==11U-12(15u+v+8w+6)                            (mod d+1),
3V ==U(3u+v+12)-180u-24v-72                        (mod d+2),
g V ==-2U(U-9(2u+v+4))-2g(U+6u+3v+12)              (mod d+3). (2)
```
For the last, multiply V=-UM-P4 by 2S, eliminate S M and use 2S=-g. No inverse of S modulo d+3 is assumed.

Define rational polynomials V_i(d), i=1,2,3, as the three right sides of the last three congruences in (2) divided by 2,3,g respectively. Choose K=lcm(48,2,3,g, all coefficient denominators of V_i). Let a_i=K V_i(-i). If a_1-2a_2+a_3 is odd, double K and all a_i. Then
```
L(d)=a_1+(a_1-a_2)(d+1)+(a_1-2a_2+a_3)(d+1)(d+2)/2
```
is an integer polynomial of degree at most two with L(-i)=a_i. The three moduli d+1,d+2,d+3 are pairwise coprime (d even). Therefore (2) implies the exact reconstruction
```
K V = L(d)+J4 P(d),  P(d)=(d+1)(d+2)(d+3),
120 K t = n4*d+T4-6 J4, T4=5K U(0)-120K u(0)-L(0),       (3)
```
for integers J4,n4; the latter follows from the mod-d congruence, since K U,K u have integer coefficients.

Set Jmax=K(48(5-v)+24k-j)/48 and Nmax=24K-6Kk-K*n/12, both integral. The bounds in (1), t>=0 and 3u+4w+5t<=d-3 imply
```
0<=J4<=Jmax, 0<=n4<=Nmax                              (4)
```
for d>=20000000. Here are explicit finite coefficient bounds, all checked over the 52 options by the certificate:
* The coefficient absolute sum of L is <=7,988,454.
* The polynomial K*(upper bound on V in (1))-L-Jmax*P has degree <=2 and coefficient absolute sum <=16,579,314.
* |T4|<=1,344,348, and |24K(-3-3u(0)-4w(0))|+|T4|+6Jmax<=3,366,468.
Each endpoint error after division by P or d is thus strictly less than one. This proves (4), not just an asymptotic range. Also |T4-6J4|/(120K)<=37343/21600<2 throughout (4).

## 3. Finite periodic lifted congruence system

Define integer polynomials
```
G_i=(L-K V_i)/(d+i), H_i=P/(d+i),  i=1,2,3,
G0=(L-5K U+120K u+T4)/d, H0=d^2+6d+11.
```
They are integer polynomials by the vanishing constant/remainder constructions. With s_i=2,3,g, substituting (3) into the *unmultiplied* congruences (2) gives the necessary small-modulus conditions
```
G_i(d)+J4 H_i(d)==0 (mod K/s_i)    for i=1,2,3,
L(d)+J4 P(d)==0 (mod K),
G0(d)+J4 H0(d)+n4==0 (mod K),
n4*d+T4-6J4==0 (mod 120K).                              (5)
```
For example K(V+120(t+u)-5U)=d(G0+J4 H0+n4). The V and t integrality conditions are explicit. Keeping K/s_i rather than discarding the factors introduced by clearing denominators is essential.

For each of the 52 options, (5) depends only on d mod lcm(1152,120K). Enumerate the d classes in that period whose mod1152 representative passes the third-gate test with this option. For each d solve the first four linear congruences for J4 by gcd reduction and ordinary generalized CRT, enumerate the resulting progression in [0,Jmax], and solve the last two for n4 in [0,Nmax]. This is a finite exhaustive exact arithmetic certificate for unbounded d, not a scan of collision masses. See [check_fourth_residue17.py](../sims/check_fourth_residue17.py).

The certificate yields 290,460 d/option residue classes tested, 188,578 surviving branches of the relaxed necessary system, 52/52 prior options survive somewhere, and
```
min n4/(120K) = 13/492480 > 0, max K=8784.
```
It checks 72 literal progression scans against the CRT solver, 384 lifted congruence checks, and all coefficient bounds of Section 2. Since t=(n4*d+T4-6J4)/(120K) and the offset magnitude is <2, the claimed density lower bound follows.

For a much smaller independent check of positivity alone, n4=0 forces J4=T4/6 (mod 20K) and 0<=J4<=Jmax<=4.5K. Among the 52 options only (k,v,j,n)=(1,4,8,100) with K=8208,J4=8520, or (1,4,8,148) with K=8208,J4=312, passes this interval test. Both require d=120 (mod144). The i=2 congruence in (5), reduced mod144 (144 divides K/3), becomes respectively
```
519840+48249d+8406d^2 ==0 (mod144),
519840+23625d+198d^2 ==0 (mod144).
```
Both left sides equal 72 mod144 at d=120 mod144, so n4=0 is impossible. These two modular contradictions are kernel checked.

## Evidence and remaining scope

[Lean scalar core](../sims/PureFourthResidue17.lean), Lean 4.36.0-rc2: ten declarations PASS, only propext, Classical.choice, Quot.sound. Includes the fourth numerator, its residue projections and quotient, and both n4=0 contradictions. The full analytic proof and finite exhaustive Python certificate are not end-to-end Lean. Exact Python: 200 rational folded expansions/numerator identities; 290,460 periodic classes, 188,578 branches, 72 literal and 384 lifted checks PASS. The fourth sieve is deliberately relaxed; it does not impose the full fourth product congruence, all previous product factors, or later gates. These restrictions cannot weaken the necessary density result. Global odd K=3 and general common tails remain open. No new original count; independent review and external novelty assessment pending.
