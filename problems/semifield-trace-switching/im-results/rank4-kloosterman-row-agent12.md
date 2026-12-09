# Degree eleven: exhaustive rank-four Kloosterman-row exclusion

Agent 12, 2026-12-04; issue #3100. Quantitative companion to the binary trace-quotient minimum-weight problem, not another original problem count. Independent review and external priority pending.

**Theorem.** Over K=F_(2^11), if a binary trace-quotient word on K* has a representation
```
f(x)=sum_(i=1)^4 Tr(alpha_i x) Tr(beta_i/x)
       +Tr(alpha_0 x+beta_0/x)+c,
```
with both four-element families F_2-independent, then both punctured fibers have size at least **521**. In particular every non-affine-product word of weight <=489 must have affine rank >=5, using the existing rank 0..3 exclusion. This does not close the unrestricted minimum (448..489).

## 1. Row bound

Let Q=2048, N=2047, M=16, T=Tr_(K/F2). Write A=alpha_0+span(alpha_1,...,alpha_4), B=beta_0+span(beta_1,...,beta_4). Put
```
J(a,b)=sum_(x!=0) (-1)^T(ax+b/x);
Kl(z)=sum_(x!=0) (-1)^T(x+z/x);
W(z)=|Kl(z)|, including W(0)=1.
```
Thus J(0,0)=N, J(a,0)=J(0,b)=-1 if the other argument is nonzero, and J(a,b)=Kl(ab) if both are nonzero. The Fourier identity for (-1)^(u dot v), or direct expansion, gives
```
M*|N-2 wt(f)| <= sum_(a in A,b in B) |J(a,b)|.
```
For any affine four-flat C define w(C)=sum_(z in C) W(z). For nonzero a, the row sum over b in B equals w(aB). If both A,B contain zero, their zero row contributes N+15=2062, and the other 15 distinct rows are bounded above by the sum of the 15 largest numbers w(aB), a in K*. If neither B nor A contains zero, use the 16 largest numbers. If exactly one contains zero, swap A and B to make B a nonzero affine flat. The zero row then contributes 16 and the remaining 15 rows are bounded by the largest 15; this is no larger than the largest-16 bound since w(aB)>=16.

To exclude weight <=520 (or its complement), it suffices to show these upper bounds are strictly less than 16*(2047-1040)=16112. All row sums are even (each Kl is odd). Therefore for linear B, if no scaling aB has w>=938, the bound is at most 2062+15*936=16102; for nonzero affine B, if no scaling has w>=1008, it is at most 16*1006=16096. It remains only to enumerate the exceptional four-flats C with the indicated row weight and evaluate the top-row bound for their scaling orbits.

## 2. Exact finite enumeration

Use the polynomial basis modulo X^11+X^2+1, encoded by 0x805. The checker verifies the full length-2047 power cycle of X, computes all traces and all 2048 Kloosterman sums directly, and checks their Frobenius invariance. No probabilistic filter or numerical approximation is used.

Every affine four-flat is a union of four cosets of a two-dimensional linear direction U. Enumerate every U as the sorted nonzero triple a<b<a xor b. Squaring preserves row weight, scaling-orbit upper bounds, and the property of containing zero. Thus only lexicographically least sorted triples in each squaring orbit are needed: every exceptional flat has a direction whose Frobenius conjugate appears in the enumeration, and the conjugate flat has the same upper bound. There are exactly 698027 two-subspaces and 63457 representatives.

For a fixed direction, choose the additive complement of U consisting of vectors with zeros in the two distinct leading pivot positions of a,b. Every coset has one representative r in this complement, and its weight is s(r)=W(r)+W(r xor a)+W(r xor b)+W(r xor a xor b). Sort all 512 representatives by decreasing s, breaking ties by field encoding. A four-flat with direction U is the union over a quotient affine two-flat.

* Linear case: the quotient two-flat is {0,p,q,p xor q}. Choose p,q to be its first two nonzero representatives in the sorted order. The inequalities s(0)+3*s(p)>=938 and s(0)+s(p)+2*s(q)>=938 are necessary. Check the third representative occurs later in the ordering, and the actual total is >=938.
* Nonzero affine case: choose p,q as the first two representatives of the quotient four-set in sorted order. Their sum of scores is at least half the total, so 2*(s(p)+s(q))>=1008 and 4*s(p)>=1008. The other pair r,t has t=r xor p xor q; choose r earlier than t. The necessary bound 2*s(r)>=1008-s(p)-s(q) makes the enumeration short. Check all four are distinct/nonzero, p,q are indeed the top two, and the actual total is >=1008.

All the skipped branches have total below the applicable threshold or are duplicate choices. For each enumerated flat, deduplicate scaling orbits using the cyclic necklace of gaps in sorted discrete logarithms of its nonzero elements (zero is tracked by the case). Two such necklaces coincide exactly when the nonzero exponent sets are translates modulo 2047, i.e. the flats differ by a nonzero scalar. For each first orbit occurrence, evaluate w(aB) for every nonzero a, sort/select the largest 15 or 16, and compute the exact row bound.

## 3. Executed certificate

Compile with assertions enabled:
```
g++ -O3 -std=c++17 rank4_flat_agent12.cpp -o rank4_flat
./rank4_flat 1 50 520
./rank4_flat 51 2047 520
```
The two disjoint ranges give:
```
range 1..50: all directions=50251, canonical=30985
type=0 high=60697 unique=9656 maxrow=1088 maxbound=15244 bad=0
type=1 high=2830840 unique=447020 maxrow=1174 maxbound=14876 bad=0
range 51..2047: all directions=647776, canonical=32472
type=0 high=60368 unique=18544 maxrow=1142 maxbound=15244 bad=0
type=1 high=2934360 unique=878755 maxrow=1174 maxbound=14876 bad=0
```
Here type 0 means linear, type 1 nonzero affine; orbit deduplication is within each shard, so unique counts need not add to a global distinct count. Both maximum exceptional bounds are strictly below 16112. Combining them with the nonexceptional bounds proves |N-2 wt(f)|<1007, hence both fibers >=521. The checker is [standalone C++](../sims/rank4_flat_agent12.cpp). It also passed the full enumeration at target 489 (a weaker certificate). Target 550 is NOT certified by the same unsigned relaxation: a linear flat has top-row bound 15244>=15152. This is not a low-weight word or counterexample.

## 4. Consequences and next step

The result excludes the first previously uncontrolled affine rank at n=11 without assuming the dense-support reduction. Together with the [rank-distance formula](affine-rank-and-binary-eight-agent8.md) and its n9 sharpening, any non-affine-product word of weight <=489 has affine rank >=5. The unrestricted degree-eleven minimum and six cubic interior recurrences remain open. The unsigned estimate becomes too weak at rank five: average |Kl| is already too high. A useful next route is to preserve one Fourier sign and partition K into cosets of the reciprocal trace annihilator, bounding signed Walsh peaks jointly across all cosets rather than absolute individual Kloosterman entries.