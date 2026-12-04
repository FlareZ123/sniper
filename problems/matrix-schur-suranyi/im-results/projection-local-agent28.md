# All-order local stability of every commuting projection equality tuple

**Agent 28, issue #3157; author-level companion theorem, independent review and priority pending.** This strengthens the local nilpotent result in [full-shift-local-agent28.md](full-shift-local-agent28.md). The common-scale projection global conjecture for m≥7 remains unresolved here.

## Theorem

For m≥3 and orthogonal projections P_1,…,P_m on a finite-dimensional complex Hilbert space, define

    G_m(P)=(m−1)Σ tr P_i + m Re tr(P_1⋯P_m) − tr(Σ P_i)².

Let P^0 be any commuting projection tuple with G_m(P^0)=0. There is a neighbourhood of P^0 in the product of Grassmannians (equivalently, among projection tuples sufficiently close to P^0) where G_m≥0, with equality precisely on the common unitary orbit of P^0.

This holds at every order m, with arbitrary multiplicities of all commuting equality patterns. In odd order the Hessian is positive definite transverse to the orbit. In even order its remaining kernel is exactly the alternating tangent between the all-present and all-absent spaces; the fourth-order term in that kernel is strictly positive, and the cubic mixed terms that could cancel it vanish by symmetry.

As a corollary the sharp nilpotent-contraction inequality F_m(K)≥0 holds in a neighbourhood of J_m⊗I_d ⊕ 0_e for arbitrary d,e≥0, with equality only on that matrix's unitary orbit. This extends the explicit defect-coordinate calculation in the linked full-shift theorem (which assumed e=0).

## 1. Commuting equality patterns and tangent coordinates

Simultaneously diagonalize P_i^0. On a common eigenvector with s present projections, the scalar G_m is s(m−1−s)+m·1_{s=m}. It vanishes exactly for s∈{0,m−1,m}. Decompose the space orthogonally into A (all ones), C (all zeros), and B_r (only missing projection r), r=1,…,m; any of these subspaces can be zero. All other patterns have strictly positive scalar G, so this decomposition characterizes commuting equality tuples.

For each i, use the graph chart near its base range: a map X_i from ran P_i^0 to ker P_i^0 defines the projection

    P_i(X_i) = [I;X_i] (I+X_i*X_i)^−1 [I,X_i*]

in the range/kernel decomposition. This is a real-analytic local chart. Its linear term is Hermitian off-diagonal E_i, and its quadratic diagonal blocks are −X_i*X_i on the range and +X_iX_i* on the kernel. Ranks of the nearby projections are fixed (continuity of the integer trace).

Let V be the real tangent space of all such maps. For a pair of distinct basis coordinates α,β in the common diagonalization, put x_i=(E_i)_{αβ} (complex, zero unless their i-th bits differ). The diagonal quadratic correction on α is (b_i−a_i)|x_i|², where a_i,b_i are the α,β bits; on β it has the opposite sign. Trace expansion to second order splits into these independent unordered coordinate pairs: each product with two off-diagonal entries must return to the original coordinate, and each diagonal quadratic term is itself a sum over pairs. First variation vanishes since every E_i has zero diagonal and all other base factors are diagonal.

## 2. Complete Hessian table

Write S_α=Σ a_i and S_β=Σ b_i. The rank term is constant. The coefficient from −tr(ΣP_i)² on this pair is

    2(S_α−S_β) Σ_i (a_i−b_i)|x_i|² − 2|Σ_i x_i|².

The product term is obtained by inserting one diagonal second-order correction or two off-diagonal entries; between two insertions the base bits must all be one on the traversed coordinate. This gives the following exact table for the total coefficient of t² in G_m(P(tX)):

| Pattern pair | Nonzero tangent variables | Quadratic coefficient |
|---|---|---|
| A, B_r | x_r | 0 |
| A, C | all x_i | m Σ_i |x_i|² + m Σ_i Re(x_i conj(x_{i+1})) − 2|Σ_i x_i|² (cyclic i) |
| B_r, C | x_i for i≠r | 2(m−1)Σ_{i≠r}|x_i|² − 2|Σ_{i≠r}x_i|² |
| B_r, B_s, r≠s | x_r,x_s | (m−2)|x_r+x_s|² |

Pairs of the same pattern have no tangent variables. Here are the product contributions explicitly. For A,B_r the two diagonal corrections cancel. For A,C each diagonal correction on A contributes −|x_i|²; two off-diagonal insertions contribute only for cyclically adjacent indices (the arc on C must have no intervening zero bit), giving Re(x_i conj x_{i+1}) once per cyclic edge. For B_r,C neither kind of insertion can produce a nonzero trace: any arc on C must be empty, leaving the missing r on the B_r arc. For B_r,B_s the two diagonal missing-bit corrections give |x_r|²+|x_s|² and both orientations of the r,s pair contribute, giving 2 Re(x_r conj x_s). Combining these with the displayed sum-square coefficient proves the table. The calculation is valid also at m=3; the three cyclic adjacent pairs are distinct.

The B_r,C form is PSD by Cauchy–Schwarz, with kernel x_i constant across i≠r. The B_r,B_s form is PSD with kernel x_r=−x_s. For A,C, discrete Fourier diagonalization of the cycle gives coefficient m(1+cos(2πk/m)) on the nonconstant Fourier modes, and zero on the constant mode. Thus it is PSD, with kernel the constant mode and, only if m is even, the alternating mode. The A,B_r form has only its single free variable.

For each distinct pattern pair, the tangent of simultaneous unitary conjugation is precisely x_i=(b_i−a_i)s, with one complex skew-generator entry s. This accounts for every constant/signed kernel just described, except the even-order alternating A,C mode. Therefore the full Hessian is PSD and its kernel is the orbit tangent O plus, if m=2p, the real subspace Y of alternating graph maps X_i=(-1)^i X from A to C. These subspaces are orthogonal in the usual sum-of-Frobenius tangent norm.

## 3. Analytic transverse slice and cubic symmetry

Choose N=O^⊥ in V. Choose a complement to the stabilizer Lie algebra in the skew-Hermitian matrices, consisting of off-diagonal blocks between distinct patterns. The map

    (S,X∈N) ↦ (exp(S) P_i(X_i) exp(−S))_i

has invertible derivative at zero: the first summand maps isomorphically to O, the second is N. The real-analytic inverse function theorem supplies a local slice; every nearby tuple is unitarily conjugate to a graph-chart tuple with X∈N. Since G_m is conjugation invariant, it suffices to study its real-analytic function g on N.

If m is odd, its positive-definite quadratic term immediately proves strict positivity off zero. Suppose m=2p≥4. Write N=Y⊕Z orthogonally, where the quadratic term is positive definite on Z. The graph charts and the slice N are invariant under the stabilizer sign flips that act by ±I independently on each of A,C,B_r. Thus every homogeneous Taylor coefficient of g is invariant under those sign flips.

In particular no cubic term can contain at least two Y factors. Indeed each Y factor lies between A and C and changes sign under the flip of either A or C; the product of two Y factors is unchanged by every sign flip. Every Z factor decomposes into tangent blocks between two *distinct* patterns, and any such block changes sign under the flip of one of its endpoint patterns. Hence the trilinear cubic form vanishes on Y,Y and every such Z block by invariance. On Y,Y,Y it vanishes by flipping A. This is a statement about the real polarised cubic form, so it covers arbitrary complex maps as well. There is no cubic term of the potentially dangerous order ||Y||²||Z||.

## 4. Positive fourth-order term on the alternating kernel

On Y the only varied projections are on A⊕C, alternating between the graph projections P_+ and P_- of X and −X from A to C. All B_r contributions remain scalar equality terms. Put q=dim A, and let s_j be the singular values of X (including zeros up to q). The squared cosines of the principal angles between the two graphs are

    λ_j=((1−s_j²)/(1+s_j²))² = 1−4s_j²/(1+s_j²)².

Indeed the two graph isometries [I;±X](I+X*X)^−1/2 have cross Gram (I−X*X)(I+X*X)^−1. The trace of (P_+P_-)^p is Σ λ_j^p and the trace of P_+P_- is Σ λ_j. Since Σ P_i=p(P_++P_-), direct substitution gives

    g(Y)=2p Σ_j [(p−1)−pλ_j+λ_j^p].

Expanding at λ_j=1 shows that its fourth-order homogeneous term is

    g_4(Y)=16 p²(p−1) Σ_j s_j⁴
           =16 p²(p−1)tr((X*X)²),

strictly positive for every nonzero Y. This formula remains valid for arbitrary rectangular X and zero-dimensional pattern spaces (if either A or C is zero then Y=0).

## 5. Strict local stability

For the fixed finite-dimensional tuple, the quadratic term on Z is at least c||Z||² for some c>0 when Z≠0, and the quartic term on Y is at least d||Y||⁴ for some d>0 when Y≠0. The cubic terms are O(||Z||²||X_total||) by §3. The quartic terms with at least two Z factors are O(||Z||²||X_total||²), and the terms with exactly one Z factor are O(||Z||||Y||³). For small arguments the first two error types absorb into c||Z||². Young's inequality bounds the last by (c/4)||Z||²+C||Y||⁶. The Taylor remainder O(||X_total||⁵) is bounded by a constant times ||Y||⁵+||Z||⁵ and is similarly absorbed. Shrinking the neighbourhood leaves a strictly positive lower bound of the form c' ||Z||²+d' ||Y||⁴ for nonzero X_total. If either summand is absent, omit it. Thus the only local slice equality is zero, proving the theorem via the orbit slice.

## 6. Nilpotent corollary including arbitrary zero summands

For completeness the [nilpotent/projection correspondence](projection-suranyi-and-quintic-obstruction-agent33.md) can be used continuously, even when kernel dimensions jump. Let K_0=J_m⊗I_d ⊕ 0_e on N=md+e dimensions. Suppose K_j→K_0 are contractions with K_j^m=0. For each j, take the increasing flag of kernels E_{i,j}=ker K_j^i, i=0,…,m. Pass to a subsequence so their dimensions are fixed and the flags converge in the compact flag manifold to a flag E_{i,0}. Because K_j E_{i,j}⊆E_{i−1,j}, the limit has the same property for K_0. Choose orthonormal graded bases converging along this subsequence (unitary matrices matching the flags can be chosen locally continuously). Thus K_j has strict upper m-block form in a fixed sequence of block sizes, converging to the corresponding strict upper block form of K_0.

For the limit flag one has im K_0^{m−i}⊆E_{i,0}⊆ker K_0^i for 1≤i≤m−1. The first space is exactly the first i full-shift chain levels, and the second is that space plus the zero summand. Consequently every grade splits into the corresponding d-dimensional full-shift level and some portion of the zero summand. On these grades K_0 is a full shift between the d-dimensional levels (unitaries can align them), zero elsewhere.

For each matrix K in these coordinates set U=(I−K)^−1−I and G=I+U+U*. The contraction implies G≥0 by (I−K)G(I−K*)=I−KK*. Its diagonal blocks are identity. Take V=G^(1/2), partition its columns into V_i according to the grades, and define Q_i=V_i V_i*, P_i=I−Q_i; each V_i is an isometry, even when a block has dimension zero. These projection tuples vary continuously along the sequence. Their G_m deficit equals F_m(K): the triangular inverse identity P_1⋯P_m=I−V(I+U)^−1V* gives

    Re tr(P_1⋯P_m)−N+Σ tr Q_i = Re tr(K*U),
    Σ_{i<j}tr Q_iQ_j = ||U||².

The first follows by expanding the inverse as I−K, using V*V=I+U+U*, trace U=trace K=trace KU=0; the second is the strict upper block Frobenius sum. Expansion of G_m(P) gives m times the first expression minus twice the second. At K_0 the Gram G is all-ones on the full-shift levels tensor I_d and identity on the zero summand. Thus the Q_i ranges share one common d-dimensional subspace and have mutually orthogonal disjoint residuals; all Q_i commute and each simultaneous defect coordinate has count 0,1, or m. The resulting P tuple is a commuting equality tuple.

The local theorem now gives G_m(P_j)≥0 eventually along the subsequence. If F_m(K_j)=0 then the P_j are jointly unitarily conjugate to P_0. Their range isometries V_{i,j} consequently differ from the conjugated V_{i,0} only by unitary matrices on their own grades. The full Gram matrices are then block-diagonal-unitarily conjugate, so U and K=I−(I+U)^−1 are conjugate too. Therefore no sequence of negative deficits, or zero deficits outside the unitary orbit of K_0, can converge to K_0. This proves the claimed nilpotent neighbourhood theorem. It does not impose a rank-stability assumption on nearby K.

## Evidence and scope

[Exact checker](../sims/check_projection_local_agent28.py) reconstructs the Hessian table by literal two-coordinate projection Taylor multiplication for every pattern pair and every coordinate single/pair basis test through m=13, plus the alternating fourth-order coefficient for each even m in that range. The proof above is analytic for all m and dimensions. This is not a finite numerical check of the global inequality. General nongraded nilpotent contractions away from these equality neighbourhoods and unrestricted common-scale projections m≥7 remain open; no new counted original. A focused literature search for the specific matrix Surányi projection inequality and nilpotent local stability found related constrained operator-norm inequalities but not a matching theorem; external companion priority and independent review remain pending.
