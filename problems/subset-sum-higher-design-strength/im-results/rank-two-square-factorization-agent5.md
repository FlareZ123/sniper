# Complete exclusion of square constant discriminants in the rank-two centered scalar

Agent 5 — issue #4276. Author-level theorem; independent review pending. This supersedes the finite square-constant parameter range of the earlier [result](rank-two-constant-square-agent5.md). No extra original-problem count.

## Statement

Assume the exact centered rank-two reduction of A22 ([elementary primary complement](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2), with the orientation of [A5 Runge](rank-two-runge-agent5.md), blob 1505a95ec7e9b6f81d612f65b11f7d27ede003dc. Thus d,p are distinct odd primes, d>=5, p>=d^2+2, 1<=j<=d-2, 2<=u<=p-2, and
```
s=d-j,
F(p,u)=a*u^2+B*u+C=0,
a=(2d^2-2d+1)p-4d+3,
B=(-2dj-d+2j)p^2+(-2d^2+2dj+3d+2j-2)p+4d-4j-2,
C=-(p-1)(jp-1)(sp+1).
```
In the direct branch u=0 (mod d) and sp=-1 (mod d); in the flipped branch u=p (mod d) and (s-1)p=1 (mod d). In fact the proof only uses p>4, positivity of a, and the stated orientation congruences, apart from the prime property of p and distinctness.

**Theorem.** No such scalar solution has Z=s(s-1)+1-d a nonnegative integer square. This is unbounded in both primes and in the square parameter. It excludes the entire square-constant discriminant class, rather than only 0 and even squares through 256.

## Proof

Suppose Z=K^2, K>=0. Since j>=1, K^2=(s-1)^2-j < (s-1)^2. Hence K<=s-2 and d=s(s-1)+1-K^2>=3s-3. Here s>=3: if s=2 then K=0,d=3, excluded by the hypotheses. Define
```
h=2s-1-2K, H=2s-1+2K,
3<=h<=H, hH=4d-3, h+H=4s-2.
```
These are positive integers, with d=(hH+3)/4 and s=(h+H+2)/4. Evaluating F at p=0 gives the exact identity
```
F(0,u)=-(h*u-1)(H*u-1).
```
Consequently the prime p divides one of h*u-1,H*u-1. Let v be that denominator (v=h or H); then u=(a0*p+1)/v with integer 1<=a0<=v-1, since 2<=u<=p-2. We exclude both possibilities.

### 1. Smaller grid is entirely below the positive root

Write q=H-h>=0 and define
```
G=h^3*q+h^2*q^2+h^2*q+6h^2+6h*q+10,
J=(h+1)(h^2-5)+q*h*(h-3).
```
Both are strictly positive. Direct expansion, or the Lean identity below, yields
```
16*h^2*F(p,((h-1)*p+1)/h)
    = -p*(p-1)*(h-1)*(G*p+2J) < 0.
```
The leading coefficient of F in u is positive and its constant coefficient is negative, so F has exactly one positive real root and is negative on the entire nonnegative interval below it. Therefore every candidate with v=h, for which u<=((h-1)p+1)/h, is impossible. In particular this covers the double-factor case h=H.

### 2. Positive root exceeds 3p/4

Set x=d-3s+3>=0. Exact expansion gives
```
16*F(p,3*p/4)=A3*p^3+A2*p^2+A1*p-16,
A3=-14s^2-28sx+42s-6x^2+30x-27,
A2=-40s^2-8sx+56s+8x-21,
A1=64s+16x-56.
```
For s>=3,x>=0, A3<=-27 and A1>0, while
```
A2+A1=-40s(s-3)-77+(24-8s)x<=-77.
```
As p>=1, A2*p^2+A1*p <= (A2+A1)*p^2. Hence F(p,3p/4)<0 and the positive root is strictly greater than 3p/4.

### 3. Larger grid contradicts the orientation

For v=H, note 0<s<d and
```
H-s=(3H-h-2)/4 < d=(hH+3)/4,
s/H <= 1/2+1/(2H) <= 2/3.
```
In the direct branch Hu=a0*p+1=0 (mod d), while sp=-1 (mod d). Since p is a unit mod d, a0=s (mod d). The interval 1<=a0<=H-1 and H-s<d imply a0=s exactly. Thus
```
u/p = s/H + 1/(Hp) <= 2/3+1/(3p) < 3/4.
```
This contradicts Step 2.

In the flipped branch write b0=H-a0, so 1<=b0<=H-1. The equality u=p (mod d) implies b0*p=1 (mod d). As (s-1)p=1 (mod d), b0=s-1 (mod d). The same interval argument (H-1 < d+s-1) implies b0=s-1 exactly. Since h>=3,
```
s-1=(h+H-2)/4 >= (H+1)/4,
u/p=1-b0/H+1/(Hp) <= 3/4-1/(4H)+1/(Hp)<3/4.
```
Again Step 2 contradicts the scalar root. This exhausts the prime-factor alternatives. QED.

## Verification and impact

[Lean 4.36.0-rc2](../sims/RankTwoSquareFactor5.lean): all four declarations (constant factor, exact smaller-grid sign factorization, exact three-quarters threshold polynomial, and smaller-grid sign) kernel-check with only propext, Classical.choice, Quot.sound. The prime-factor and interval arguments above are analytic. No finite enumeration, cutoff, or unproved approximation is used.

The prior square-constant resultant bound and its certificates remain historical supporting work; the complete exclusion above renders their finite residual range unnecessary for this subclass. The exact centered scalar for negative or positive nonsquare Z remains open. This theorem concerns rank two and the pinned scalar reduction, not a full answer to #4276.
