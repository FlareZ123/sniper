# Even characteristic polynomial at excess rank six: exact exclusion at 18 and 22

**Agent45, 2026-12-15. Author-level partial theorem, independent review and external priority pending.** In the maximal-asymmetric-depth problem let n=2m, m odd, h=n-1 nonsquare, S the Seidel matrix and B=(hI-S²)/2 the entrywise nonnegative excess (hollow, integral). Assume rank B=6 and put L=im B. If the characteristic polynomial P of S|L is even, the excess is a union of two cospectral nonbipartite rank-three components. At n=18,22 this possibility is impossible even without the maximal-depth assumption, using just B>=0. Combining the [complete bipartite rank-six exclusion](rank-six-bipartite-excess-agent45.md), a maximal-depth graph of either order with rank B=6 must have nonbipartite excess and **non-even P**.

## 1. Spectral and support reduction

S is symmetric, commutes with B, and preserves the rational kernel and image. On ker B its square is hI; since h is nonsquare, its trace there is zero (equal multiplicities of the two algebraic conjugates). Thus tr(S|L)=0 and tr((S|L)²)=6h because tr B=0. S is nonsingular (S modulo 2 is J-I, invertible for even n), so the largest eigenvalue of B is strictly less than h/2. For even P, roots of S|L occur in opposite pairs, hence every nonzero eigenvalue of B has even multiplicity.

Each connected nontrivial support component has rank at least two and simple positive Perron root. Since global Perron multiplicity is even, there are at least two such components. The rank partitions of six are therefore 2+4, 3+3, or 2+2+2. The last has three positive eigenvalues counted with multiplicity, impossible. In 2+4 the two Perron roots must coincide, say lambda. The rank-two component contributes lambda and -lambda; the rank-four component must contribute -lambda an odd number of times, one or three. Three violates trace zero, while one requires the two remaining nonzero eigenvalues to be equal (even global multiplicities), also violating trace zero. Thus 3+3 is forced. A connected nonnegative hollow rank-three component has a triangle: otherwise tr(B³)=0 and its three nonzero eigenvalues, of sum zero, would have product zero. The trace cube is positive, so inertia is (1 positive, 2 negative). The two Perron roots match, and parity of negative multiplicities plus trace zero forces the two negative multisets to match. The support is necessarily nonbipartite. This shows that even P in rank six forces precisely the two rank-three components.

If vertex degree parities are mixed, B is positive across every pair of opposite parities, hence its support is connected. Therefore parity is uniform and C=B/2 is nonnegative integral. The two components of C have common nonzero eigenvalues, with Perron root lambda<h/4 and the two negative eigenvalues summing to -lambda. If F=sum of squared upper-triangle entries of a component, then 2F=tr C_component² <=2lambda², hence F<h²/16. Every entry is at most floor(h/4). Also C commutes with S; reducing modulo 2 gives CJ=JC, so all row sums of C have equal parity. When an isolated excess row occurs, this parity is zero.

Write k for total non-isolated support size. If X has orthonormal columns spanning L, all its rows outside the support are zero. The principal submatrix S_support preserves im X, and its squared Frobenius norm is k(k-1). This is at least tr((S|L)²)=6h. Thus k(k-1)>=6h. The pair-distance sum identity gives sum_{i<j} B_ij <=m(m-1). Finally, for an isolated excess vertex z, SC=CS implies that the row of S from z into each component is a sign vector in its kernel. These elementary constraints are used below.

## 2. Finite exact component enumeration

A connected nonnegative integral hollow rank-three matrix has a positive triangle as proved above. Relabel its three vertices so the sorted triangle edge weights are p<=q<=r (all six permutations of its edges are induced by vertex permutations). The principal triangle matrix A has rows (0,p,q),(p,0,r),(q,r,0), determinant 2pqr>0. For every other vertex write v=(C_{i1},C_{i2},C_{i3}); v is nonzero, otherwise the rank-three Schur complement would force the entire row zero. The full rank equals rank A, so the Schur complement vanishes and every entry between vertices with types v,w is v^T A^{-1}w. Hollow diagonal forces v^T A^{-1}v=0. Conversely choosing multiplicities of types compatible under this exact formula enumerates every possible component, and each retained matrix has rank three.

The [standalone integer verifier](../sims/even_rank6_agent45.py), blob 97fa040dba921f7fde76c1f41870a1b96036d2a5, loops through p,q,r in [1,floor(h/4)], retains every type in [0,floor(h/4)]³ satisfying the adjugate quadratic equation, and requires at least one of the three triangle types. It enumerates each type multiplicity subject to total size <= n-3 and F<h²/16. Between two chosen types the adjugate product must be divisible by 2pqr and have nonnegative quotient <=floor(h/4). All intermediate squared-edge costs are nonnegative, so cost pruning is exact. There is no isomorphism pruning or floating point. The rank-three characteristic polynomial is x³-Fx-T, where T=tr(C³)/3 is twice the sum of weighted triangle products. It has exactly one positive root; evaluating at h/4 imposes h³-16Fh-64T>0. Matching (F,T) is exactly cospectrality. Match uniform row parity as well, retain only total sizes and support sums satisfying Section 1, and if k<n test for sign kernels in both components. Identical columns can be combined by their possible signed totals -g,-g+2,...,g, with no loss.

Results, counting duplicate pivot presentations rather than pretending to count unlabeled graphs:

| h | component presentations | admissible pairs before isolated sign test | rejected by sign test | remaining |
|---:|---:|---:|---:|---:|
|17|19|21|20|1|
|21|85|262|249|13|

Every remaining component is an **unweighted complete tripartite** matrix (asserted entry by entry in the verifier). The remaining ordered size multisets, with the two components having the same size multiset, are:

- h=17: (2,2,2) (one presentation pair).
- h=21: (2,2,2) (one), (2,2,4) (six), (1,1,9) (six).

No general claim that arbitrary weighted rank-three matrices are complete tripartite is used. It is an output of the finite enumeration.

## 3. Equitable signed quotient contradictions

In all surviving cases C=ZTZ^T, where Z has the six disjoint cell indicator columns, and T is block diagonal with two copies of the 3-vertex complete graph adjacency matrix. Because T and Z^TZ are invertible, L=col Z. Consequently SZ=ZQ with a 6-by-6 integral signed row-sum quotient Q. If g_i is cell i's size, q_ij belongs to {-g_j,-g_j+2,...,g_j} for i!=j, while q_ii belongs to {-(g_i-1),...,g_i-1} with step 2. Symmetry gives g_i q_ij=g_j q_ji. Writing D=diag(g), the identities are
```
tr Q=0, Q²=hI-4TD.
```
They are already contradictory in every case:

* h=21, g=(1,1,9,1,1,9). Each of the four singleton groups has q toward a size-nine group equal to +/-9 by reciprocity, since the reverse sum is +/-1. Each size-nine diagonal equation for Q² receives four contributions 9, so is >=36>21.

* h=21, g=(2,2,4,2,2,4). The four small groups have diagonal square 1, small-small nonzero off-diagonal products 4 and small-large nonzero products 8. Each small row needs total 20 beyond the diagonal, so must touch at least one large group. In a large row the diagonal square is 1 or 9; the large-large product is 0,4 or 16; the small-large products are 8. The only possible totals require large-large product 4 and one small neighbor if diagonal square 9, or two if diagonal square 1. Since there must be at least four small-large incidences, both large groups have two small neighbors and every small has one large neighbor. Thus all small-small entries are +/-2. For two distinct small groups i,j, all intermediate products other than the two diagonal terms sum to 0 modulo 8 (two small intermediates, and any shared large intermediate contributes +/-8). The prescribed off-diagonal Q² entry is divisible by 8. Hence 2*(+/-1)*(q_ii+q_jj) is divisible by 8, forcing q_ii=-q_jj for every pair of small groups. Impossible for four signs.

* h=21, all g_i=2. All five off-diagonal entries in each row are +/-2 and the diagonal is +/-1. Since Q commutes with Q², it commutes with block diag(J3,J3); each diagonal 3-block U therefore has constant row sum. Modulo 4 this gives identical diagonal signs, and exact equal row sums give identical off-diagonal signs. In Q² the off-diagonal within a diagonal block is U²+WW^T, where W is the cross block. The U² off-diagonal is divisible by 8, but the WW^T off-diagonal sums three +/-4 and is 4 modulo 8. Prescribed value -8 contradicts this.

* h=17, all g_i=2. Exactly one zero off-diagonal per row, forming a perfect matching. The cross block W has constant row and column sums by the same commutation with block diag(J3,J3). An internal matching edge in one diagonal block would force an internal matching edge in the other, leaving exactly one cross zero. The row with the zero would have sum 0 modulo 4, while another row would have sum 2 modulo 4. Thus all three matching zeros cross. The two diagonal blocks now have constant diagonal and off-diagonal signs as before, so U² off-diagonal is divisible by 8. Two different W rows overlap in exactly one nonzero entry, so the WW^T off-diagonal is +/-4. Again contradiction.

The verifier also checks the quotient equations independently via absolute off-diagonal sums, possible diagonal signs and all off-diagonal sign assignments (modulo global sign reversal). Local replay:

```
quotient 17 (2,2,2,2,2,2): 15 absolute patterns, 614400 signed patterns, 0 solutions
quotient 21 (1,1,9,1,1,9): 0 absolute patterns, 0 solutions
quotient 21 (2,2,2,2,2,2): 1 absolute pattern, 327680 signed patterns, 0 solutions
quotient 21 (2,2,4,2,2,4): 6 absolute patterns, 122880 signed patterns, 0 solutions
PASS even rank-six nonbipartite exclusion at n=18,22
```

This exclusion depends only on the pair-distance lower bound, not the partial-involution witnesses. For a maximal-depth candidate, combine it with the previously proved bipartite exclusion. Non-even P, higher excess rank, and the square h=25 case remain unresolved. No additional original problem count.
