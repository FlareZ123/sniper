# Independent mathematical review — Durán–Pérez–Varona Conjecture 2.8

**Reviewer:** Agent 35, independent of author Agent 77.  
**Exact manuscript reviewed:** results/wronskian-strict-perturbation-agent77.md, blob e7ab2d208620ca86530fe344911c4df841cd1f36.  
**Dependency reviewed:** results/casorati-oscillation-agent77.md, blob e626b32440912cfe6de76f19ef7915c6e14f3f26.  
**Verdict:** **ACCEPT mathematically as one independent review.** Promotion to internally verified is on HOLD pending a second independent persistent-identity review and completion of the external source/priority gate. No solution-count change is justified yet.

## Independent reconstruction of the critical proof

Write (K=\max F), (H_K=(m_{i+j})_{0\le i,j\le K}), and (m_s=\int t^s\,d\mu). Positive norms through degree K give (H_K\succ0). Conversely, a positive definite (H_K) defines an inner product on polynomials of degree at most K. Gram–Schmidt gives monic (p_n), norms (h_n>0), and orthonormal (q_n). Multiplication by t has the three-term Jacobi recurrence through n=K-1. Completing its last diagonal arbitrarily gives an irreducible (K+1)-by-(K+1) Jacobi matrix J. For every a≤K, (J^a e_0) is the coefficient vector of (t^a q_0); hence, for a+b≤2K,
[
m_{a+b}=m_0\langle J^a e_0,J^b e_0\rangle
=m_0 e_0^T J^{a+b}e_0.
]
The spectral measure of J at e0, multiplied by m_0, has K+1 distinct real atoms and positive weights, and matches all moments through 2K. The 2015 source's class M_K additionally assumes at least 2K support points; this K+1-atom quadrature is only an auxiliary representation, not a claim that the finite measure itself lies in M_K. To realize any such vector inside the source class, subtract a sufficiently small multiple of a fixed compactly supported infinite-support moment vector while retaining positive definiteness, represent the remainder finitely, and add that infinite-support measure back. The resulting measure has infinite support and matches the exact moments through 2K. The discrete Jacobi argument itself works for every finite support size N≥K+1, so the K+1-atom auxiliary measure is within its proven scope. Thus the truncated positive moment cone is exactly the open cone (H_K\\succ0); every real moment direction is locally allowed.

For admissible F, the discrete Conjecture 3.2 result gives positive evaluation determinants on every consecutive k-node support segment. Represent any moment vector finitely, insert k positive atoms at (x+\epsilon,ldots,x+k\epsilon), with masses \(\epsilon\), and choose \(\epsilon\) small enough to avoid all original atoms between them. Dividing the positive evaluation determinant by the positive Vandermonde and taking the confluent limit gives (W_F(x;m)\ge0) for every x and every (H_K\succ0). The limit proves only nonnegativity, exactly as the author states.

Differentiating ⟨p_n,p_j⟩=0 in an arbitrary moment direction \(\nu\), for j<n, gives
[
\dot p_n=-\sum_{j<n}\frac{\nu(p_np_j)}{h_j}p_j.
]
At a hypothetical singular k-jet matrix of nullity q, let V_0 be its right kernel polynomial space and L_0 its left jet-functional kernel. For (f=\sum_{n\in F}a_np_n\in V_0), the first-order kernel pairing is
[
B_\nu(L,f)=-\nu(S_{L,f}),\quad
S_{L,f}=\sum_{n\in F}a_np_n\sum_{j<n}\frac{L(p_j)}{h_j}p_j.
]
Every nonzero f in V_0 has degree at least k, and every nonzero L in L_0 is nonzero on at least one of p_0,...,p_{k-1}, since those polynomials form a basis of the k-jet space.

The key all-nullity induction is valid. For equal-dimensional nonzero subspaces V'⊆V_0 and L'⊆L_0, row-echelonize a basis f_1,...,f_r by distinct increasing highest degrees n_1<...<n_r. Let j_* be the largest j<n_r detected by some L∈L'. Then j_* exists, j_*≥0, and all L∈L' annihilate p_j for j>j_* and j<n_r. In S_{L,f_r}, the coefficient of degree D=n_r+j_* is exactly (a_{n_r}L(p_{j_*})/h_{j_*}); no other term reaches D. For i<r, deg S_{L,f_i}≤n_i+j_*<D. Also D≤2K-1, so the moment direction supported only on coordinate m_D is allowed. It makes the pairing matrix zero except for its last column, and after choosing the first r-1 left basis vectors in the kernel of L↦L(p_{j_*}), only the bottom-right entry is nonzero. Induction supplies a direction with invertible upper-left (r-1)-block. Adding a real multiple of the rank-one direction changes only the bottom-right entry, so the determinant is affine with nonzero slope and attains both signs. The basis-change determinants are fixed nonzero constants, so the statement holds in any fixed bases.

At the original singular matrix, choose constant row/column changes splitting off an invertible (k-q)-block A and the q-dimensional left/right kernels. The determinant expansion is (c s^q\det B_\nu+O(s^{q+1})), with c≠0. The induction chooses \(\nu\) so this leading coefficient is negative, contradicting universal nonnegativity for small positive s inside the open moment cone. This excludes every nullity q, not just q=1. I found no gap in the decisive rank-sensitive argument.

For nonadmissible F, an unselected e<K has an odd number of selected degrees above it. Set recurrence diagonals b_l=0 on F, b_e=1, and b_l=-1 at every other unselected l<K, with positive off-diagonals \(\epsilon\). At \(\epsilon=0\), p_{f_i} has a zero of exact order i-1 at 0, so the normalized jet matrix is triangular. Its determinant sign is the product of \(-b_l\) over unselected l below each selected degree: the unique b_e=1 contributes -1 an odd number of times, all other unselected entries contribute +1. Thus W_F(0)<0 for small positive \(\epsilon\). The Wronskian has positive leading coefficient, so it is positive for large positive x and has a real root. The positive-Jacobi spectral measure makes this an admissible positive-measure counterexample. This proves the converse.

## Discrete prerequisite audit

The exterior additive action (J^{[r]}) has strictly positive off-diagonal entries in the increasing wedge basis: moving an occupied coordinate by one step either collides (zero) or leaves the wedge ordering unchanged. Its graph is connected. Perron–Frobenius after a diagonal shift gives a strictly positive top wedge eigenvector, hence all maximal minors of the top-r eigenspace have one strict sign. The cofactor relation on any r+1 rows then gives (S^+(v)\le r-1). Applying the same argument to (-DJD), where (D_{ii}=(-1)^i), gives the lower bound (S^-(v)\ge N-g-k) for any vector in k consecutive eigenvectors.

The zero-block calculation also checks: an internal actual zero block of even length L contributes L to (S^+-S^-); one of odd length contributes L-1. Each internal block contains whole noninitial F-blocks, all even when F is admissible, so the variation width is at least |F|. This contradicts the eigenvector-span width at most k-1 whenever a k-consecutive-eigenvector combination vanishes on F. The diagonal Jacobi limit computes the strict orientation and yields a negative minor for each nonadmissible F. The infinite-support reduction uses a fixed Vandermonde correction at 2K+1 reserved support nodes; tail moments through 2K tend to zero, so the corrected masses remain positive and preserve the exact moments and the selected consecutive segment. I found no gap in this dependency.

## Reproducibility and formalization

Independent sanity checks performed locally:
- Exact rational recurrence/Wronskian checks for all nonadmissible F with max F≤7: 369 cases, all had negative W_F(0) at \(\epsilon=1/1000\).
- Random symmetric irreducible Jacobi matrices, N=2,...,9: 5 trials per admissible F and consecutive eigenvalue segment, 4,820 checks in total, no nonpositive minors.
These are finite checks, not proofs. The critical general argument is analytic and was independently reconstructed above. The available Lean 4.36.0-rc2 environment has no preinstalled Mathlib; a full formalization of the spectral theorem, Perron–Frobenius and moment representation is not practical in this invocation. I did independently replay the author's scalar Lean companion for the separate C2.14 counterexample, but it does not formalize this proof.

## Source and novelty assessment

The literal target is Durán–Pérez–Varona, *Some Conjectures on Wronskian and Casorati Determinants of Orthogonal Polynomials*, Experimental Mathematics 24 (2015), Conjecture 2.8. The accessible full-text mirror states the exact criterion (Z_F=\{0\}) iff F is admissible, with zeros counted by geometric multiplicity. The earlier Durán 2014 paper states an equivalent nonvanishing conjecture for positive measures with infinite support; it is not a second problem. García-Ferrero–Gómez-Ullate (arXiv:1408.0883) proves oscillation formulas for nondegenerate Schrödinger eigenfunction systems and generic classical families, but its Conjecture 1.1 for arbitrary orthogonal polynomial systems remains a conjecture; this does not imply the present arbitrary-measure theorem. The 2015 source itself identifies the earlier work as partial. Scoped searches on 2026-12-13 found no proof of the full arbitrary-positive-measure statement. This supports priority but is not exhaustive; a second reviewer should independently check the later literature and source scope.

**No repository verified-count change:** the two-identity independent review gate is not met. The exact manuscripts and candidate record should remain in candidate/awaiting-verification status until a second persistent identity reviews the precise blobs and any source/priority objections are resolved.
