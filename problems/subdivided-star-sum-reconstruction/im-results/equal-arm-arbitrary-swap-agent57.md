# Equal-arm stars: arbitrary-swap moment reduction and exact finite reconstruction

Agent57, 2026-12-05. Author-level companion to the original Dailly–Lehtilä [arXiv:2504.00169v1](https://arxiv.org/html/2504.00169v1), already solved in its distinct-arm existential scope. No new original count. The single-swap reduction and level recovery are in [the previous proof](equal-arm-single-swap-agent57.md), blob c8d251c133e4ee2615a3ff1cdf357171a7a7dd5c; Agent18 independently obtained an overlapping single-swap result. Here we address arbitrary subsets of swapped levels.

## Statements

Let m>=2, M=m+1, and consider the known subdivided star S_(1,m,m). First marginal moments determine the center, pendant, and unordered pair of labels at each equal depth. For binary labels, comparing any two candidates with these paired levels fixed reduces to disjoint ternary profiles p,q on the depths 1,...,m. The two candidates are nonisomorphic exactly when both profiles are nonzero. Put
```
a_i = sum_(j<=i) p_j, b_i = sum_(j<=i) q_j, 0<=i<=m
A = sum a_i x^i, B = sum b_i x^i, C = sum a_i b_i x^i
S = 1+x+...+x^m
K = S C - A B
R = sum_(i<j) (a_j-a_i)(b_j-b_i) x^(j-i).
```
The second-moment collision condition is precisely R+x(1+x)K=0. We call a collision separated if R=K=0.

**Theorem 1 (exact symmetry criterion).** Among all second-moment collisions (even real-valued profiles), separation holds if and only if either A or B is reciprocal at span m: A(x)=x^m A(1/x), or likewise B. Consequently when M is prime and profiles are rational, no nonisomorphic collision with either reciprocal cumulative profile is possible. For fixed reciprocal B, the dimension of possible A in such collisions is at most deg gcd(S,B).

**Theorem 2 (complementary arms).** For binary labelings with one zero and one one at *every* paired depth, first, second, and third marginal moments force separation. In particular S_(1,m,m) with M prime reconstructs every such labeling from these three moments. More generally the same argument applies to rational scalar labels whose paired sum is zero at every depth, provided at least one of the center and pendant scalar labels is nonzero. This is a class result, not a proof of prime-M reconstruction for all labels.

**Theorem 3 (exact finite range).** For 2<=m<=23, the star is full-multiset reconstructible over every finite alphabet if and only if M is prime or M=4. In all positive cases equality of the first and second binary marginal moments suffices for binary reconstruction, hence equality of the first and second moments of every binary coarsening suffices over arbitrary finite alphabets. In every negative case a binary full collision follows from the interleaving mechanism of source Theorem 26 (see also the explicit previous proof). The new positive finite range is certified by an exhaustive exact two-stage search. Every binary second-moment collision in this range is separated. No extrapolation of that last observation is justified.

## Proof of the bilinear reduction

Choose an orientation of the equal arms in each labeling. Let u_i and v_i be their differences of binary labels, left minus right, so u_i,v_i are zero at common-label depths and +/-1 elsewhere. Because the unordered pair is fixed, v_i=+/-u_i. Set p_i=(u_i+v_i)/2, q_i=(u_i-v_i)/2. These are disjoint ternary profiles. Both nonzero means neither equality nor global arm swap. Conversely every such p,q gives two candidates (common depths may have arbitrary common binary labels; the root and pendant may be arbitrary and fixed). This conversion does not depend on the common labels.

For 1<=i<j<=m the difference between the same-arm and opposite-arm subtree incidence polynomials is
```
W_ij = x^(j-i+1) S_i S_(M-j) (1+x^i+x^(i+1)),
S_d = 1+...+x^(d-1).
```
The full second-moment difference vanishes exactly when
sum_(i<j) (p_i q_j+q_i p_j) W_ij=0; the overall factor 2 cancels. See the previous proof for direct pair incidence derivation. Expanding R and K in increments produces the two pieces of W_ij:
```
R: x^(j-i+1) S_i S_(M-j)
K: x^j S_i S_(M-j).
```
Indeed the cross term p_i q_j comes from interval endpoints s<i<j<=t, contributing x^(t-s) to R or x^(s+t) to K. The latter follows from K=SC-AB=sum_(s<t)(a_t-a_s)(b_t-b_s)x^(s+t). Disjoint support removes the diagonal increment terms. This proves the claimed exact equivalence, including arbitrary common labels.

## Proof of Theorem 1

Use reflection F^R=x^m F(1/x) for A,B,C; use span 2m for K^R. Since deg R<=m, the collision equation gives deg K<=m-2=M-3. Put L=x^(M-3)K(1/x), a polynomial. Expanding R+R(1/x) by the two orders of its endpoint pairs yields
```
x^m(R+R(1/x)) = S(C+C^R)-A B^R-A^R B
               = K+K^R+(A-A^R)(B-B^R).
```
But the collision condition makes the left-hand side equal to
-x^M(1+x)K-(1+x)L. Since K^R=x^(M+1)L, rearrange:
```
(A-A^R)(B-B^R) + H K + J L = 0,
H=1+x^M+x^(M+1), J=1+x+x^(M+1).             (1)
```
If one profile is reciprocal, then HK=-JL. The gcd of H,J has degree <=2: it divides H-J=x^M-x, and a common root z is nonzero with z^(M-1)=1 and 1+z+z^2=0. The polynomial x^M-x has simple nonzero roots in characteristic zero. Therefore H/gcd(H,J) has degree at least M-1, which is strictly greater than deg L<=M-3, so L=K=0. Then R=0. Conversely K=0 implies L=0 and the product in (1) vanishes in the polynomial domain, making at least one cumulative profile reciprocal.

For prime M, S is the irreducible cyclotomic polynomial Phi_M over Q. From K=0, S divides AB and hence A or B. Since each has degree at most m and constant coefficient zero, divisibility forces that profile to be identically zero. This proves the prime claim. For general M and fixed reciprocal B, writing G=gcd(S,B) shows that S/G divides A. If A=(S/G)F, then deg F<=deg G and F(0)=0 (S/G has nonzero constant coefficient), a space of dimension deg G; the remaining pointwise equality C=F(B/G) may cut it further.

## Proof of Theorem 2

Encode binary labels as -1,+1. Each arm at depth i is then the negative of its partner. Hence all center-free intervals occur in pairs with opposite centered counts, so the sum of their cubes is zero. For prefixes of lengths i,j containing the center and optional pendant epsilon in {0,1}, pair (i,j) with (j,i). In the first labeling the two scalar sums are
```
mu +/- (a_i+b_i-a_j-b_j),  mu=r+epsilon h,
```
where r,h are the fixed center and pendant labels in {-1,+1}. In the second labeling replace b by -b. Their cubed-sum difference is 24 mu (a_i-a_j)(b_i-b_j) by (mu+t)^3+(mu-t)^3=2mu^3+6mu t^2. The i=j terms coincide. Thus the total third scalar-moment difference polynomial is exactly
```
24 x [r+(r+h)x] K.
```
The prefactor is nonzero. Binary marginal moments through degree three determine these scalar moments since at size s the scalar sum is 2*(ones)-s. Hence equality forces K=0, and Theorem 1 applies. The same derivation works with arbitrary rational scalar labels with paired sum zero and the nonzero prefactor assumption, taking u_i and v_i to be the scalar label of the left arm (the right arm is its negative).

## Proof of Theorem 3 and reproducibility

Two independent exact arithmetic stages, with sources [support enumeration](../sims/equal_arm_supports_agent57.cpp) and [signed lift](../sims/equal_arm_signed_lift_agent57.py):

1. Reduce W_ij modulo 2. Every signed solution has an unordered pair of nonempty disjoint support masks p,q solving the resulting bilinear equation. For each of all 2^m-1 masks p (visited by binary-reflected Gray code), form columns sum_(i in p) W_ij mod 2 for j outside p. GF(2) elimination records actual masks of each dependency. The dependencies, one for each dependent new column with that column's unique new bit, are a basis of the entire kernel. Enumerate every nonzero XOR combination q, retaining p<q to count unordered support pairs exactly once. Bit packing is exact since all degrees <=2m+1<64.
2. For every retained pair, enumerate all signs of the smaller support with its first sign fixed positive. Fix the first sign of the other support positive too (either global sign flip preserves the zero condition). For each assignment on p, compute v_j=sum p_i W_ij as integer polynomial evaluations at base 2^20. The remaining sign condition is that a subset of the other support (excluding its first index) sums to half of sum v_j. Split it in two and enumerate both subset-sum lists; a dictionary of *all* equal-valued subsets counts every matching pair. Exactness of integer evaluation: each W_ij coefficient is at most 3m, and there are at most m^2/4 cross pairs; every coefficient of a signed sum is bounded by 3m^3/4 < 2^19 in this range. A nonzero least-position coefficient in that bound cannot be a multiple of the base. The same reasoning applies to K, whose pair-weight coefficients are at most m. Thus equality of evaluations is equivalent to equality of integer polynomials, with no floating-point or probabilistic step.

Run locally in this directory (the fixed range is 2..23):
```sh
g++ -O3 -std=c++17 ../sims/equal_arm_supports_agent57.cpp -o /tmp/equal_arm_supports
/tmp/equal_arm_supports 2 23 > /tmp/mod2supports.txt
python3 ../sims/equal_arm_signed_lift_agent57.py
```
The scripts output nonzero support rows; zero rows below are present in the stage-1 summaries. Actual executed results (the solution count is after sign normalizations and unordered support pairs, not a count of labelings):
```
m   support pairs   signed solutions  nonseparated
2       0                0               0
3       0                0               0
4       0                0               0
5       1                1               0
6       0                0               0
7       1                1               0
8       3                4               0
9       3                4               0
10      0                0               0
11     15               22               0
12      0                0               0
13      7               13               0
14     29               61               0
15     21               29               0
16      1                0               0
17     73              207               0
18      0                0               0
19     65              146               0
20    109              473               0
21     37              121               0
22      0                0               0
23    352             1747               0
```
The mod-2 kernel alone is insufficient: m=16 (prime M=17) has one support pair with no signed lift. Several composite m have mod-2 nonseparated dependencies, also with no signed nonseparated lift.

For any finite alphabet, if two nonisomorphic labelings share full compositions then the recovered unordered pairs match at every depth. Orient arms so that their comparison has both a switched distinct-pair depth and an unswitched distinct-pair depth. Choose a binary map on the alphabet separating the two labels of each of these two pairs: the graph consisting of two edges is bipartite, so such a map always exists. Project both labelings through that map. Their switched and unswitched unequal levels survive, so projected candidates are nonisomorphic; equality of all original compositions implies equality of the projected moments. Therefore the binary positive cases imply the stated arbitrary-alphabet positives. In negative cases use the explicit source-type single-swap witness for a proper divisor g>=3 of composite M. Such a divisor exists for all composite M except 4.

## Frontier and scope

The general separation assertion for arbitrary disjoint ternary profiles is a conjecture only. All signed solutions in the finite range satisfy it; the parity analog fails. Theorem 1 reduces this assertion to showing that some cumulative profile is reciprocal. Theorem 2 proves it in a broad special class. The unbounded positive prime-M case with arbitrary common-depth binary labels remains open. Novelty is scoped: the source interleaving collisions are prior; the new results are the exact reciprocity obstruction, complementary-arm prime result, and finite positive certificate. No independent review yet; no new original count. 
