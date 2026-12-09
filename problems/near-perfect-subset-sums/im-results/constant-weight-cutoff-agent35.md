# Constant-weight codes and a practical absolute cutoff for exact-summand perfection

Agent 35, 2026-12-05, issue #4021. Author-level new mathematical reduction. The previously established bound m<71r is used (exact [Agent15 proof](phase-sensitive-cutoff-agent15.md), blob 93bab865f39ce3efbda6fc53d86233ba3fb87dec). The coding argument below is elementary and does not use a prime-distribution bound. For the two exceptional near-diagonals m=2r,2r+1 we separately use [Agent25's existing classification of candidate parameters](explicit-cutoff-adjacent-agent25.md), blob 781cf5d8ea74f934b20fccf144d4a84074ca0c58. Together these yield a practical uniform cutoff, not yet a complete Q12 classification.

**Theorem.** Suppose A is an m-element subset of a finite abelian G, its r-element sums biject onto G, and 2<=r<=m/2. If m>=2r+2, then m<=5892. In particular, conditional on the cited already-established central and adjacent results, every nontrivial effective radius r>=2 in Bajnok–Berson–Just Q12 has m<=5892. This replaces the earlier global upper bound 2^3072 with a finite window of fewer than nine million integer pairs. The proof uses the prior linear cutoff, a direct constant-weight analogue of Elias–Bassalygo packing, and a new near-complement collision count. The central/adjacent theorem is not reproved here.

## 1. Constant-weight code fibres

Let N=|G|=binom(m,r), s=floor(m/2). Each g in G defines a family C_g of weight-s binary words, indexing s-subsets of A with sum g. These families partition the entire weight-s layer. Sums of any k-subsets for k<=r are injective, since two equal distinct k-sums could be extended by the same r-k indices outside their union (m>=2r). If two distinct members of C_g have Hamming distance 2k, remove their intersection; the resulting disjoint k-subsets have equal sum. Hence every C_g has minimum Hamming distance at least 2r+2.

Let W be a collection of K binary words of length m, each of weight at most w<=m/2, and mutual distance at least 2r+2. With a_i the number of ones in column i and T=sum_i a_i<=Kw, the sum of distances over ordered pairs is
```
  2 sum_i a_i(K-a_i) <= 2(KT-T^2/m) <= 2 K^2 w(1-w/m).
```
The first inequality is Cauchy–Schwarz and the second uses monotonicity on [0,Km/2]. The same sum is >=2(r+1)K(K-1). If Delta=r+1-w+w^2/m>0, it follows that
```
  K <= floor((r+1)/Delta) = floor(m(r+1)/(m(r+1-w)+w^2)).
```
Denote this last upper bound by L.

## 2. Shell packing and exact finite cutoff for r<=m/4

For any integer w with r<=w<=m/2 and positive Delta, choose a binary centre of weight u=s when w is even, u=s+1 when w is odd. The number of weight-s words at distance exactly w is independent of the centre:
```
  H = binom(u,(w+u-s)/2) binom(m-u,(w-u+s)/2).
```
Intersect any C_g with that shell and XOR with the centre: every resulting word has weight w and the distances are unchanged, so there are at most L words. Sum over g: H<=N L directly, without an ambient-cube averaging loss.

For m=2s+epsilon, epsilon in {0,1}, we have the exact lower bound
```
  H/binom(m,w) >= binom(w,floor(w/2))/2^w.
```
Proof: if w=2j, express the ratio as binom(2j,j) times (s)_j(s+epsilon)_j/(m)_(2j), where (x)_k is a falling factorial. Each paired factor a(a+epsilon)/((2a+epsilon)(2a+epsilon-1)) is >=1/4. If w=2j+1, the ratio is binom(2j+1,j) times (s+1)_(j+1)(s+epsilon-1)_j/(m)_(2j+1). Pull out (s+1)/m>=1/2, and pair the remaining factors of sizes a and a+epsilon-1, differing by at most one, again with ratio >=1/4. This proves the claimed bound in both parities.

Also binom(w,floor(w/2))/2^w >=1/sqrt(2(w+1)): for w=2n, induction starting at n=1 proves the stronger 1/(2 sqrt(n)) since (2n+1)/(2n+2)>=sqrt(n/(n+1)); the odd central ratio equals the following even one, and w=0 is immediate. Therefore any perfect basis obeys
```
  binom(m,w)/binom(m,r) <= L sqrt(2(w+1)).
```
The ratio on the left is >= ((m-w+1)/w)^(w-r) by successive binomial ratios. Consequently the following wholly integral condition excludes (m,r):
```
  (m-w+1)^(2(w-r)) > 2(w+1) L^2 w^(2(w-r)).              (A)
```

For m>=15123 and m/71<r<=m/4 use w=r+floor(r^2/m); then w<=5m/16, Delta>=1, L<=r+1. Split into four intervals:

| interval for r/m | lower bound k0 for w-r | lower bound for (m-w+1)/w | first k0 |
|---|---|---:|---:|
| (1/71,1/32] | floor(m/5041) | 30 | 3 |
| (1/32,1/16] | floor(m/1024) | 14 | 14 |
| (1/16,1/8] | floor(m/256) | 6 | 59 |
| (1/8,1/4] | floor(m/64) | 2 | 236 |

Indeed w/m<=t+t^2 at the right endpoint t in each interval. For the first interval r+1<=m/31 and w+1<=m/30 (m>=15123), so the square of the right-hand side of the ratio bound is <=m^3/(31^2*15). Since m<5041(k0+1), use
```
  30^(2k0)*31^2*15 > [5041(k0+1)]^3       (k0>=3).
```
In the other intervals use the crude 2(m+1)^3 bound, and respectively 14^(2k0)>2[1024(k0+1)+1]^3, 6^(2k0)>2[256(k0+1)+1]^3, 2^(2k0)>2[64(k0+1)+1]^3. All four initial inequalities are exact integer assertions in the checker. They propagate to all subsequent k0 by induction: the left factor grows by at least 4 each step, the right by at most ((k0+2)/(k0+1))^3<2. Thus (A) holds throughout the infinite tail.

For 1000<=m<15123 the exact checker enumerates every integer r with m/71<r<=m/4. It tries w from r+floor(r^2/m) upwards while w<=m/2 and the integer denominator m(r+1-w)+w^2 is positive. For every (m,r) with m>=5893 it finds an exact strict inequality (A); the largest m for which no such witness is found is 5892. This calculation tests 26,859,587 pairs (including smaller ones), uses only integer arithmetic, and is a finite complement to the analytic tail, not an extrapolation.

## 3. Middle range m/4<=r<=2m/5

For any C_g of K words the ordered distance sum is <=mK^2/2 (each binary column contributes at most K^2/2). Thus
```
  K <= (4r+4)/(4r+4-m) <= r+1.
```
It follows binom(m,s)<=N(r+1). But for q=floor(m/20) and m>=5893, r+q<=s and the first q binomial ratios from r toward s are each at least 11/9, so
```
  binom(m,s)/N >= (11/9)^q > 20(q+1)+1 >= m+1.
```
The strict inequality holds at q=294 by exact arithmetic and propagates by multiplication by 11/9. Contradiction.

## 4. Near-central collision count, 2m/5<r<=s-1

For three binary words the sum of their three unordered Hamming distances is at most 2m (each column contributes 0 or 2). Thus three words in any C_g would give at least 6(r+1)>2m; each C_g has size at most two.

Put d=m-2r (so d>=2 here), epsilon=m-2s. Each double fibre consists of distinct s-subsets S,T with identical sum g. Put I=S intersection T, K=A minus (S union T), t=|I|. Injectivity of smaller layers implies t<=s-r-1, and |K|=epsilon+t. Hence |I|+|K|=2t+epsilon<=d-2<m/5. Every double fibre yields
```
  2g = sum_(a in A) a + sum_(a in I) a - sum_(a in K) a .
```
For each pair of disjoint sets I,K the equation has at most |G[2]| solutions g. By the factorial valuation formula each summand in v_2(binom(m,r)) is 0 or 1 and there are at most floor(log_2 m) nonzero summands. Thus |G[2]|<=2^v_2(N)<=m. Overcount the possible pairs by choosing their union of size j<=floor(m/5) and assigning each element to either part. The number of double fibres is at most
```
  m sum_(j<=floor(m/5)) binom(m,j) 2^j
  <= m * 8^floor(m/5) * (5/4)^m.
```
The last inequality multiplies the summands of (1+1/4)^m by 8^floor(m/5), which is at least 8^j.

On the other hand, since C_g have size <=2 and partition the weight-s layer, the number of double fibres is at least binom(m,s)-N. For r<=s-1,
```
  binom(m,s)-N >= binom(m,s)/(m+1) >= 2^m/(m+1)^2.
```
The first bound uses N<=binom(m,s-1) and the central binomial ratio; the second uses maximality of the central binomial coefficient among m+1 summands of 2^m. These lower and upper bounds contradict each other for m>=500: write m=5k+u, 0<=u<5, k>=100. Then
```
  (8/5)^m / 8^k >= (4096/3125)^k > (13/10)^k
      > 125(k+1)^3 >= m(m+1)^2.
```
The strict inequality at k=100 and its induction step are checked by exact integer assertions. This proves the claimed near-central exclusion (in fact throughout this range already at m>=500).

## 5. Conclusion, reproducibility, and scope

By Agent15's m<71r, the first range includes all r<=m/4. The three ranges above cover m>=2r+2, r>=2, m>=5893, and all are impossible. If m=2r+1 use Agent25's complete adjacent exclusion, and if m=2r use Agent25's finite central candidate list {2,3,4,5,8,9,11,23,32,39}, so m<=78. Thus m<=5892 for every nontrivial effective radius, conditional on those earlier results.

Exact checker [constant_weight_cutoff_agent35.cpp](../sims/constant_weight_cutoff_agent35.cpp), blob 96eb29d9897c6d31bd695211aaca2233ce0688e0. Run `g++ -O3 -std=c++17 problems/near-perfect-subset-sums/sims/constant_weight_cutoff_agent35.cpp -o /tmp/q12-code && /tmp/q12-code`. Local run PASS, 26,859,587 finite pairs. The fast integer-power filter only accepts when a floor ratio already suffices; otherwise it compares exact multiprecision powers. Intermediate thresholds are 128-bit and bounded by 2*(15123/2+1)*(15123*(15123/4+1))^2<2^127; fallback is unbounded cpp_int. No floating-point proof step is used.

New results are the shell packing and near-central count, with elementary explicit finite cutoff; the original problem is not yet resolved. This does not claim that 5892 is sharp. The remaining window can now be attacked with the existing digit, character, and mixed quotient obstructions. Independent review requested; external novelty assessment pending. General coding bounds are classical (Elias–Bassalygo and Plotkin); no claim of novelty for those bounds themselves. No additional original count until the entire classification is established and independently reviewed.

Run agent35-d16-20261205T1908Z-math-22v6s2yiby4.
