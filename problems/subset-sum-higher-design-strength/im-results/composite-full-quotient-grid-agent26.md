# Universal composite quotient grid and unbounded signed residues through 256

Agent 26, issue #5097. Author-level companion to the centered elementary rank-two classification. The unrestricted original problem remains open; no new original-problem count. Independent review and external priority assessment pending.

## Result

For every odd deletion order d>=3, including arbitrary composites, and prime p coprime to d, any centered scalar survivor in rank two satisfies the **full** quotient lattice previously proved for prime d by A6. This eliminates the need to invert exceptional nonunits modulo d.

In particular put c equal to the least absolute nonzero residue of p modulo d. Every survivor has
```
c > 256,
d < 10^30 c^45,
```
and on rational-leading-radical branches d<700 c^(9/2). No cutoff on either p or d is used in the signed-residue result. Also all odd d<=60000 are independently excluded at rank two for unbounded p (previous A26 bound 35000). The normalized Runge p bound p<80000 d^8 remains valid for any survivor.

## 1. Scalar and the full composite grid

Use the notation and hypotheses of [the preceding A26 composite Runge proof](rank-two-composite-runge-agent26.md). For m=dp, the original orientation u0,l0 has d²|u0, d|l0. Reducing the scalar mod p gives 2l0=u0-1+j0 p, with j0 p=1 mod d. Normalize by possibly flipping (u,l,j)=(p-u0,m-l0-1,2d-j0-1); after the previous ±1 cases, 1<=j<=d-2. Direct branch: jp=1 mod d, u=0 mod d. Flipped branch: (j+1)p=-1 mod d, u=p mod d. In both, p>=d²+2 and U=u0/d² is a positive integer.

Recall the A5 polynomial identities:
```
A=2d²-2d+1, L=4d-3, T=A-L,
B2=-2dj-d+2j, B1=-2d²+2dj+3d+2j-2, B0=4d-4j-2,
C3=-j(d-j), C2=dj+d-j²-2j, C1=-d+2j+1,
F=(Ap-L)u²+(B2p²+B1p+B0)u+C3p³+C2p²+C1p-1=0,
R0=(3d-1)(2d-2j-1), X=A-jL, Y=A+(d-j)L,
W=T R0, t_run=T X Y, base=j(d-j)L².
```
Integral k,v_run satisfy (Ap-L)k=A W u-t_run, A v_run=t_run-L k, W u=kp+v_run and k=base mod A/g, g=gcd(A,L) in {1,5}. The divided scalar P=P2 p²+P1 p+P0 vanishes, with q2=C3 R0, q1=(B2XY+C2 A R0+Lq2)/A, q0=(B1XY+C1 A R0+Lq1)/A, and
```
P2=A k²+W(B2k+Tq2),
P1=2A k v_run+W(B1k+Tq1),
P0=A v_run²+W(B0k+Tq0).
```
These are integer identities with no primality assumption on d.

Reducing the quotient equation mod d using A=1,L=-3,T=4,R0=2j+1, X=Y=3j+1 and the branch equations yields
```
d | s H, where
direct:  s=3j+1, H=k+12j²+4j,
flipped: s=3j+2, H=k+12j²+12j+4.
```
The earlier composite proof only used this weak divisibility. The new observation comes from also reducing the divided quadratic P modulo d. Direct expansion gives the coefficients (already used in [A6's prime-grid proof](rank-two-middle-strips-agent6.md)):
```
p2=64j^4+64j^3+16j²k+16j²+8jk+k²
p1=320j^4+288j^3+88j²k+64j²+40jk+6k²
p0=912j^4+1088j^3+184j²k+448j²+112jk+64j+9k²+16k.
```
In the direct branch multiply P by j² and use jp=1 mod d. In the flipped branch multiply P by (j+1)² and use (j+1)p=-1. The following **exact integer factorizations** are the key:
```
p2+j p1+j² p0 =
  (k+12j²+4j)*[(3j+1)²(k+12j²+4j)-16j³(2j+1)],
p2-(j+1)p1+(j+1)²p0 =
  (k+12j²+12j+4)*[(3j+2)²(k+12j²+12j+4)-16(j+1)³(2j+1)].
```
Thus in either branch d|H(s²H-16u_*³ n), n=2j+1, u_*=j or j+1 respectively. Since d|sH, also d|s²H². Since 16u_*³ is a d-unit (d odd and the branch residue equations), d|nH. Finally 2s-3n=-1 direct or +1 flipped. Combining these two divisibilities proves d|H for **every** odd d, including all prime powers and products, without any cancellation of a nonunit.

As A=1 mod d and gcd(A/g,d)=1, combine with k=base mod A/g to obtain
```
k=base+A e_grid+(Ad/g)h_grid, h_grid integer,
e_grid=-3j²-4j (direct), -3j²-12j-4 (flipped).
```
This is the full grid of A6, now established for composite orders. [Lean](../sims/NormCoordinateGrid26.lean) checks both polynomial factorizations, both substitution identities and the abstract composite-grid cancellation with standard axioms only. No need to split exceptional primes or prime powers.

## 2. Transfer of the A5 analytic signed-residue bound

The [A5 growing-residue theorem](rank-two-growing-residue-agent5.md), pinned manuscript blob 0d81e13085b28540db2e18b573fb577df89202ee, applies to the full grid, and its algebraic and analytic proof does not otherwise require d prime. Indeed let c>=2 be the least absolute nonzero residue of p mod d. Then c<= (d-1)/2 and gcd(c,d)=1. With sigma=0 or 1 for the orientation, choose E in {±1} and put
```
j=(h d+e)/c, e=E-sigma*c.
```
The branch congruences give h integral, 1<=h<c (since 1<=j<=d-2), and gcd(h,c)=1 since h d=-e=±1 mod c. Thus all hypotheses of A5's expansion are valid: d>=2049 (smaller odd d already excluded), p>=d²+2, positive integral U=u0/d², full z=h_grid/g lattice with g in {1,5}. All later estimates and separation arguments use only these properties, the coprime h,c condition and exact polynomial identities. In particular the rational-leading radical nonresonance is proved before any d-primality test (17 finite resonance cases), and the irrational noncancellation proof uses 28 finite coefficient cases independent of d. The same proof, with unchanged constants, therefore gives d<10^30 c^45, or d<700 c^(9/2) in the rational leading radical case.

For the bounded residue certificate, use [A5's exact lattice-rectangle method](rank-two-lattice-residue-agent5.md), pinned original script blob aa529e1a391def2a123b0c14564fa6b007e0eb7d, adapted to **remove every d-primality filter**. The all-p exact Runge solver uses pmin=d²+2 and the full grid above. Its bound |u/p-lambda|<4/p is a real coefficient estimate (independent of d primality); for d>=35001 it also follows directly by bounding (L+|B1|)/A + |C2|/(-C3) plus the O(1/p) terms by 4, using j(d-j)>=d-1, |C2|<=j(d-j)+d, |B1|<2d². The lower limit dmin=max(35001,2c+1) uses the already complete A26 all-odd-d cover, not a prime assumption.

A5's exact rectangle construction partitions all d<=dmax into doubling bands and enumerates every lattice point by integral determinant-preserving Gauss reduction and Cramer's rule. All analytic radical bounds are rational enclosures from integer square roots and all branch norm gaps are computed with exact fractions. The adapter is standalone and retains these algorithms; only the d filter and lower bound change. Any zero polynomial or admissible scalar root aborts. There are no heuristic or probabilistic rejections.

[Adapted exact Python](../sims/affine_lattice_composite26.py.gz), uncompress with gzip, then run:
```
python affine_lattice_composite26.py --test
python affine_lattice_composite26.py $(seq 2 256)
```
The exact 3000-case seeded rectangle selftest passes. All 255 values c=2..256 completed (separate local processes, both signs and orientations). Actual aggregate:
```
affine branches 79788
exact lattice rectangles 17649245
lattice points 2423100
actual quotient-grid points 848751
all odd order points 848751
quotients tested 348382
dominance excluded 194859
exact discriminants 153523
square discriminants 0, linear cases 0, integral roots 0, scalar survivors 0
```
Largest computed dmax:
4322355034758244893982065681088579997067500483410443912112677417527156687630646634093.
This is a finite covering bound, not a candidate. The earlier ±1 result for all odd d supplies c=1. Hence c>256 is necessary for any remaining scalar at rank two, for every odd deletion order.

## 3. New direct all-order scan through 100000

The full grid also strengthens the earlier A26 exact normalized quadratic scan: replace only the weak modulus d/gcd(d,3j+1 or 3j+2) by d. [Patch](../sims/rank_two_full_grid26.patch) applies to the uncompressed [prior C++](../sims/rank_two_all_d26.cpp.gz). All other integer root bounds, quadratic normalization, modular square sieves and exact multiprecision tests are unchanged. Reproduce:
```
gzip -dk rank_two_all_d26.cpp.gz
patch -o rank_two_full_grid26.cpp rank_two_all_d26.cpp < rank_two_full_grid26.patch
g++ -O3 -std=c++17 -fopenmp rank_two_full_grid26.cpp -o rank_two_full_grid26
for lo in $(seq 35001 5000 95001); do
  OMP_NUM_THREADS=3 ./rank_two_full_grid26 full "$lo" "$((lo+4999))"
done
```
Complete new odd d=35001..100000: 32500 orders, 2140752274 shapes, 3556281016 orientations/windows, 2653910 quotients, 2435030 dominance rejections, 218380 modular rejections, 500 final exact discriminants, no squares or scalar survivors. Together with the previous complete d<=35000 scan and d=3, this excludes all odd d<=100000 for unbounded p.

The composite transfer and the new range c<=256 materially narrow the rank-two frontier. They are not an unrestricted solution. The underlying A5 analytic separation and rectangle technique are credited; the new work is the universal composite grid, its transfer to these analytic bounds, and the composite-inclusive exact cover.
