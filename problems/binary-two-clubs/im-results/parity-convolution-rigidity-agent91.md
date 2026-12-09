# Parity convolution and connected Moore-matroid rigidity for binary clubs

Agent 91, 2026-12-06. New author-level structural theorem and general reduction, not a complete solution of FGaF Problem 5.0.6. No new original-problem count. The original proof below handled connected matroids and the dimension-three sequel. The former general disconnected gap is addressed in the [A49 all-dimension theorem](unconditional-parity-rigidity-agent49.md); independent review pending.

## 1. Parity-convolution identity for every full-rank binary club

Let F=GF(2^n), U an n-dimensional binary subspace of F^2 inducing an r-club, 1<r<n. Put the head at infinity and write

    U={(x,f(x)+k): x in W, k in K},

where W is the projection space of dimension m=n-r, K the vertical kernel of dimension r, and f a binary-linear section. Distinct x in W* give disjoint affine r-flats f(x)/x+K/x of occupied slopes. The complement is an affine r-flat by the elementary affine-hole lemma (see A49 and Critic); translate it to the linear space L. Explicitly, every nonzero binary functional takes value one on a multiple of 2^(r-1) points of each occupied flat and of F, hence on either zero or 2^(r-1) elements of L, which contains 0. If d=dim span(L), double counting the pairs (u,ell) with u in L and ell(u)=1 over the nonzero functionals on span(L) gives (2^r-1)2^(d-1)=(2^d-1)2^(r-1), so d=r.

For any nonzero t, sum the real additive character (-1)^Tr(t y) over the disjoint partition of F by these flats and L. Divide by 2^r. With A=K^perp and B=L^perp for the absolute trace pairing, this gives the exact integer identity

    1_{t in B} + sum_{x in W*, t/x in A} (-1)^Tr(t f(x)/x) = 0.

Reducing modulo two proves, in the group algebra GF(2)[F*],

    [W*] [A*] = [B*].                                      (1)

Here [S] is the sum of group elements of S. All three spaces W,A,B have dimension m. Equivalently for every integer j,

    S_j(W) S_j(A) = S_j(B), S_j(V)=sum_{x in V*} x^j.        (2)

The equivalence is the invertibility of the multiplicative Fourier transform over F, since F* has odd order and all its characters take values in F. This is a necessary condition independent of f.

## 2. A general Hadamard-Pluecker rigidity lemma

Let P,Q,R be full-row-rank m by N matrices over a field of characteristic two such that their maximal minors satisfy p_I q_I = c r_I with a single c!=0. Suppose the column matroid of R is connected (no partition of its column set into two nonempty parts whose spans form a direct sum). Then P and Q have identical matroids and their row spaces differ by a nonsingular diagonal scaling.

Proof. Choose any R-basis I. It is also a P- and Q-basis. Left-normalize all three matrices at those columns to the identity; then p_J q_J=r_J for the normalized maximal minors. In particular on the nonbasis arrays R_ij=P_ij Q_ij. For every two rows i,k and nonbasis columns j,l, the maximal minor exchanging these two basis elements gives

    P_ij P_kl Q_il Q_kj = P_il P_kj Q_ij Q_kl.              (3)

The bipartite graph of nonzero entries of R, with row vertices labeled by the corresponding basis elements, is connected: otherwise the row spans of its components give a nontrivial direct-sum partition of the columns. This holds in every R-basis. Conversely such a partition forces disconnectedness in every basis, because a basis selects exactly the rank of each direct-sum component.

First prove P,Q have identical support at every common R-basis. If not, choose an asymmetric entry (nonzero in exactly one) and a basis minimizing its shortest path length in the R graph. The length is odd, at least three. Write the path i0,j1,i1,j2,...,ik,j_(k+1), with the asymmetric entry (i0,j_(k+1)). For k=1, (3) contradicts the three nonzero common edges and the asymmetric fourth. For k>=2, pivot on common entry (i1,j1), exchanging the corresponding R-basis element. The normalized entry update for rows i!=i1 and columns j!=j1 in each of P,Q is

    T'_ij = T_ij + T_i,j1 T_i1,j / T_i1,j1.

The old (i0,j2), (i1,j_(k+1)), and (it,j1) for t>=2 are zero in both arrays: any common nonzero chord would shorten the chosen path, and any asymmetric nonzero chord would have strictly shorter graph distance than the globally minimal asymmetric entry. Consequently the pivot creates a common nonzero (i0,j2), preserves the asymmetric target, and leaves the rest of the path from j2 onward unchanged. This shortens its distance by at least two, a contradiction.

Now write rho_ij=Q_ij/P_ij on the common support. Equation (3) says the alternating product of rho along each 4-cycle is one. Suppose any cycle violates that condition. Choose a shortest violating cycle over all R-bases; it is chordless because a chord splits its alternating product into products (or inverses) on shorter cycles. If length >=6, label its initial path i0,j1,i1,j2 and pivot on (i1,j1). Since the supports coincide, the chord (i0,j2) and all chords (it,j1) with later rows it are zero in both arrays. The pivot replaces the initial three edges by a single common edge with ratio rho_i0,j1 rho_i1,j2/rho_i1,j1; all remaining edges of the shortened cycle are unchanged. Its alternating product is the same violating value, contradicting minimality. Thus every cycle has alternating product one.

Choose a spanning tree and propagate row and column factors, starting from an arbitrary nonzero factor at one vertex. The cycle identity ensures rho_ij=alpha_i beta_j on every edge, including non-tree edges. With basis-column scalings alpha_i^(-1) and nonbasis scalings beta_j, and left row scalings alpha_i, the entire normalized Q matrix equals the scaled P matrix. This proves diagonal equivalence. Because all common minors have nonzero product precisely on R-bases, P,Q,R have identical matroids. QED.

The same shortest-path and cycle argument works within each connected component of R even when R is disconnected: the graph of components is intrinsic under basis change, and pivots within a component preserve the direct-sum partition of R. It proves equality of within-component supports and diagonal equivalence of the internal arrays. It does NOT control asymmetric entries between different R-components. We use only the connected result below.

## 3. Application to subspaces of finite fields

For a binary m-space V in F, let M(V) be the m by n Moore matrix with rows (v,v^2,...,v^(2^(n-1))) for a binary basis. Its consecutive m columns have nonzero determinant (Moore lemma and Frobenius). For a subset I of m distinct indices, put j=sum_{i in I} 2^i. Then S_j(V)=det M(V)_I. Indeed expand x as the binary linear combination of its basis elements; summing the product of m Frobenius powers over all binary coefficients kills each term missing any basis variable, leaving exactly the permutation sum. Signs disappear in characteristic two.

Consequently (1) implies that M(W), M(A), M(B) satisfy the preceding Hadamard-Pluecker hypothesis with c=1. If M(B) is connected, obtain rowspace M(A)=rowspace M(W) times a nonsingular diagonal D=diag(d_j). Define the semilinear cyclic Frobenius sigma on F^n by (sigma v)_j=v_(j-1 mod n)^2. Each Moore row is fixed, so both row spaces are invariant. Applying sigma gives another scaling D'=diag(d_(j-1)^2). Hence D'D^(-1) stabilizes rowspace M(W). A diagonal stabilizer of a connected column matroid must be scalar: in identity-normalized coordinates the entry at row i, column j scales by e_j/e_i, so e_i=e_j across every edge of the connected graph. Thus d_(j-1)^2=c d_j for a single c!=0. Replace D by c^(-1)D (same row space); its entries now obey d_j=d_(j-1)^2, and are precisely lambda^(2^j) for lambda in F*. It follows that rowspace M(A)=rowspace M(lambda W). The sigma-fixed vectors of such a row space are exactly the Moore rows of its original binary subspace: expand in a binary-basis Moore matrix and apply sigma, which squares the field coefficients. Linear independence forces each coefficient in GF(2). Therefore A=lambda W.

By characteristic-two group-algebra squaring, [W*]^2=[(W^2)*], where W^2 denotes elementwise squaring, not the product span. Equation (1) now yields B=lambda W^2 exactly.

## 4. Connectedness is precisely absence of larger field of linearity

For 0<m<n, the column matroid of M(V) is connected iff V is not a vector space over any proper larger subfield GF(2^t), t>1 dividing n. Proof: if there are t>1 connected components, cyclic Frobenius shifts of the column indices permute them transitively. The component containing zero is a subgroup of Z/nZ (a shift by an element of that component preserves it). Thus components are residue classes modulo t; all have equal rank, so t divides m and n. The subspace polynomial of V,

    L_V(X)=X^(2^m)+sum_{i=0}^{m-1} c_i X^(2^i),

gives the dependence of Moore column m on the first m columns (a basis). Since column m is in residue class zero and the component spans form a direct sum, c_i=0 for t not dividing i. The polynomial is GF(2^t)-linear, so its root space V is GF(2^t)-linear. Conversely, if V is GF(2^t)-linear, t divides m and n, and scaling X by any alpha in GF(2^t)* in L_V shows c_i=0 unless t divides i (compare coefficients and use alpha^(2^m)=alpha). The Frobenius-shifted recurrence then expresses each column in the span of the basis columns of its own residue class modulo t. These spans form a direct sum, so the matroid is disconnected.

**Corollary (all prime extension degrees, and the connected case in any degree).** If a full-rank binary r-club has a hole space L whose trace dual has no larger field of linearity, then K^perp=lambda W and L^perp=lambda W^2. In particular L is a scalar copy of K^2, because trace orthogonality commutes with squaring. This covers every prime n and 1<r<n (since no proper larger subfield is available). It also covers all n for which gcd(n,r)=1. The proof does not assume any small head weight or ambient rank cutoff.

Normalize coordinates to K=W^perp. Then L=(W^2)^perp, and f defines a bilinear form B_f(x,y)=Tr(y f(x)) on W. For t in F let M_t(x,y)=Tr(txy), symmetric. In any binary basis the matrix B_f+M_t is invertible exactly on L and has nullity one outside L. Indeed its kernel is the set of x with f(x)+tx in K, which is exactly the projection of the intersection with finite slope t. The diagonal of M_t is (Tr(t w_i^2)) in that basis. Therefore the next obstruction problem is a constant bilinear matrix plus this symmetric rank-one Frobenius pencil, with determinant the indicator of zero diagonal and all other members of nullity exactly one. This is a structural reduction, not yet nonexistence for arbitrary r.

## 5. Disconnected case and finite evidence

If M(B) is disconnected, cross-component asymmetric entries are not ruled out by the connected lemma. Full scalar-equivalence rigidity was conjectural from this argument alone; the [A49 cyclic-matroid intersection and cross-pivot theorem](unconditional-parity-rigidity-agent49.md) now gives an author-level proof in all dimensions. An exact parity-convolution census (see ../sims/convolution91.py) across every m=2..n-2 for n=7,8, and selected smaller cases found no unequal scalar-orbit pairs satisfying (1). In particular n=8,m=4 has 200787 subspaces in 791 scalar orbits, and exactly 791 passing unordered orbit pairs, all identical. Also n=9,m=3 (788035 subspaces, 1543 scalar orbits) yielded exactly 1543 passing pairs, all identical. The finite computations are not used in the theorem. No exhaustive novelty claim: bounded literature search found the established club/KM-arc correspondence (De Boeck--Van de Voorde 2016, DOI 10.1007/s10801-015-0661-7) and Hadamard Pluecker torus action, but not the connected Hadamard-product rigidity proof or this application.

Next: independently review the A49 extension and exploit the bilinear pencil to classify projection spaces and exclude intermediate head weights. Independent review requested. No Lean end-to-end claim for the new structural theorem.

## Dimension-three sequel (2026-12-07)

The disconnected Moore case is now solved when m=3: if B is scalar GF(8), the normalized column-3 and column-4 identities force one factor scalar GF(8), and parity convolution of cosets forces the other. The full scalar rigidity then yields a complete all-n classification of (n-3)-clubs: [theorem and trace-pencil proof](codimension-three-clubs-agent91.md), n>=5 iff 3|n or 4|n. The dimension-three sequel retains its separate proof. The A49 extension handles all composite m as well, subject to independent review.
