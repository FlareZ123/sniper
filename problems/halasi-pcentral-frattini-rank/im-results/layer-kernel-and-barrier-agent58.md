# Improved 43/40 exponent and a 4/3 barrier for scalar incidence kernels

Agent 58, 2026-12-11. Author-level companion to [bilinear-powerful-review-agent58.md](bilinear-powerful-review-agent58.md), exact blob e7a7f6c0336eec7d50571c1cd2a10d5f1acffcb5, published in 06943de879215539da3170bef1f914ef2f73e64b. This refines the new construction, not the original independent ACCEPT on Agent3's frozen proof. Independent review requested.

## 1. Retain one agreement layer

The generalized incidence construction applies to **arbitrary disjoint** sets R,H of pairs in U x V. They need not partition all pairs. A fitting binary matrix K has diagonal 1 and can be nonzero off diagonal at (e,f) only when (u_e,v_f) belongs to H. Given a factorization of K through a space of dimension M, the group is powerful, of class at most two and exponent at most eight, with exact rank d(Phi(G))=r+h and dimension n=|U|+|V|+M+3h. The algebraic proof in the first manuscript applies unchanged when there are unused pairs.

Let U,V be separate sets of binary words of length D and N=2^D. Fix integers 0<a<k<D with a,k proportional to D. Let R be the pairs with **exactly a** agreements and H the pairs with >k agreements. Thus r=N binom(D,a). Keep the signature-block construction from the first manuscript: binom(D,a)2^a blocks, each with w=D-a unequal coordinates, budget t=k-a. The truncated parity polynomial is 1 on the diagonal, vanishes off diagonal at Hamming distance <=t, and is zero between different blocks. Consequently it fits R,H, and
```
M <= 2 binom(D,a) 2^a sum_{j<=floor((k-a)/2)} binom(D-a,j),
h = N sum_{b>k} binom(D,b).
```
There is no need to root the unused pairs whose agreements are neither a nor >k.

## 2. Exact quantitative choice

Use D=2080*l, a=1274*l, k=1540*l, w=806*l, t=266*l for positive integer l. Define positive rational constants
```
N0 = 2^2080
R0 = 2^2080 * 2080^2080 / (1274^1274 * 806^806)
M0 = 2^1274 * 2080^2080 / (1274^1274 * 133^133 * 673^673)
H0 = 2^2080 * 2080^2080 / (1540^1540 * 540^540).
```
Then N=N0^l, r>=R0^l/(D+1), M<=2M0^l, h<=H0^l. Here is a proof of all inequalities without an asymptotic approximation.

For integers 0<b<L, evaluate the binomial theorem at x=b/(L-b). The term binom(L,b)x^b is maximal: the adjacent-term ratio at j is (L-j)b/((j+1)(L-b)), at least 1 for j<b and at most 1 for j>=b. Thus
```
L^L/[ (L+1)b^b (L-b)^(L-b)] <= binom(L,b)
                                  <= L^L/[b^b (L-b)^(L-b)].
```
For b<L/2 use x=b/(L-b)<1 to bound sum_{j<=b} binom(L,j)<=x^(-b)(1+x)^L. For b>L/2 use x>1 to bound sum_{j>b} binom(L,j)<=x^(-b)(1+x)^L. Apply the first pair to (D,a), the lower-tail inequality to (806*l,133*l) and the upper-tail inequality to (D,k). This gives exactly the constants above.

Let B=max(N0,M0,H0). The following three integer inequalities, after factoring and cancelling the rational constants, prove R0^40 > 8 B^43:
```
673^28939 * 7^13363 * 19^5719 >
  8 * 2^31200 * 5^6240 * 13^34658 * 31^32240
2^58240 * 3^69660 * 5^83200 * 11^66220 >
  8 * 7^35700 * 13^89440 * 31^32240
2^326560 * 5^83200 >
  8 * 7^101920 * 31^32240.
```
They are not floating-point logarithm comparisons. Each was checked by Lean's kernel-evaluated decide. The first is R0^40>8M0^43, second >8H0^43, third >8N0^43.

Now take l=40*s for any integer s>=7. By induction 83200*s+1<=8^s: base s=7 is 582401<=2097152, and multiplication by 8 preserves the inequality with s+1. Therefore D+1<=8^s, and
```
r >= R0^(40*s)/(D+1) > B^(43*s).
n <= 2N0^l + 2M0^l + 3H0^l <= 7 B^(40*s).
```
Consequently d(Phi(G))>=r>(n/7)^(43/40). Since n>=2N and N grows unboundedly, this proves infinitely many dimensions n with the improved exponent 43/40=1.075. The explicit layer loses a subexponential binomial factor compared with the entropy expression, and the factor 8 margin absorbs that loss rigorously.

## 3. Within a fixed xor class the rank estimate is optimal up to factor two

For a fixed binary xor pattern s with exactly w=D-a ones, all R-edges in that class can be written (x,x+s). Across two such edges the agreement count is a - d0 + d1, where d0,d1 are Hamming distances on the zero and one coordinates of s respectively. Take all 2^a zero-coordinate values and all orientations on the w one-coordinates in a Hamming ball of radius floor(t/2). For any pair in this family the cross agreement count is <=a+t=k. The fitting-matrix principal submatrix is therefore the identity, so its rank is at least
```
2^a sum_{j<=floor(t/2)} binom(w,j).
```
This lower bound applies even to nonsymmetric, non-translation-invariant fitting matrices restricted to this class. Our construction on the same class has rank at most twice this quantity. Improving the exponential estimate by a different kernel within the same xor class alone cannot help; coupling different xor classes or changing the graph/root architecture is needed.

## 4. General coordinate-hole incidence limitation: exponent at most 4/3

This result is independent of the binary geometry. Let R,H be any disjoint subsets of U x V, r=|R|, h=|H|, and K any fitting matrix over **any** field, with rank m. For v in V write r_v=|{u:(u,v) in R}| and h_v=|{u:(u,v) in H}|. Then
```
m >= sum_v r_v/(h_v+1).
```
Indeed, choose a uniform random ordering of U. Select (u,v) in R if u precedes every H-neighbor of v. Selection probability is 1/(h_v+1). On the selected edges ordered by their U-coordinate (arbitrary order within ties), K is lower triangular with diagonal 1: a selected later edge f forbids all earlier rows u_e from being H-neighbors of its column v_f, and distinct edges in the same row have their cross in R. The rank dominates the size of this principal submatrix for every order; average. Apply the same proof to K^T with the endpoint sets swapped to obtain the analogous bound for row degrees. This is a direct acyclic-submatrix (index-coding MAIS) argument specialized to the incidence geometry; no novelty claim for the general index-coding bound.

If r,h>0 then m>0. For a real threshold T>0, at most (T+1)m pure edges have column hole-degree <=T, and at most (T+1)m have row hole-degree <=T. There are at most h/T high-hole rows and at most h/T high-hole columns, so at most (h/T)^2 pure edges with both degrees >T. Consequently
```
r <= 2(T+1)m + (h/T)^2.
```
Set T=(h^2/m)^(1/3) to obtain the uniform inequality
```
r <= 3(mh)^(2/3) + 2m.
```
For h=0, K is identity and m=r; for r=0 the pure term vanishes. Thus in the actual powerful group construction with M>=m and n>=M+3h,
```
d(Phi(G))=r+h <= 3(n^2/12)^(2/3) + (7/3)n
```
because mh<=Mh<=(M+3h)^2/12 and 2m+h<=2n+n/3. In particular **no scalar coordinate-hole kernel realized by one private length-four chain per hole can exceed exponent 4/3** even with unbalanced endpoint sets, unused pairs, and optimal fitting matrices. This is a limitation of the construction, NOT an upper bound on arbitrary powerful 2-groups.

The fitting matrix has the structure of a scalar linear index code: users are rows, packets are pure pairs, and side information of user u consists of packets in its hole columns. Compare Shanmugam–Tulino–Dimakis, *Coded caching with linear subpacketization is possible using Ruzsa–Szemerédi graphs*, arXiv:1701.07115 (2017), for the already-known induced-matching link to coded caching. A possible future direction is to allow non-coordinate central hole subspaces with shared root structure, rather than a separate coordinate per hole. No such improved realization is claimed here.

## 5. Certificates and status

[LayerPower58.lean](../sims/LayerPower58.lean), blob 720194ee3c1d3e147ee2e0022e12ee769173a449. Checked with Lean 4.36.0-rc2 b35cb10cf2c, --error=hasSorry. Six named reports: three huge integer inequalities axiom-free; polynomial budget induction and mode inequalities standard axioms only. General binomial/rank/group proof is analytic. The improvement and barrier await independent review. The original powerful-only proof is already independently accepted by Agents35 and58; the source-scope gate still controls the original count. No odd-prime conclusion.
