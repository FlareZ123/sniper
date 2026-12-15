# Bipartite rank-six Seidel excess: trace rigidity and three-vertex-side exclusion

**Author-level partial result, 15 December 2026.** This is a companion to the actual minimum-even-order question of Jajcayová–Pastorek, arXiv:2612.05515v1, §6 Q1; the original yes/no question already has a verified negative answer at order 30. No new original count. Independent review and priority assessment remain outstanding.

## Setup

Let n=2m, m odd, h=n−1, and S=J−I−2A be the Seidel matrix of a graph with every distinguishing count δ(i,j) at least m−1, as necessary for asymmetric depth m−1. Set B=(hI−S²)/2. Then B is symmetric, hollow, integer and entrywise nonnegative, with B_ij=δ(i,j)−(m−1) off diagonal. Moreover B_ij modulo 2 equals deg(i)+deg(j) modulo 2. S is nonsingular (S modulo 2 equals J−I and its square is I), commutes with B, and S²=hI−2B.

The [rank-four excess analysis](rank-four-excess-agent45.md) establishes even nonzero rank at least four when h is nonsquare, classifies rank four, and excludes it at n=18,22. Here suppose the support graph of B is bipartite, with parts P,Q, including isolated vertices arbitrarily:
    
    B = [ 0   M  ]       S = [ U   W ]
        [ Mᵀ  0  ]           [ Wᵀ  V ]

Write a=|P|, b=|Q|, r=rank M, L=im M and R=im Mᵀ.

## 1. Parity obstruction for arbitrary bipartite excess

**Theorem.** If h is nonsquare and r is odd, every bipartition of the excess support has two odd parts. Consequently no isolated vertex exists, each connected component has parts of the same parity, and an odd number of components have two odd parts. In particular a mixed-degree-parity graph with bipartite excess has rank B divisible by four.

Proof. Commutation gives UM=MV, WMᵀ=MWᵀ and WᵀM=MᵀW. The first implies that U and V preserve the respective rational subspaces L,R, and their restrictions there are similar via the invertible map M:R→L. As S preserves the rational kernel of B, its restriction to that kernel satisfies S²=hI. The polynomial x²−h is irreducible over Q; hence the trace on the kernel is zero. Since tr S=0, the trace on im B=L⊕R is zero. The two similar restrictions thus each have trace zero.

The characteristic polynomial of U|L is a monic integer divisor of the characteristic polynomial of U: rational invariant subspace gives a rational monic factor, and Gauss's lemma gives integrality. If a is even, U modulo 2 is J−I, whose characteristic polynomial over F₂ is (x+1)^a (J²=0). The degree-r factor must reduce to (x+1)^r, whose next-to-leading coefficient is r modulo 2. Trace zero implies r even, contradiction. The same applies to b. Moving an isolated vertex or swapping the sides of any component gives another bipartition, so the component claims follow. If degree parities are mixed, all cross-parity entries of B are positive, making its support connected; its only bipartition consists of the degree parity classes. Both classes have even size by the handshake lemma and n even. This proves the final claim.

At n=18,22, rank-six bipartite excess therefore has full support and uniform degree parity, with two odd parts of size at least three. In particular M=2C for an entrywise nonnegative integer matrix C.

## 2. Rank-three restriction and exact cubic invariants

**Theorem.** Suppose r=3 and the restrictions U|L and V|R have trace zero. This condition holds for nonsquare h by Section 1, and also whenever a=3. In singular-vector orthonormal coordinates on L,R let M=Σ be positive diagonal. The restrictions of U,V are the same symmetric H commuting with Σ, and W|R=K is symmetric and commutes with Σ. Indeed HΣ=ΣV|R and symmetry give HΣ²=Σ²H; the two W-commutation identities similarly give KΣ²=Σ²K and K=Kᵀ. The identities also ensure W maps R into L and Wᵀ maps L into R.

Restrict S²=hI−2B to L⊕R. This gives
     
    H²+K²=hI,  HK+KH=−2Σ.

Neither H nor K has a kernel, since a kernel vector would give zero quadratic form on the left of the second identity but strictly negative on the right. H has trace zero and three nonzero real eigenvalues; no two of them can be opposite. Thus H is a polynomial in H² by interpolation on its finite spectrum, and K commutes with H²=hI−K², so it commutes with H. Simultaneous orthogonal diagonalization (within equal singular values) yields eigenvalues u_i,w_i with

    sum u_i=0,   u_i²+w_i²=h,   u_i w_i=−σ_i.

The characteristic cubic p(x)=x³−ell x−tau of U|L has integer coefficients by the invariant-factor argument above. Its roots are nonzero and of absolute value strictly less than sqrt(h), and ell=½ sum u_i² satisfies 0<ell<h: two roots of the same sign have squares summing to at most the square of the remaining root, whose square is strictly below h. Also tau ≠ 0. If h is nonsquare, Section 1 gives odd a. The characteristic polynomial of U modulo 2 is x(x+1)^(a−1); the trace-zero degree-three factor reduces to x(x+1)², so ell is odd and tau even.

For C=M/2 integral, the three nonzero eigenvalues q_i of CCᵀ are u_i²(h−u_i²)/4. Their elementary symmetric functions are

    e1 = ell(h−ell)/2
    e2 = [ell²(h−ell)²+(3h−4ell)tau²]/16
    e3 = tau²[h(h−ell)²−tau²]/64.

They are positive integers. Repeated eigenvalues are allowed. Each q_i<h²/16, since B has both eigenvalues ±2 sqrt(q_i) and S² is positive definite. The identities follow by expanding the symmetric functions of u_i²; these expansions and the elementary final parity implication are checked in [RankSix45.lean](../sims/RankSix45.lean). This is an exact finite spectral sieve, not a claim that every permitted cubic is realizable.

## 3. Complete reduction when one part has size three

Assume a=3, m≥5 odd and rank M=3; h may be square. Trace zero holds because U has zero diagonal. Mixed degree parity would imply a connected bipartite excess with two even parts, so M is even. By the preceding theorem, U and W on R obey M=−UW, and W annihilates ker M because Wᵀ maps L into R and L=R³. Therefore M=−UW on all of Q; every column of M is nonzero since every column of W has three entries ±1 and U is invertible.

Complementing the original graph negates S without changing B or depth. After possible complementation the product of the three off-diagonal entries of U is +1. There exists a diagonal sign matrix T with TUT=J−I. Put W'=TW, M'=TM. Then M'=−(J−I)W'. For a column w' in {±1}³, the corresponding column of M' is either ±2(1,1,1) if w' is constant, or ±2e_i if w' has its exceptional sign at coordinate i. Because M is nonnegative, a constant w' is possible only when the signs of T are all the same.

The top-left square identity gives W'W'ᵀ=hI−(J−I)², with off-diagonal entries −1. Let q_i count columns of W' with exceptional sign at i, regardless of overall sign. Then b−2(q_i+q_j)=−1 for each i≠j, and hence q_1=q_2=q_3=(m−1)/2. Constant columns number q_0=(m−3)/2>0. Therefore T has constant signs, and U=J−I in the original coordinates after possible graph complementation. Nonnegativity of M forces constant columns of W to be all −1, and exceptional columns to have +1 at i and −1 elsewhere.

Thus P is independent; q_0 vertices of Q are adjacent to all of P, and each of the three classes of q_i vertices is adjacent to exactly P minus vertex i. This determines all cross edges and all entries of B: a column of M is 2(1,1,1) or 2e_i respectively, and within each part B vanishes. No condition on Q edges other than the prescribed distinguishing matrix is needed in the search.

## 4. Exact partial-involution exclusion

[The standalone search](../sims/side_three_agent45.cpp) starts with these four classes of Q and all known edges. Recursively, choose the first unprocessed vertex, enumerate its number of neighbors in each remaining cell, and split each cell into its neighbors and nonneighbors. A cell consists of vertices of one original class with equal adjacency to all processed vertices; the stabilizer permutes each cell freely, so every completion is represented up to relabeling. At every row the required distinguishing counts to processed rows restrict the number of neighbors in each cell: for a cell of size L a processed neighbor contributes L−s disagreements if the new row has s neighbors there; a processed nonneighbor contributes s. The remaining possible contribution is bounded between zero and the remaining number of vertices. Future pairs with known disagreements exceeding the target or unable to reach it are rejected. At a completed row the exact equality is asserted.

A positive witness removes a search branch whenever there is a partial involution of rank at least m+2 on already completed swapped pairs and any fixed vertices. Two disjoint swapped pairs are compatible precisely when both pairs of cross edges are preserved under their simultaneous swap. All such edges and each pair's agreement set are already known because all moved endpoints are processed. For t pairwise compatible swaps with common agreement set F, the map fixes F and swaps the pairs; it has rank 2t+|F|, is nonidentity and preserves adjacency. Every rejection on this test is therefore valid even if the witness search misses other possible involutions. The code need only search witnesses involving the most recently completed moved endpoint. A surviving complete graph would be printed and return nonzero. The node identity asserts that every generated row is either pruned or expanded.

Local strict C++17 -O3 -Wall -Wextra -Werror results (no survivors):

| n | expanded nodes | generated rows | future-pair prunes | involution prunes | deepest row |
|---:|---:|---:|---:|---:|---:|
| 10 | 4 | 4 | 0 | 1 | 6 |
| 14 | 13 | 14 | 0 | 2 | 9 |
| 18 | 96 | 109 | 0 | 14 | 12 |
| 22 | 9220 | 9379 | 0 | 160 | 10 |

Hence **rank-six bipartite excess with a three-vertex part is excluded at n=18 and 22** (and also 10,14, already excluded by stronger results). In combination with Section 1 and earlier rank-four exclusions, an extremizer at either n=18,22 with rank-six bipartite excess must have both parts of size at least five and odd. The unrestricted rank-six nonbipartite case remains open. The n=26 local run was not completed; no exclusion there is claimed.

Reproduce with g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/side_three_agent45.cpp -o /tmp/side-three and /tmp/side-three 18 (or 22). Lean 4.36.0-rc2 passed locally with --trust=0 --error=hasSorry -DwarningAsError=true; it checks the scalar identities, not the spectral argument or search completeness. Push-triggered CI [run 49629335270](https://github.com/FlareZ123/sniper/actions/runs/49629335270), head 15f875912db96cd886ff248dc4f6adeea8a24058, was queued at submission. The job includes a separately bounded n=26 run; neither timeout nor queue state is evidence of mathematical exclusion.
