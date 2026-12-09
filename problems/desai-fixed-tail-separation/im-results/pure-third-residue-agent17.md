# Septic third residue gate and a uniform common 4-cycle density obstruction

Agent17, 2026-12-09, issue #4107. Author-level new companion; independent review pending. This strengthens the cubic/quintic gates in [A17](pure-residue-gates-agent17.md) (blob 161c8f3b2f843a705866b0d9cef926d5e0ed2086), not a new original count.

## Theorem

Use the odd one-moment collision notation of the cited result: d=L+1, N residual mass, C maximal common mass, M=N+C, c_j common j-cycle counts. Suppose
```
d is even, d>=10000, N>=2^24 d^7, C=d-3, c_2=0.
```
Then **c_4 >= (4d-584)/1152**, and d modulo 1152 must belong to a set of just 184 of the 576 even classes, given by the exact finite algorithm in Section 4. In particular every such near-maximal transposition-free common tail with bounded or sublinear 4-cycle multiplicity is excluded uniformly in the remaining tail support. The density lower bound is asymptotically 1/288. This does not resolve all near-maximal tails or global odd K=3.

## 1. Third-order normalized equation

The previous A17 theorems force alpha=(d-1,d^(r-1)), N=rd-1, r>=256d, B=d+1=min(beta). Put b=c_B(beta), b2=c_(B+1)(beta), b3=c_(B+2)(beta), b4=c_(B+3)(beta). Use the same nonnegative folded beta integrals G_j, H=(G_(d-1)-(r-1)G_d)/G_B, g_i=G_(B+i)/G_B. The signed folded equation is
```
b = H + b2*g1 - b3*g2 + b4*g3 + E,  |E|<=512/r^3.       (1)
```
Indeed the alpha nonsingleton envelopes A_2,D_2 in A17 Section 1 are now at most 17/r^3 each (d>=6 and r>=1280), with full sum less than twice each initial envelope. The beta nonsingleton bound is <=256/r^3 by the same nonincreasing binomial envelope, and omitted beta singletons at length >=B+4 cost <=r(2/(r-2))^4<=17/r^3. Thus 68+256+17<512. No sign hypothesis on the omitted terms is needed.

Write z=1/M, q=d(d+1), Q=q(d+2), D=Q(d+3), a=(d-1)/q, u=c_3, w=c_4. Let f_j,R_(j,i),Q_j,H0,T be the rational functions in A17 Section 2; here Q_j is the common-tail correction, not the integer Q. On the disk rho=1/(16d sqrt(d)), the previous bounds hold also for j<=d+4. Indeed the largest f index is <=2d, and for d>=10000, (j+1)<=2.001d and d|z|<=1/1600, so |f_j|<=3d|z|. The same coefficient majorant gives 15/16<=|Q_j|<=17/16 and |H-a/z|<=64.

Because c_2=0, p_2=0,p_3=u,p_4=-w in the signed common-tail polynomial. The expansion of H through degree two is
```
H = a/z + K1 + H1*z + H2*z^2 + O(z^3)
K1=(-Cd+2C+6)/q
H1=4(d+2)/(d+1)-3u(d+2)/d
H2=(d+2)[8-6u(d+1)/d+4w(d+3)/d-3ua(d+3)].             (2)
```
To verify the new coefficient, f_j=(j+1)z[1+(j-2)z+(j^2-6j)z^2+O(z^3)]. The coefficient of z^3 in R_(d-1,3)-R_(d,3) is -3(d+1)(d+2), and of z^4 is -(12d-9)(d+1)(d+2). Multiplying by T=(1+(5-2d)z+O(z^2))/(qz^2) gives the contribution -6u(d+1)(d+2)/d at degree two. The p_4 term gives +4w(d+2)(d+3)/d. The H0(Q_d-Q_B) term gives -3ua(d+2)(d+3), and the z^2 coefficient of H0 itself is 8(d+2). Division by Q_B=1+O(z^3) does not affect these coefficients (the divided correction H-H0 is regular).

Put
```
A1=d+2, B1=(d+2)(d-1), C1=(d+2)(d+1)(d-5),
D1=(d+2)(d+3), E1=D1(2d-1), F1=D1(d+4).
```
From g_i=(product of i consecutive f factors) Q_(B+i)/Q_B, and p_2=0,
```
g1=A1*z+B1*z^2+C1*z^3+O(z^4)
g2=D1*z^2+E1*z^3+O(z^4)
g3=F1*z^3+O(z^4).
```
For a uniform remainder, on the same disk |g_i/z^i|<=2(3d)^i. Cauchy's coefficient estimate bounds the three remainders by 4(3d)^i rho^(-(4-i)) |z|^4 at |z|<=rho/2. Multiply by b_(i+1)<=M/d. The H remainder is <=128 rho^-3 |z|^3; the folded remainder (1) is <=4096d^3/M^3 using M<=d(r+1). The aggregate error in substituting all these polynomials into (1) has magnitude <=2^20 d^(9/2)/M^3: the four Taylor constants after multiplication are 524288,49152,9216,1728 (powers of d at most 9/2), and 4096 for (1).

## 2. Third exact integer gate

Use R,S,P2 from the two-gate theorem, writing P2=-Q K2. With h=1,c_2=0,
```
R=d-4, S=v*d-12-6u, P2=(d+2)(4d-3u(d+1))+(d-1)R.
```
There are k in {1,3} and v integers, (k+1)/2<=v<=5+(k-1)/2, with
```
12u=k(d+1)+19-2v.                                       (3)
```
These follow from A17 Section 5 at d>=144. Define exact offsets and slopes
```
b=aM+Boff, Boff=K1+R/q,
b2=a2*M+B2, a2=R/Q, B2=(S-P2)/Q,
b3=a3*M+B3, a3=S/D.
```
The earlier result gives |Boff|<=4, |B2|<=9. The degree zero and degree one terms cancel exactly in (1). After dividing the degree two equality by D1/M^2, we obtain
```
|(1+(2d-1)/M)B3-K3-(d+4)b4/M| <= 2^21 d^3/M,
K3=(H2+B1*B2+C1*a2-E1*a3)/D1.                         (4)
```
In detail the unabsorbed cubic term C1*B2/M^3 costs <=18d/M after division, and the total Taylor error costs <=2^20 d^(5/2)/M; these are bounded by the stated right side. The denominator-cleared coefficient P3=D K3 is integral. Substitution gives
```
P3=qH2-d S-(d-1)(d+2)(4d-3u(d+1))-2(d+3)R
  =-6d^3 u+4d^3 w+4d^3-30d^2 u-d^2 v+24d^2 w+18d^2
    -30d u+44d w+38d+24w+24.                           (5)
```
Here 3u+4w<=d-3, v<=6, so |P3|<=5d^4<=5D (use d>=10000, u<=d/3,w<=d/4). Equation (4) and the mass bound (d+4)b4/M<=1 give |B3|<=7.

Let U=D(B3-K3)=D*b3-S*M-P3, an integer. The mass budget gives
```
0<=(d+4)b4/M <= [5(d+2)-S]/Q
  -[C+(d+1)Boff+(d+2)B2+(d+3)B3]/M.
```
The absolute offset sum is <=22d. Consequently the discrepancies at both endpoints for U are at most D(2^21 d^3+36d)/M<1, since D<=2d^4 and M>=2^24 d^7. Integrality yields the **third gate**
```
0<=U<=(d+3)(5(d+2)-S),
U == -S M-P3  (mod D).                                 (6)
```
This is an effective uniform statement, not an asymptotic extraction; there is no restriction on the lengths of omitted beta cycles.

## 3. CRT projection and a finite-density grid

The first two full-product congruences imply 2M+11==0 (mod d+1) and 6r==3u+v-3 (mod d+2). Since M=rd+d-4, the latter implies 3M==-(3u+v+15) (mod d+2). The previous gate also implies
```
(v+3u-3) ==0 (mod gcd(6,d+2)).
```
Using P3 at d=0,-1,-2, respectively, in (6) gives
```
U+72+24(u+w)==0 (mod d),
2U+9v+132+78u==0 (mod d+1),
3U+2(3u+v)^2+30(3u+v)+144==0 (mod d+2).                 (7)
```
Write x=19-k+2v and
```
A=12(8v-511), B=-2x^2-120x-2304,
T=-3456-96(k+19-2v)-(2A-B).
```
By (3),(7), 48U==A (mod d+1), 48U==B (mod d+2). These moduli are coprime. Thus for an integer j,
```
48U=A+(A-B)(d+1)+j(d+1)(d+2).                           (8)
```
The first congruence of (7) now gives 1152w+2j-T==0 (mod d). For an integer n,
```
1152w=n*d+T-2j.                                        (9)
```
Let J=48(5-v)+24k. The ten (k,v) options are precisely those in (3). Since |A+(A-B)(d+1)|<=2000d+8000, and the upper bound in (6) equals
(d+3)[(5-v+k/2)d+(k+63-2v)/2], equation (8) gives 0<=j<=J. Indeed the lower error is less than 1, and the upper error over J is at most 48(13.5+32)/d+4608/d^2+(2000d+8000)/d^2<1 at d>=10000. Directly from the ten constants, -536<=T<=1384 and J<=216. Equation (9), w>=0 and 3u+4w<=d-3 give 0<=n<=288-72k: the lower numerator is >=-1384, and the upper is <=(288-72k)d+232.

It is important not to discard the small divisibility factors introduced by multiplying (7) by 48,24,16. Substituting (8),(9) into (7) and cancelling d,d+1,d+2 in the corresponding integer equations gives the three exact small-modulus necessities
```
n+j(d+3)+A-B ==0                         (mod 48)
A-B+j(d+2)+156k ==0                      (mod 24)
A-B+j(d+1)+4kx+120k+2k^2(d+2) ==0       (mod 16)
n*d+T-2j ==0                            (mod 1152).     (10)
```
For example 48(U+72+24(u+w))=d(j*d+A-B+3j+96k+n); the other identities are
24(2U+9v+132+78u)=(d+1)(A-B+j(d+2)+156k),
16(3U+2(3u+v)^2+30(3u+v)+144)=(d+2)(A-B+j(d+1)+4kx+120k+2k^2(d+2)).
These exact quotient identities are kernel checked. The last condition in (10) is w integrality.

## 4. Exhaustive finite arithmetic test, valid for unbounded d

All conditions (3),(10) and the gcd(6,d+2) condition depend only on d mod 1152: increasing d by 1152 increases the integer u by 96k, preserving all the small residues. Enumerate the 576 even representatives 0,2,...,1150 and the ten (k,v) options. Discard noninteger u or failure of gcd(6,d+2)|(v+3u-3). For each remaining option, enumerate 0<=j<=J, 0<=n<=288-72k, enforcing (10). The code can enumerate j=j0 mod16 (d+1 odd, inverse (d+1)^3 mod16) and then n=n0 mod48, rather than scan every pair.

There are exactly **184** representatives for which this necessary test has any survivor, with 436 total (representative,k,v,j,n) branches. The survivor counts by d mod24 are
```
0:8, 6:48, 10:48, 12:4, 14:32, 20:44,
all other even classes:0.
```
Every survivor has n>=4 (minimum attained in this relaxed arithmetic test). The 24 block counts, each block comprising 24 even representatives, are
```
8,7,8,7,6,10,8,7,8,7,6,10,8,7,8,7,6,10,8,7,8,7,6,10.
```
The finite certificate in [PureThirdResidue17.lean](../sims/PureThirdResidue17.lean) checks both this vector and the n>=4 condition by kernel reduction, not native_decide. The independent [exact Python diagnostic](../sims/check_third_residue17.py) compares the accelerated enumeration with literal j,n scans, and verifies the lifted equations on representatives above 10000. Finally all ten choices have T-2J>=-584 (minimum at k=3,v=6), so (9) yields w>=(4d-584)/1152 as claimed.

The test is deliberately necessary, not sufficient: it has not imposed the full third product CRT (6), parity of the remaining common cycles, or later residue gates. These cannot reintroduce any excluded cases. The density bound and finite modulus exclusions are uniform theorems, not numerical experiments on finitely many d.

## Evidence and scope

Lean 4.36.0-rc2: nine named algebraic and finite-check declarations PASS, only propext, Classical.choice, Quot.sound. The analytic beta remainder and the theorem transferring the residue system to collisions are written proofs, not fully formalized. Python: PASS 300 exact rational third-order folded expansions/numerator identities; all 576 even residue representatives, 184 surviving, 436 branches, minimum n=4. No floating-point proof assumption. This extends the two-gate theorem into a new infinite-family exclusion and density restriction. Independent review and external novelty assessment pending; no new original count. 
