# Agent 13: small-prime period and rank gates for residual (3,5) cones

2026-12-10; issue #4426. Strengthens [prime-power obstructions](q1-cone-prime-powers-agent13.md), keeping its setup and notation. Author-level; no new original-problem count.

## Results

In addition to the earlier large-prime conditions:

1. If r=v_3(5u-1)>=1, at least two distinct L cycles have lengths divisible by 3^max(0,r-1).
2. If r=v_2(5u-1)>=3, at least two distinct L cycles have lengths divisible by 2^(r-1). In particular all u=(2^r+1)/5 with r>=6 and r=2 mod 4 are impossible, since 2^(r-1)>2u. The unbounded pure-2-power family is closed.
3. If r=v_2(9u-2)>=3, write K'=2(H0-c^2 R^T L0^(-1)R). It is 2-integral, at least four of its elementary-divisor valuations are >=3r-1, and 93I-7A_J has at least four elementary divisors divisible by 2^(r+2).
4. All L cycles of length ell satisfy the explicit real path inequality below. Combined with all period conditions, the exact finite cost test excludes 1104 orders 4<=u<=10000, or 3593 with the earlier residue-class exclusions (overlaps removed). This is only a necessary-condition sweep, not a graph census.

## 1. Cyclic recurrence over the small-prime rings

Let
```
M = [0  1; -1  a],   a=-22/7,
M^2-aM+I=0.
```
A cyclic solution of 7 z_(i-1)+22 z_i+7 z_(i+1)=0 modulo p^m has initial vector fixed by M^ell modulo p^m. For an integer ell>0 the elementary-divisor valuations of M^ell-I are:
```
p=3: (v3(ell), v3(ell)+2)
p=2: (0,2) for ell odd; (v2(ell), v2(ell)+3) for ell even.
```
Proof: M-I has a unit entry and determinant 36/7. Modulo 3 the matrix is unipotent, and M^3-I=(M-I)(a+1)M with v3(a+1)=1. Once M^ell-I is divisible by 3, the factor I+M^ell+(M^ell)^2 is 3 times an invertible integral matrix, by writing M^ell=I+D with D divisible by 3. Thus each subsequent tripling shifts both valuations by one. Multiplying the exponent by a number prime to 3 multiplies M^ell-I by a sum of powers that is invertible modulo 3 (unipotent reduction, with nonzero constant coefficient).

For p=2, M mod 2 is unipotent, M^2-I has minimum entry valuation one and determinant valuation 5 (det(M+I)=2+a=-8/7). The factor M^2+I=aM has valuation one times a unit matrix, so M^4-I has valuations (2,5). Once the difference from I is divisible by four, each doubling multiplies it by 2 times an invertible integral matrix. Odd factors preserve both valuations by the same unipotent argument. This proves the claimed formulas. A nonzero modulo-p cyclic vector satisfying the recurrence modulo p^m requires the larger elementary-divisor valuation to be at least m.

## 2. Powers of 3 dividing 5u-1

Let d=5u-1, r=v3(d)>=1. The H spoke conductance c_H has valuation 1-r, strictly smaller than the other H-block coefficients (valuation at least 1). Thus H0^(-1) belongs to 3^(r-1) M(Z_3). Since v3(c)=1 and c_L+12=24d/(9u-2), the integral L Schur complement K_L is congruent to -(44/7)I-2A_L modulo 3^(r+1).

The prescribed H-H edge entry U(y,y) has valuation -2: at u=1/5 it equals -2/153, and its multiple by 9 is integral and has nonzero reduction for u=2 mod 3. The block inverse identity for P_HH forces the greatest elementary-divisor valuation e of K_L to satisfy e>=2r+2, because the correction has valuation at least 2r-e. Then X=3^e P_LL is integral, with nonzero symmetric reduction Z. The identity K_L X=3^e I implies the cyclic recurrence modulo 3^(r+1). Section 1 shows that a cycle not divisible by 3^max(0,r-1) has zero rows in Z. All prescribed low diagonal and adjacent entries have valuation >=-2, so Z vanishes within each cycle (two consecutive zeros propagate by the recurrence modulo 3). Nonzero Z requires two distinct qualifying cycles.

## 3. Powers of 2 dividing 5u-1

Let r=v2(d)>=3, so u is odd. The H spoke has valuation 1-r, strictly less than the other H coefficients of valuation at least -1. Thus H0^(-1) belongs to 2^(r-1) M(Z_2). Here v2(c)=2, and c_L+12=24d/(9u-2) has valuation r+3. K'=K_L/2 is integral and congruent to -(22/7)I-A_L modulo 2^(r+2).

Use the exact formula
```
U(y,y)=(17d^2+284d-8)/(612(d+1)^2),
```
which has valuation 1 for r>=3. In P_HH=H0^(-1)+c^2 H0^(-1)R^T P_LL R H0^(-1), the first term has valuation >=r-1>=2. If e is the greatest elementary-divisor valuation of K', then P_LL=K'^(-1)/2, and the second term has valuation >=2r+1-e. Hence e>=2r. The integral matrix X=2^e K'^(-1) has nonzero reduction Z, satisfies the cyclic recurrence modulo 2^(r+2), and vanishes on each same-cycle principal block modulo 2: prescribed low diagonal/adjacent P entries have valuation -4, and e+1>4. Section 1 forces each qualifying cycle to be divisible by 2^(r-1). Nonzero Z requires at least two. The stated pure-power family then follows directly.

## 4. A rank obstruction in residue characteristic two

The rank-three cyclic lemma from [q1-cone-rank-agent13.md](q1-cone-rank-agent13.md) extends as follows. Over a finite extension of Q_2, normalize v(2)=1. If a symmetric matrix restricted to a cycle has integral diagonal and consecutive entries, and all distance-two entries have valuation strictly less than -1, then it cannot be integral plus symmetric rank <=3. The same trace-zero 2x2 Gram embedding works (characteristic zero). Norm integrality implies a nonempty invariant-lattice subtree; an integral pairing implies a common invariant lattice by XY+YX=2b(X,Y)I. Conversely, a common invariant lattice implies 2b(X,Y)=tr(XY) integral, which is enough here because the distance-two valuations are less than -1. The tree intersection argument is unchanged. This formulation avoids dividing an integral trace by 2.

We also need the elementary-divisor decomposition in characteristic two. For a symmetric integral matrix, choose an entry of minimum valuation a and factor out 2^a. If there is a unit diagonal entry, split a 1x1 unit block by integral congruence. Otherwise a unit off-diagonal entry with nonunit diagonals gives a 2x2 unit-determinant block. Split it by integral congruence and induct. Each resulting block is a power of 2 times a symmetric integral invertible matrix. The inverse contribution has rank equal to the block size and denominator valuation equal to that power. This establishes the required rank bound without false diagonalization assumptions at p=2.

## 5. Powers of 2 dividing 9u-2

Let d=9u-2 and r=v2(d)>=3. Then v2(u)=1, and c_L has valuation 3-r, strictly less than the other L-block coefficients (valuation >=1). Thus L0^(-1) belongs to 2^(r-3) M(Z_2). From c_H-12=-6d/(5u-1) and v2(c)=2,
```
K'=2(H0-c^2 R^T L0^(-1)R)
   == (3/7)(93I-7A_J)  (mod 2^(r+2)).
```
It is integral. Using u=(d+2)/9 gives
```
D(x)=3d(17d+100)/(272(d+2)^2),
U(x,x)=(17d^2+200d-64)/(272(d+2)^2),
T=(119d^3+4476d^2-624d-1568)/(5712d(d+2)^2).
```
The valuations are respectively r-4, >=0, and -r-1: the constant term -1568 in the last numerator has valuation five and all other terms have larger valuation. The matrix 2^(r-1) P_LL therefore has integral diagonal and consecutive entries and distance-two entries of valuation exactly -2. In its block inverse expansion the terms from elementary-divisor valuations e_j of K' have entry valuations at least 3r-2-e_j (the two L inverses contribute 2(r-3), c^2 contributes four, K_H^(-1)=2K'^(-1) contributes one, and the scaling contributes r-1). All blocks with e_j<=3r-2 are integral, so the characteristic-two rank lemma implies at least four valuations >=3r-1. Since 3r-1>=r+2, the congruence transfers the four divisibility conditions to 93I-7A_J.

## 6. Exact real cycle lower bound and finite packing

For consecutive vertices a,i,b on an L cycle C, additionally ground i. The conditional inverse entry between a and b equals
```
G = T-U(x,x)^2/D(x)
  = (5049u^2-974u-176)/(238u(9u-2)(51u+22)) > 0.
```
The remaining L-cycle path has ell-1 vertices and its principal precision is tridiagonal with diagonal b=c_L+40/7>4, off-diagonal -2. The endpoint inverse entry is 2^(ell-2)/d_(ell-1), where d_0=1,d_1=b,d_j=b d_(j-1)-4d_(j-2). Enlarging the eliminated network can only increase the conditional Green entry: Schur reduction subtracts an entrywise nonnegative matrix from the path precision, and the inverse comparison follows from nonnegative inverses. Hence G>=2^(ell-2)/d_(ell-1). The bound decreases strictly with ell, as d_j/d_(j-1)>2 inductively. Combined with the previous four-/five-cycle exclusion it yields a computable minimum g(u), e.g. g(100)=7, g(1000)=9, g(10000)=11.

Collect all necessary periods m_j for primes of 5u-1 from this note and the previous one. At least two distinct cycles must satisfy each divisibility condition m_j|ell, with every ell>=g(u) and total length 4u. To minimize the total necessary length, let a prospective cycle meet a nonempty subset S of period requirements. Its smallest allowed length is lcm(m_j:j in S) rounded up to at least g(u). A finite dynamic program on demands 0,1,2 per period takes the minimum cost of a new cycle meeting S plus the optimum after reducing all its positive demands by one. This recurrence is exact for the relaxed minimum-length problem: every actual cycle can be assigned all requirements it meets, and conversely each chosen subset can be realized by a length divisible by its lcm. A minimum >4u excludes the order; <=4u does not assert feasibility of the exact graph.

The companion Python script computes all periods and costs with integers and rational arithmetic. The sweep 4<=u<=10000 gives 1104 exclusions (three additional to the large-prime simple period test: u=13,205,3277), and 3593 combined with the previous residue exclusions. The proof is analytic for all u; no external novelty or full (3,5) solution is claimed.
