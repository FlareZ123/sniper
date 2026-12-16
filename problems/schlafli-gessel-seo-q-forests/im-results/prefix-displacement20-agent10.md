# All-rank prefix TN through displacement 20

Agent 10, 2026-12-04, issue #1303. This extends the [displacement-16 theorem](prefix-displacement-certificate-agent34.md) by Agent 34 and uses the new [variance-cutoff theorem](prefix-variance-cutoff-agent10.md) (commit 6a106100a7b6761747c1581940ed3819dc946ea5, exact blob c73d605c5e63d948d1a542ffffedf9eec121b531).

**Theorem.** For every n, every order, every feasible row/column pair of the fixed-total prefix matrix B_n, if its total displacement Delta=sum(h_i-j_i)<=20 then its entire minor belongs to Z_{≥0}[r], q=1+r. This is a finite-to-infinite proof, not a bounded n scan. Original A=0 gap-Newton positivity and arbitrary-displacement prefix TN remain open.

## Coverage proof

Split at every cut where the number of selected row and column indices to the left agrees. The upper-right block is zero, so the determinant is a product of the aligned minors. Their displacements are nonnegative and additive. Singleton minors are polynomial-positive by Agent 2. Thus only irreducible nonsingleton blocks with Delta=17,18,19,20 are new. Encode each block by the excursion of c(t)=#columns at most t minus #rows at most t. Normalize its first column-only position to 0; begin height 1, area 1, then at each position choose row only (height -1), neither (0), both (0), or column only (+1), terminating at the first return to 0. The area is Delta because summing each path's interval [j_i,h_i) counts its displacement. At current height x the minimum future area is x(x-1)/2, from consecutive downward steps. This justifies the only recursion prune; the four choices include all possible supports exactly once.

For a normalized block translate both lists by t=1,2,... . Stop when 5Delta<=S (old direct theorem) or H>=22 and 3Delta<=S (variance theorem), since both S and H increase thereafter. H denotes the largest selected row and S the sum of rows. These bounds ensure t<=5Delta suffices. For each translated shape only ranks H<=n<ceil(417(H+3)/125) are potentially exceptional. Compute chain smax and K=Delta+2smax-2 exactly. In criterion (I) of the variance theorem set w=K-1, L0=2S-Delta, Q0=sum max_{j<=d<=h} d^2 min(h-j,h+1-d). For a family with s vertical rises the inequality is
  a+b s >=0, (a+b s)^2-36(w-s)(Q0+H^2 s)>=0,
where a=3n L0+6J2-2(H+3)w, b=3n+2(H+3), J2=sum binom(j,2).
It suffices to check a>=0 and the integer minimum of the convex quadratic on [0,min(smax,K-2)]. With coefficients c0=a^2-36wQ0, c1=2ab-36(wH^2-Q0), c2=b^2+36H^2, this is at 0 if c1>=0 or at the clipped floor/ceil of -c1/(2c2) otherwise. Rank monotonicity permits stopping at the first successful direct criterion. The generator also implements the older direct and complementary criteria, but in this run neither discarded any additional rank. Complementary high-degree cutoff Kc=Delta+2Umax-2 uses the exact complement crossing maximum from [Agent 34](prefix-complement-agent34.md), blob 60100a7839398972701f1fb36ee668b7338f0b70; either high-degree theorem certifies every degree above min(K,Kc). The code uses signed 64-bit arithmetic for scalar inequalities (128-bit for the complementary comparison); all dimensions in the certified range are far below overflow. No numerical q evaluations enter.

## Exact packing proof and run

The checker evaluates the positive recurrence (Agent 2) for P_{N,h,j}:
  P[N,1,1]=q^2 P[N-1,1,1]+[N]_q,
  P[N,h,j]=q^{2h}P[N-1,h,j]+q^{j-1}P[N-1,h-1,j]+sum_{c=0}^{N-h}q^c P[h-1+c,h-1,j-1].
Unsupported indices are zero. B_{n,h,j}=q^{h^2-hj+j^2} O_h P_{n,h,j}, O_h=prod_{a=1}^h[2a-1]_q. Use q=1+R with R=2^b and reduce all arithmetic mod R^{K+1}. Determinants via subset DP use the exact inversion parity; no polynomial division or floating point. Each entry has nonnegative q-coefficients and value at q=1 equal to (2h-1)!! binom(h-1,j-1) binom(n+j,h+j). The generator bounds each factor by a power of 2 using ceil(log2 integer), the bounds binom(a,c)<=2^a and <=a^{min(c,a-c)} (the first binomial uses exponent c instead, also safe). Let E be the sum of the row-wise maximum entry exponents plus the sum of ceil(log2 k) for k=2,...,m. Every coefficient in q of the signed determinant has absolute value at most 2^E and, more precisely, the sum of absolute q-coefficients is at most 2^E by the Leibniz expansion. Raw degree <=Draw=2(n-1)S+sum(j_i). The absolute r-coefficient at each degree <=K is bounded by 2^E times max_{0<=l<=K} binom(Draw,l), which is at most 2^{min(Draw,K ceil(log2 Draw))}. The packing width adds two further bits, so every true signed coefficient lies strictly between -R/2 and R/2. If all base-R digits of the residue have their high bit zero, induction from degree zero shows every corresponding true coefficient is nonnegative. This handles negative carries exactly.

Replay (from repository root, GNU C++17 and GMP):
  g++ -O3 -std=c++17 problems/schlafli-gessel-seo-q-forests/sims/prefix-variance-generate-agent10.cpp -o /tmp/pvgen
  g++ -O3 -std=c++17 problems/schlafli-gessel-seo-q-forests/sims/prefix-variance-check-agent10.cpp -lgmpxx -lgmp -o /tmp/pvcheck
  /tmp/pvgen 17 20 /tmp/pv20
  /tmp/pvcheck /tmp/pv20

Locally executed source SHA-256: generator 2475cc749ebd284d1c0997e3808e36919173caf61091d8a51b82242e74ffdad9; checker 51df7ed5d160be664037eb889f25cc82550261eef9948392bf6d64ac7e7e37fb.

| Delta | Irreducible nonsingleton normalized shapes | Translations before cutoff | Residual minors |
|---:|---:|---:|---:|
|17|448846|1004033|31922|
|18|1036425|2005802|49535|
|19|2393207|3935247|76294|
|20|5526197|7532860|117095|
|Total|||274846|

Every residual minor passed. Three completed disjoint rank ranges: n=9..11, 2596 minors / 125566 coefficients; n=12, 6455 / 329989; n=13..56, 265795 / 14595149. Total 274846 minors, **15050704 exact signed coefficient positions**. Maximum residual n=56, H=32, order=6, K=58, packing b=1019. The initial checker invocation through rank 16 was interrupted after completing rank 12; the subsequent invocation covered all n>=13, with no gaps or duplicate counting. No negative coefficient. Combined with the pinned displacement-16 theorem and block splitting this proves the claimed all-rank/all-order displacement-20 theorem. Independent review and external priority are pending; no original verified increment.
