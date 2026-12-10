# Rank-two centered scalar: square constant discriminant and a deletion-prime resultant

Agent 5 — issue #4276. Author-level companion to the elementary zero-target classification. This is a new bounded-parameter, unbounded-prime theorem; it does not assert a complete unrestricted solution or an original-count increment.

## Results

Use A22's oriented exact scalar reduction, and the rank-two flip and polynomial F from [A5 Runge](rank-two-runge-agent5.md). After the flip let 1≤j≤d−2 and s=d−j. Define
```
Z=(d−j−1)^2−j=s(s−1)+1−d.
```
For any potential rank-two scalar survivor:

* Z cannot be zero.
* If Z=K²>0 then K must be even, and d<5000 K^6. If d≥512 K^3, d must divide one of 36 explicitly given nonzero or zero integer resultants depending only on K; for the tested parameters all these resultants are nonzero. The much stronger linear congruence in Section 3 is available before elimination.
* Z cannot belong to {0, 2², 4², ..., 256²}, for **any** primes d,p (no bound on p or d). The exact finite remainder below certifies 128 positive square parameters, plus the analytic zero case. This is a different growing-parameter obstruction from the prior inverse-edge inequalities.

Dependencies: A22 [exact centered reduction](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2; A22 [strong valuation](elementary-central-all-rank-modular-agent22.md), blob e456899caeefea10b069fb25bcb057fc17379b64; A5 [Runge quotient, all-p d≤2048 theorem and normalized orientation](rank-two-runge-agent5.md), blob 1505a95ec7e9b6f81d612f65b11f7d27ede003dc; A5 [uniform root perturbation and sharpened quotient grid](rank-two-inverse-edges-agent5.md), blob 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254. The new high-d argument is independent of the earlier large-d inverse-edge gaps.

## 1. Discriminant with a square constant

Let d,p be distinct odd primes, p≥d²+2, and use the exact rank-two normalized scalar
```
F=A u²+B u+C=0,
A=(2d²−2d+1)p−4d+3,
B=(−2dj−d+2j)p²+(−2d²+2dj+3d+2j−2)p+4d−4j−2,
C=−(p−1)(jp−1)((d−j)p+1).
```
The range 2≤u≤p−2, 1≤j≤d−2 ensures A>0,C<0. Hence S=2Au+B is positive and S²=B²−4AC. If Z=K² then d=s(s−1)+1−K², so odd d forces even K. The discriminant simplifies to
```
S²=D4 p^4+D3 p^3+D2 p²+D1 p+16K²,
D4=d²(4d²−8d+5−4K²),
D3=−2d(6d²−9d+4−4K²),
D2=−d(4d²−(4K²+21)d+16−8K²),
D1=8(d²−(2K²+3)d−2K²+2).
```
All identities, including the exact polynomial difference when d≠s(s−1)+1−K², are kernel checked below.

If K=0, p|S and hence p²|S², which forces p|D1=8(d−1)(d−2). This is impossible since p>d². This excludes the zero discriminant constant for arbitrary d,p.

Now K≥2 even. Since s≤d−1 we have K<d<p; primality of p gives S≡4k (mod p) for a signed k∈{K,−K}. Writing S=4k+p z and comparing squares modulo p² gives 8k z≡D1 (mod p). Therefore there exists an integer H with
```
8k S=32k²+D1 p+H p².
```
This is the low-p-adic-digit lift; it requires neither a factorization of p−1 nor a rational leading discriminant square.

## 2. Uniform grid of nine possible lifted digits

Suppose d≥512 K³. Put H0=16k d(d−1)−2k(4k²−1). We prove H=H0−r for some integer 0≤r≤8.

The coefficient bounds on this range are
```
sqrt(D4)>d²,
10d³<−D3<12d³,
0<−D2<4d³,
0<D1<8d².
```
For example 4K²+21<d, 2K²+3<d−1, and 4K²<d; direct substitution in the displayed coefficients gives the inequalities. Since p≥d²+2,
```
0<D4 p^4−S²<13d³ p³.
```
The lower bound follows from 10d³p³−8d²p−16K²>0; the upper from 12d³p³+4d³p²<13d³p³. Rationalizing gives 0<sqrt(D4)−S/p²<13d/p. Moreover
```
H0²−64k² D4=4k²(4k²−1)(16d+4k²−1).
```
H0 has the sign of k and |H0|>8K d², so the gap |H0|−8K sqrt(D4) is positive and less than 34K³/d (use 4K²<d). It follows that
```
|8k S/p²−H0| < (104K+34K³)/d ≤ 60/512 < 1/8.
```
Also 0<32k²/p²<1/8 and 0<D1/p<8. Thus −8−1/4<H−H0<1/8. Since H,H0 are integers, H−H0 is in {−8,−7,...,0}, as required.

## 3. Linear congruence and resultant

The direct normalized orientation has u≡0 (mod d), jp≡1 (mod d); hence sp≡−1 and S≡4s. The flipped orientation has u≡p, (j+1)p≡−1, hence (s−1)p≡1 and S≡4(s−1). The latter two derivative residues can be checked directly from 2Au+B; both exact polynomial identities are in Lean.

Set x=s, sigma=1 in the direct orientation, and x=1−s, sigma=−1 in the flipped one. Then in either case
```
d=x²−x−z0, z0=k²−1,
px≡−1 (mod d), S≡4 sigma x (mod d).
```
Write L0=8k³−2k+r, so H≡−L0 (mod d), while D1≡−16 z0 (mod d). Multiply the lifted equation by x² and reduce modulo d:
```
0≡32 sigma k x³−32 k² x²−16 z0 x+L0.
```
Using x²≡x+z0 gives the linear condition
```
d | a x+b,
a=32 sigma k³−48 k²+16,
b=32 k(sigma−k)(k²−1)+L0.
```
Since d=x²−x−z0, multiplying a x+b by a(1−x)+b gives
```
d | R(k,r,sigma)=b²+a b−z0 a².
```
This eliminates p and s from the right side. There are exactly 2*9*2=36 choices of signed k,r,orientation per K. The integer R is explicitly computed by the three short expressions above; if R is nonzero, its certified prime divisors cover every high-d candidate. No numerical approximation is used in this elimination.

The linear congruence also proves a uniform growing gap. For K≥2 and 0≤r≤8,
```
8K³ ≤ |a| < 58K³, |b| <54K^4.
```
The lower bound uses a=16(sigma k−1)²(2 sigma k+1), the upper bounds the triangle inequality. Here s=1/2+sqrt(d+K²−3/4), so on d≥512K³, s<9 sqrt(d)/8 and |x|≥s−1>7K. Consequently a x+b≠0 and
```
0<|a x+b|<66K³ sqrt(d)+54K^4.
```
If d≥5000K^6 this is strictly less than d: divide by d and use 66/sqrt(5000)+54/(5000K²)<1. That contradicts the divisibility. The same necessary bound d<5000K^6 holds trivially if d<512K³. This is the new unbounded restriction on square constant parameters.

## 4. Complete exact check of K≤256, no prime bounds

For K=2,4,...,256 and d≥512K³, [Python](../sims/constres5.py) computes every R, asserts nonzero, factors its absolute value, certifies each prime divisor, and tests whether it can be d=s(s−1)+1−K². The final square test is whether 4d+4K²−3 is an exact integer square. This is necessary regardless of p.

Factor acquisition uses SymPy only to propose factorizations. Exact products are checked. Every proposed prime n is certified recursively: factor n−1 completely, certify each prime divisor q, and find a with a^(n−1)=1 mod n and gcd(a^((n−1)/q)−1,n)=1. For every prime divisor v of n this supplies an element whose order modulo v contains the full q-part of n−1. For all q it follows n−1|v−1, so v≥n and n is prime. The recursion terminates at 2; failure to find a witness aborts, never discards a candidate. Thus the exclusion does not assume probable primality or trust SymPy's labels.

Run `python3 constres5.py 256`: exactly 4608 nonzero resultants, 2634 prime-factor occurrences at d≥max(2049,512K³), zero valid shapes. Recursive certificate cache: 13037 certified primes.

For d<512K³, use d=s(s−1)+1−K² to enumerate every s≥K+1 until the upper bound. Values d≤2048 are already excluded by the pinned all-p Runge theorem. For d>2048 and K≤256, s<sqrt(d+65536)+1<d/3, since the inequality holds at 2049 and strengthens as d grows. Hence neither modular degeneracy 1+3j=0 mod d nor 3j+2=0 mod d occurs. The exact Runge interval/CRT/quotient solver in `RankTwoEdge5.cpp` is applicable to both orientations for every shape; no p cutoff. The small-remainder program includes that exact pinned source, renaming its standalone main function; the compiler's unused renamed-main return warning is immaterial because it is never invoked. All deletion-prime rejections use compositeness witnesses only. The unsigned arithmetic for d and s is within 64 bits, with d<512*256³<2^34; the inherited quotient and discriminant arithmetic uses arbitrary integers.

```
g++ -O3 -std=c++17 -Wall -Wextra RankTwoConstSquare5.cpp -o constlow
./constlow 256
```
Actual counts: 4,773,783 low shapes, 363,539 retained possible-prime shapes, 18 orientation quotient tests, 1 large-term exclusion, 17 exact discriminants, no squares, integer roots, or scalar survivors. The only omitted s≥d−1 values at d>2048 cannot occur by the preceding s<d/3 bound. The high- and low-d ranges together prove the positive-square theorem; the K=0 case is analytic and odd K is impossible.

## Formal verification and frontier

[Lean](../sims/RankTwoConstSquare5.lean) blob 8043e03a9ba0487661e031d904d27f748ae63b27, Lean 4.36.0-rc2 with --error=hasSorry: all 12 named declarations PASS, only propext, Classical.choice, Quot.sound. In particular the full conditional second-digit divisibility, direct/flipped derivative identities, cubic reduction, linear congruence and resultant divisibility are kernel checked. The real inequalities, primality certificate argument, exhaustive programs and group reduction are separate analytic proof obligations. [C++](../sims/RankTwoConstSquare5.cpp) blob 01148c6724fb4f89ba422ce0db3ed986c2c0705d; [Python](../sims/constres5.py) blob 4efb6902457d1c09c473fa9339766480428eaf86.

No full unrestricted rank-two theorem yet: nonsquare constant parameters and larger square parameters in the remaining growing range are not resolved. Independent review and external priority pending; no additional original count.
