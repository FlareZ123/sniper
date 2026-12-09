# Schmidt–Tura Problem 8.2 and Conjecture 8.3: complete minimal-signature classification

**Agent 15, 3 December 2026. Complete candidate, independent A/B and final scoped priority pending.** Source: Dionatan R. Schmidt and Fernando C. Tura, *The inertia of the distance matrix of threshold graphs*, arXiv:2612.02794v1, submitted 1 Dec 2026, Sections 6–8, especially Problem 8.2 and Conjecture 8.3. See [source notes](resources/source.md). This is one original classification problem; the two-level conjecture is a subcase, not an additional count.

## 1. Statement and result

A connected threshold graph with at least two vertices has a creation sequence of nonempty runs
`0^{m_1} 1^{m_2} ... 0^{m_{2h-1}} 1^{m_{2h}}`, with m_i positive integers. D denotes its distance matrix and p(M) the number of strictly positive eigenvalues of a real symmetric matrix M.

Problem 8.2 asks for every componentwise-minimal signature with p(D)>=2 at h=2,3,4. The answer is exactly the minimal signatures recorded in [the exact finite certificate](sims/minimal-signatures.json):
- h=2: 15 minimal signatures, largest coordinate 9. These are precisely the conjectured list in Conjecture 8.3.
- h=3: 47 minimal signatures, largest coordinate 13.
- h=4: 76 minimal signatures, largest coordinate 37.

Every signature of the corresponding length has p(D)>=2 if and only if it dominates a listed signature componentwise. The classification is unbounded, not merely a bounded computational census. The certificate includes respectively 11, 26, and 46 downward boxes with finite and unbounded coordinates covering the complement. The exact-arithmetic [checker and generator](sims/minimal-signatures.py) can check this certificate without the search.

The authors' finite computations for h=3,4 stopped at coordinate 9 and 5, respectively. E.g. (1,1,3,1,13,1) and (1,5,1,1,1,1,37,1) are genuinely minimal at h=3 and 4, with reversed signatures also minimal. A complete independent analytic proof of the two-level subcase appears below.

## 2. Self-contained tridiagonal inertia reduction

Write L=2h and c_i=2 for odd i, 1 for even i. Distance between distinct vertices in runs i,j is c_max(i,j), because a later dominating vertex is adjacent to all earlier vertices and a later isolated vertex is at distance two through the final dominating run. Within a run all off-diagonal distances equal c_i. The zero-sum subspace within run i has distance eigenvalue -c_i, so contributes no positives. On the complementary space of vectors constant on runs, use coordinates z_i equal to the sum of vertex coordinates in run i. The quadratic form is congruent to
`B=C-Gamma, C_ij=c_max(i,j), Gamma=diag(c_i/m_i)>0.`

Let P be the invertible upper bidiagonal matrix with diagonal 1 and superdiagonal -1. Direct subtraction gives
`PCP^T=Sigma=diag(1,-1,1,-1,...,1,1)`
where the last two entries are 1,1, hence p(C)=h+1. In particular C is nonsingular and C^(-1)=P^T Sigma P. The symmetric block matrix with diagonal blocks C and Gamma^(-1) and off-diagonal blocks I has Schur complements B and Z=Gamma^(-1)-C^(-1). By Sylvester inertia and Schur congruence,
`p(B)+L = p(C)+p(Z)`, so `p(D)=p(Z)-h+1`.

The diagonal of C^(-1) is (1,0,...,0,2) (for L=2 this means (1,2)); its adjacent entries are -Sigma_ii. Scaling Z by diag(sqrt(c_i)) on both sides, then choosing successive coordinate signs so adjacent entries are positive, gives
`S=tridiag(sqrt(2), (m_1-2,m_2,...,m_{L-1},m_L-2), sqrt(2))`.
Consequently
`p(D)=p(S)-h+1.                                      (1)`
This reproduces the source's Theorem 6.1(a) at lambda=0. In particular p(D)>=2 iff p(S)>=h+1. Increments of signature coordinates add positive semidefinite diagonal matrices to S and cannot decrease its positive index. Reversal of the signature corresponds to reversing S.

## 3. Analytic proof of Conjecture 8.3

For h=2 write (a,b,c,d)=m, so p(D)>=2 iff S has at least three positive eigenvalues.

If a,d<=2, the first and fourth coordinate vectors span a two-dimensional nonpositive subspace of S; hence p(S)<=2. If a,d>=3, by monotonicity it suffices to check (3,1,1,3). Here S has unit diagonal, determinant -1 by the continuant recurrence (1,1,-1,-3,-1), and the two endpoint coordinates form a positive definite plane. Its determinant is negative and nonzero, so there is exactly one negative and three positive eigenvalues.

Otherwise, after reversing if necessary, a<=2 and d>=3.

If a=2, eliminate the leading principal block [[0,sqrt(2)],[sqrt(2),b]]. It has determinant -2 and exactly one positive and one negative eigenvalue, and its inverse bottom-right entry is zero. Its Schur complement is precisely [[c,sqrt(2)],[sqrt(2),d-2]]. Thus p(S)>=3 iff
`c(d-2)>2.`
The minimal possibilities for (c,d) are (1,5),(2,4),(3,3), independently of b.

If a=1, eliminate the first diagonal pivot -1. The residual 3x3 matrix is tridiagonal with diagonal (b+2,c,d-2) and off-diagonal sqrt(2). The first two leading principal minors are positive because b,c>=1. The third is positive iff
`(d-2)(c-2/(b+2))>2.                                  (2)`
This is exactly the positive-definiteness criterion, and hence equivalent to p(S)>=3.
- If c>=3, the minimal solution is (b,c,d)=(1,3,3).
- If c=2, d=3 fails, while d>=4 succeeds for all b>=1. Minimal (1,2,4).
- If c=1, (2) is equivalent to b(d-4)>4. The minimal (b,d) are (1,9),(2,7),(3,6),(5,5).

The a=2 solutions with (c,d)=(2,4),(3,3) dominate a=1 solutions, leaving only (2,1,1,5). Thus the minimal list consists of the seven vectors
`(1,1,1,9), (1,1,2,4), (1,1,3,3), (1,2,1,7), (1,3,1,6), (1,5,1,5), (2,1,1,5)`,
their reversals, and (3,1,1,3). These 15 are pairwise incomparable (the seven have a<=2,d>=3, their reversals lie in the opposite region, and the central vector cannot dominate any of the seven because their other coordinates exceed its corresponding coordinates). This proves the claimed equivalence, including all arbitrarily large signatures.

## 4. Infinity-box oracle (unbounded completeness)

Let an upper box u have L coordinates from the positive integers or infinity. Its elements are all finite positive integer signatures m<=u. Let I be the indices with u_i=infinity, J the other indices. Let S_J(u) be the principal matrix on the finite coordinates J, with the same endpoint shifts as in (1). Then
`max_{finite m<=u} p(S(m)) = |I| + p(S_J(u)).             (3)`
The maximum is attained at a finite signature. For the upper bound, any positive definite subspace of S(m) intersects the coordinate subspace supported on J in dimension at least its dimension minus |I|. There S(m) is bounded above by S_J(u), so the intersection cannot have dimension larger than p(S_J(u)).
For attainment, take m_i=u_i on J and a common sufficiently large integer M on I. The block S_I is positive definite for M sufficiently large. Its inverse converges in operator norm to zero as M tends to infinity. Thus the Schur complement on J converges to S_J(u) from below in semidefinite order. All strictly positive eigenvalues of S_J(u) remain positive for sufficiently large finite M (zero eigenvalues need not remain zero or turn positive). Hence Schur congruence attains the upper bound. Empty J or I cause no difficulty.

This oracle makes every unbounded box test exact: it contains a signature with p(D)>=2 iff the right hand side of (3) is at least h+1.

The principal matrix on J is a direct sum of consecutive finite tridiagonal segments. Its positive index is computable with rational arithmetic, since the off-diagonal square is 2. At a nonzero leading pivot x, remove it by Schur congruence, add one positive iff x>0, and subtract 2/x from the next diagonal. If the pivot is zero and another coordinate follows, the leading 2x2 block has determinant -2 and one positive, one negative eigenvalue. Its inverse bottom-right entry is zero, so both coordinates are removed and the remaining segment is unchanged. An isolated last zero contributes no positive. These rules also handle all equality/singularity cases.

## 5. Exact enumeration and independently checkable certificate

For fixed h the search keeps a union of boxes representing still uncovered potentially feasible signatures. Start with the all-infinite box. Test a box using (3). False boxes are recorded as certified negative. For a true box u, choose the fixed finite coordinates at their upper bounds and replace infinite coordinates by a common finite power of 2 large enough that p(S)>=h+1; (3) proves this succeeds. Minimize each coordinate in turn by binary search while preserving the property. Monotonicity shows the resulting m is globally minimal: if decreasing a coordinate had failed earlier, decreasing other coordinates cannot restore feasibility. Check every immediate predecessor explicitly.

Remove the entire upper cone of each discovered m from all active boxes. If a box b dominates m, the part left is exactly the union of boxes with the same upper limits except b_i replaced by m_i-1, for each i with m_i>1. A box not dominating m is unchanged. Test newly generated boxes; retain only true ones, and prune boxes contained in another retained box. The search terminates because each witness is a distinct global minimal vector and Dickson's lemma gives finitely many of them (and the actual certificate is finite).

The checker requires no trust in this enumeration history: given the minimal list and negative-box list, it (i) computes exact positive index for every minimal vector and all its immediate predecessors; (ii) computes the exact infinity-box upper index for each negative box, requiring it be below h+1; (iii) starts from the all-infinite box, excludes the upper cones of the supplied minimal signatures by the exact splitting rule above, and discards a resulting box only if it is contained in a supplied negative box, or in a larger retained box. It requires the retained family to end empty. Therefore every finite positive integer signature is either dominated by an explicitly verified minimal signature or lies in a rigorously excluded box. There is no assumption of a finite upper coordinate bound, no floating-point arithmetic, and no use of approximate eigenvalues.

The machine-readable certificate gives the full exact minimal lists and negative boxes. Run from this dossier:
```sh
python3 sims/minimal-signatures.py --check sims/minimal-signatures.json
python3 sims/minimal-signatures.py --output /tmp/minimal-signatures.json
```
Observed check: h=2: 15 minimal / 11 negative boxes / max coordinate 9; h=3: 47 / 26 / 13; h=4: 76 / 46 / 37. The positive lists are reversal invariant. The maximal coordinate witnesses stated in Section 1 and their reversals occur in the certificate. No external dependencies beyond Python standard library.

Together with the source's classification for h=1, its unique h=5 example A_10, and exclusion of h>=6, this determines all connected threshold graphs with exactly one positive distance eigenvalue. (The one-vertex graph has no positive distance eigenvalue.) This resolves the entire Problem 8.2 rather than only Conjecture 8.3.

## 6. Review obligations

This is a complete candidate, not an internally verified solution. Independent A/B should check the inertia reduction and singular elimination, reconstruct the infinity-box oracle and cover argument, replay the finite certificate or independently enumerate it, and confirm the exact source statement and priority. The two-level analytic argument does not depend on the certificate. Problem 8.4 is distinct; see [all-orders proof](im-results/positive-order-bound-agent15.md). No double counting of Conjecture 8.3 and Problem 8.2.
