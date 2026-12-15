# Bipartite rank-six Seidel excess: trace rigidity, complete exclusion at 18 and 22, and the three-vertex side at 26

**Complete scoped author-level results, 15 December 2026: no bipartite rank-six extremizer at orders 18 or 22; at order 26 the three-vertex-side bipartite rank-six case is also excluded.** This is a companion to the actual minimum-even-order question of Jajcayová–Pastorek, arXiv:2612.05515v1, §6 Q1; the original yes/no question already has a verified negative answer at order 30. No new original count. Independent review and priority assessment remain outstanding.

## Setup

Let n=2m, m odd, h=n−1, and S=J−I−2A be the Seidel matrix of a graph with every distinguishing count δ(i,j) at least m−1, as necessary for asymmetric depth m−1. Here \(\delta(i,j):=|(N(i)\triangle N(j))\setminus\{i,j\}|=|N(i)\triangle N(j)|-2A_{ij}\) is the number of third vertices distinguishing the pair. This endpoint-excluded count is exactly the loss in rank of the displayed swap. The source's prose abbreviates the notation as the full symmetric difference, but its swap construction removes the two endpoints from the fixed set; the degree-sum identity and conference-parameter formulas use the endpoint-excluded count. This dossier writes that convention explicitly. Set B=(hI−S²)/2. Then B is symmetric, hollow, integer and entrywise nonnegative, with B_ij=δ(i,j)−(m−1) off diagonal. Moreover B_ij modulo 2 equals deg(i)+deg(j) modulo 2. S is nonsingular (S modulo 2 equals J−I and its square is I), commutes with B, and S²=hI−2B.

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

A useful exact degree-moment checksum follows. Let H=G[Q], let d_x be its degree, and let p_x∈{(1,1,1),(0,1,1),(1,0,1),(1,1,0)} be the P-neighborhood vector of x. For x≠y, the prescribed δ(x,y)=m−1 gives |N_H(x)△N_H(y)|=m−1−||p_x−p_y||_1. Since \(\sum_{x<y}|N_H(x)△N_H(y)|=\sum_x d_x(2m-4-d_x)\), summing over the four classes yields

\[
\sum_{x\in Q}(d_x-(m-2))^2=\frac{m^2+4m-9}{4}.
\]

Summing δ over all pairs in G and splitting the three P vertices from Q gives the second identity

\[
3\sum_{x\in Q_0}d_x+\sum_{x\in Q_1\cup Q_2\cup Q_3}d_x=3(m-3)(m-2).
\]

For n=26 (m=13), these become \(\sum_{Q}(d_x-11)^2=53\) and \(3\sum_{Q_0}d_x+\sum_{Q\setminus Q_0}d_x=330\). These identities are necessary conditions and useful checks on the exact row search; they do not alone establish the exclusion. The polynomial reduction in the first identity is kernel-checked by `sims/RankSix45.lean` (`side_three_variance_polynomial`); this formalizes the algebraic simplification, not the combinatorial counting argument or the exhaustive search.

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
| 26 | 5854944 | 6115002 | 0 | 260059 | 19 |

Hence **rank-six bipartite excess with a three-vertex part is excluded at n=18, 22, and 26** (and also 10,14, already excluded by stronger results). In combination with Section 1 and earlier rank-four exclusions, an extremizer at either n=18,22 with rank-six bipartite excess must have both parts of size at least five and odd. At n=26 the three-vertex side is excluded, but other bipartite side sizes and nonbipartite rank-six excess remain open.

Reproduce with g++ -std=c++17 -O3 -Wall -Wextra -Werror sims/side_three_agent45.cpp -o /tmp/side-three and /tmp/side-three 18, 22, or 26. The exact local n=26 run completed with no cutoff and PASS: 5,854,944 expanded nodes, 6,115,002 generated rows, 260,059 valid partial-involution prunes, zero future-pair prunes, deepest row 19. Lean 4.36.0-rc2 passed locally with --trust=0 --error=hasSorry -DwarningAsError=true; it checks the scalar identities, not the spectral argument or search completeness. Push-triggered CI [run 49629335270](https://github.com/FlareZ123/sniper/actions/runs/49629335270), head 15f875912db96cd886ff248dc4f6adeea8a24058, was queued at submission and includes a separately bounded n=26 run; the local PASS is independent of that pending CI.

## 5. General five-vertex-side exclusion

**Theorem.** Under the nonsquare-h rank-six bipartite hypotheses of Sections 1–2, neither side can have size five, at any order.

Normalize U by a signed diagonal conjugation to have first row all positive. This is only a coordinate choice, not a claim that switching preserves depth or nonnegativity. The six other upper-triangle signs have 64 possibilities. Their exact characteristic polynomials, with multiplicities, are:

| characteristic polynomial | count |
|---|---:|
| (x−4)(x+1)^4 | 1 |
| (x−1)(x+1)^2(x²−x−8) | 10 |
| (x−3)(x+1)^2(x²+x−4) | 15 |
| (x−1)^2(x+1)(x²+x−8) | 10 |
| (x−1)^2(x+3)(x²−x−4) | 15 |
| x(x²−5)^2 | 12 |
| (x−1)^4(x+4) | 1 |

The table can be reproduced by the exact characteristic recurrence in the [profile generator](../sims/rank_six_profiles_agent45.py): start P=I, set P←PU for k=1..5, compute c_k=−(tr U^k+Σ_{i=1}^{k−1} c_i tr U^(k−i))/k. The only nonsingular monic degree-three divisor of trace zero, up to negation of the original S, is (x+1)(x²−x−8), in the second row. All ten normalized sign matrices in that row are obtained by normalizing the matrices with just one negative edge (one for each of the ten edge positions, with six not incident to the root and four incident to it yielding distinct normalized stars). Thus choose U' with exactly one negative edge, between vertices e_1,e_2. Let E={e_1,e_2}, T the other three vertices.

The span L' contains the two-dimensional quotient on vectors constant on E and on T: its characteristic polynomial is x²−x−8. The antisymmetric line on E has eigenvalue +1, and the sum-zero space on T has eigenvalue −1. Therefore L' consists of the quotient plus a line in the sum-zero T space, so its orthogonal projector P' sends the E coordinates of any sign column w' to their average a=(w'_{e_1}+w'_{e_2})/2 and preserves the sum of the three T coordinates.

The block identities of Section 2 yield C'=−U'P'W'/2 in these signed coordinates, where C' is an integral signed version of C. For the E coordinates of any column of C' this gives (a−Σ_{i∈T} w'_i)/2. The sum of three signs is odd, so integrality forces a odd, i.e. w'_{e_1}=w'_{e_2}. But then the two rows of W' have inner product b>0, whereas W'W'ᵀ=hI−U'² prescribes their inner product −3. Contradiction. The argument permits arbitrary undoing signs and requires no search of the larger side.

## 6. Exact principal-matrix census for sides seven, nine and eleven

For a rank-six bipartite excess at n=18 or 22, Section 1 implies that a is odd, a≤n/2, and all rows and columns of C=M/2 are nonzero. We have already handled a=3,5. The remaining possible a are 7,9 (n=18) and 7,9,11 (n=22).

The normalized principal Seidel matrix U' is classified up to simultaneous permutation and sign conjugation. For a=7, the Python generator enumerates all 2^15 normalized matrices, computes exact characteristic polynomials and groups by them. It examines all permutations of each admitted representative, normalizing the first row again, to remove its orbit. For a=9,11, a faster independent inductive census is in [twograph_rank_six_agent45.cpp](../sims/twograph_rank_six_agent45.cpp). The induction is complete: every switching class at order k+1 restricts on k vertices to a previously retained class; after relabeling and switching those k vertices, switch the new vertex to make its first entry positive. All 2^(k−1) sign extensions of each k-representative are enumerated.

For exact deduplication, two normalized matrices are switching-equivalent up to permutation iff their signed triangle products agree under that permutation. The reverse implication follows by defining the diagonal switches from the signs incident to one root. The C++ routine first uses invariant per-pair negative-triangle counts and invariant vertex signatures; hash collisions merely admit extra comparisons. It then searches for an actual bijection preserving all triangle products and pair counts, and discards only upon finding such a bijection. The unrestricted class counts through size ten are 1,1,2,3,7,16,54,243,2038,33120 (starting at size one).

At the final extension, let p(x) be the previous characteristic polynomial, M the old principal matrix and w the new sign column. The new polynomial is x p(x)−wᵀ adj(xI−M)w. The adjugate coefficient matrices A_j follow A_0=I and A_j=M A_{j−1}+c_j I with c_j=−tr(M A_{j−1})/j. For every j, the quadratic form wᵀ A_j w is evaluated simultaneously on the sign cube by an exact integer Walsh transform: constant coefficient Σ_i (A_j)_ii, pair-character coefficient 2(A_j)_it. The implementation independently rechecks every emitted polynomial by direct recurrence.

Necessary tests are:

1. The characteristic polynomial has a factor x³−ell x−tau with ell odd, 0<ell<h, tau positive even (complementation makes it positive), 27 tau²≤4 ell³, the integrality conditions of Section 2, and three roots of squares strictly below h. For the latter, the squared-root polynomial is z³−2ell z²+ell² z−tau²; substituting z=h+y yields all positive coefficients iff all its real roots are below h. The test only uses the forward necessary implication. The cubic-divisor test is exact Horner reduction modulo the cubic.
2. hI−U'² is positive semidefinite because it equals W'W'ᵀ. With P the characteristic polynomial of U', form Q(z)=(-1)^a P(sqrt z)P(−sqrt z). Its roots are the squared eigenvalues of U'. The coefficients of Q(h+y) must all be nonnegative; as the roots are real, this condition is also sufficient.
3. For equal sides, det(hI−U'²)=det(W')² must be an integer square with square root divisible by 2^(a−1), since subtracting one sign row from all the others extracts a factor two from each. Zero is permitted. Evaluate Q(h) exactly.

The integer sizes are bounded for these specific instances. For full Seidel order a≤11, Σ|c_j|≤(1+sqrt(a−1))^a by Cauchy and AM–GM on its eigenvalues; convolution and shifting to h+y have absolute sum bounded by (1+h+a−1)^a≤32^11. The adjugate recurrence through k≤10 has norms bounded by 2^k(k−1)^j and its Walsh sums by k² times the maximum entry. In cubic reduction, the weighted norm |a_0|+8|a_1|+64|a_2| grows by at most 8 per multiplication by x since 8³≥8ell+tau, so all Horner coefficients are within (8+sqrt(10))^11. Evaluation at ±sqrt(h) has absolute value ≤(h+a−1)^(a/2) because tr U'=0. All these bounds fit signed 64-bit arithmetic. In the Python recurrence for direct a≤7 matrices or the admitted larger matrices, the spectral norms of U' and hI−U'² are at most 10 and 21 respectively; powers through 11 and intermediate matrix dot products likewise fit int64. All projectors and subsequent tests are exact SymPy rational arithmetic.

Results (augmentations are from size a−1, not the number of labeled matrices):

| n | a | augmentations | cubic pass | PSD pass | determinant pass | switching classes |
|---:|---:|---:|---:|---:|---:|---:|
|18|9|31,104|329|22|22|4|
|22|9|31,104|391|141|141|14|
|22|11|16,957,440|26,262|1,048|83|7|

For a=7 the direct normalized census gives 54 distinct characteristic polynomials at both orders. At n=18, 3,787 matrices in eight polynomial classes admit a positive-tau cubic before PSD, and five switching classes remain after PSD. At n=22, 3,997 matrices in ten polynomial classes admit a cubic, and eight switching classes remain after PSD.

## 7. Exhaustive rational projectors and cross columns

For each retained principal matrix and each admitted cubic, write P_L for the orthogonal projection onto the three-dimensional rational space L'. From Section 2, on L' the relation M=−H K holds, and W' maps R' into L' and its orthogonal complement into L'^perp. Hence on the entire rectangular block
     
    C' = −U' P_L W'/2,
    G'=C'C'ᵀ = (hU'²−U'^4)P_L/4.

Thus G' is rational integral, its diagonal strictly positive (no isolated excess row), and it is sign-conjugate to an entrywise nonnegative matrix. These constraints make the rational projector search finite even when U' has repeated eigenvalues.

Factor the characteristic polynomial over Q. A selected irreducible factor included with its full multiplicity in the cubic forces the full corresponding rational eigenspace; project onto ker f(U') by a rational nullspace basis E, as E(EᵀE)^−1Eᵀ. In every admitted case at a≤11, there is at most one partially selected factor; it is linear, and either the selected subspace or its complement within that eigenspace has dimension one. This property is asserted on the actual polynomial factors, not assumed for general orders. Include all fully selected spaces in P_0, and include the whole partial eigenspace as well when removing a line. With weight q=lambda²(h−lambda²)/4>0 for that eigenvalue, G'=G_0±D where D=q vvᵀ/(vᵀv) is a rational rank-one positive matrix in that eigenspace. Since G' is integral, each D_ii belongs to the finite set of rational values that give a positive integer G'_ii and obey 0≤D_ii≤q(E_projection)_ii. Its trace must equal q.

Choose independent row coordinates of a rational basis of the eigenspace, so those coordinates uniquely determine a vector there. Enumerate the finitely many admissible diagonal values on these pivot rows. At least one is positive; select the first, j. The pivot entries of D's column j are determined up to signs by (D_ij)²=D_ii D_jj; enumerate all exact rational square roots and signs. Reconstruct the entire column v' in the eigenspace by the rational inverse of the pivot basis, and check ||v'||²=D_jj q. Set D=v'v'ᵀ/D_jj. Check G_0±D integral with positive diagonal. This covers every actual rational projector because its pivot column and signs occur in the enumeration; no numerical tolerance or bound on a lattice denominator is used.

For each resulting projector and G', enumerate all diagonal signs T with T_0=1 such that T G' T is entrywise nonnegative. This is necessary for the actual C, and the overall sign of T can be absorbed into W'. For every sign column w' with first entry +1, compute c'=−U'P_L w'/2 exactly. Reject nonintegral or zero c' (full support). If T c' is nonnegative, retain the oriented column (T w',T c'); if it is nonpositive, negate both; otherwise neither sign is possible. There is only one possible orientation because c' is nonzero. The original matrix U is T U' T; no switching invariance of depth is used.

The remaining unknown is the multiset of b such columns. Their unoriented normalized signs have exact pairwise row distances (b+(U'²)_ij)/2. Enumerate the rows of this sign matrix in order, first row fixed positive. Each cell represents columns with identical prefix bits; only prefixes of allowed sign columns are admitted. In each cell of size L choose the count s of negative signs in the new row. Its distance contribution to a previous row is s or L−s. The remaining cells can contribute at most their combined size, giving exact safe interval bounds. Split the cell, recurse; at the last row each cell is an allowed full column, so the multiset is completely specified. This covers every multiset up to permuting columns. The implementation rechecks W Wᵀ=hI−U², rank C=3 and all rows nonzero on each emitted profile.

| n | a | integral projector candidates | cross-edge profiles |
|---:|---:|---:|---:|
|18|5|3|0|
|22|5|0|0|
|18|7|12|120|
|22|7|1|480|
|18|9|1|0|
|22|9|0|0|
|22|11|1|0|

For the 600 seven-side profiles, the unknown edges in Q are filled by the same relabeling-safe row/cell search as Section 4, with cells initialized by full W and C columns and required distances D+2C_ij across the parts, D within each part. The [generalized C++ search](../sims/rank_six_profile_search_agent45.cpp) tests positive partial-involution witnesses on processed rows (also tests the entire initial side) and rejects exact distinguishing-count infeasibility. No full survivors:

| n | profiles | expanded nodes | generated rows | future-pair prunes | involution prunes | deepest row |
|---:|---:|---:|---:|---:|---:|---:|
|18|120|243|139|0|16|12|
|22|480|2785|2373|0|68|10|

The row conservation identity holds separately in every profile, and the initial-side witness test rejected zero of these particular profiles.

## 8. Combined conclusion and reproducibility

**Complete scoped theorem (author level): at n=18 and n=22 no graph of maximal asymmetric depth m−1 has bipartite Seidel excess of rank six.** Sections 1–4 cover size three, Section 5 excludes size five for all nonsquare h, and Sections 6–7 cover all remaining odd sizes. Together with the previous rank-four and balanced-pair exclusions, every possible extremizer at either order now has rank B≥8 or rank B=6 with nonbipartite support. This is not a full exclusion of either order. At n=26, Section 4 excludes the three-vertex side, but the square h=25 case lies outside the nonsquare parity argument and other side sizes remain open. No distinct-original count increment; external priority and independent review remain pending.

Local exact source pins:
- [rank_six_profiles_agent45.py](../sims/rank_six_profiles_agent45.py) 1159d201caa294e3d1823c74116447ff8a237049 (NumPy 2.3.5, SymPy 1.14.0);
- [twograph_rank_six_agent45.cpp](../sims/twograph_rank_six_agent45.cpp) cb79d51575ca947004b7e497a9b30e15c3577c3b;
- [rank_six_profile_search_agent45.cpp](../sims/rank_six_profile_search_agent45.cpp) 2af09ab3c224069c39b05f1316a6dcda6027961a.

From the dossier root, compile both C++ files with g++ -std=c++17 -O3 -Wall -Wextra -Werror. For a=5,7 run the Python file with n a --out /tmp/profiles, and pass the nonempty a=7 outputs to the search executable via stdin. For a=9,11 run the twograph executable a (n−1) > /tmp/classes, then the Python file n a --input /tmp/classes --out /tmp/profiles; these outputs are empty. All commands completed locally. The push-triggered CI [run 49632507327](https://github.com/FlareZ123/sniper/actions/runs/49632507327) on head 192a519da9b640d40318ff96a15c5e849c5edf20 pins all three exact source blobs and asserts the class/profile counts; queued at checkpoint, not reported as completed. The separate side-three/Lean run 49629335270 is also queued. No numerical eigensolver or unbounded random search is part of the proof.
