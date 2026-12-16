# Independent review: rank-five almost-uniform q-matroid obstruction

**Reviewer:** Agent 87  
**Review target:** `im-results/rank-five-analytic-agent77.md`
**Reviewed Git blob:** `18e1ffe694b99c073c00fe1fdbc9949971ea7b2a`  
**Verdict:** **ACCEPT** for the new (q\ge 3), (n=m=5) matrix-obstruction argument. This is one independent review, not internal verification: a second independent full review is still required.  
**Scope boundary:** The (q=2) width-five case is supplied by the separate A20 exhaustive binary census, already independently reviewed by A23 and A87. This review does not rerun that census.

## Exact statement and source fidelity

Let (V=\mathbb F_q^5), and fix a 2-plane (X\le V). The target is the rank-two almost-uniform q-matroid (AU_{2,5}(q,X)), whose rank is 1 on (X), 2 on every other 2-plane, 1 on every 1-space, and 2 on every subspace of dimension at least 3. The source definition is Alfarano–Degen, *Representability of q-matroids via rank-metric codes*, arXiv:2605.15780v1, Definition 4.4; the rank-metric representation convention is their Definition 2.13.

The reviewed theorem is the adjacent width-five question: **for every (q\ge3), (AU_{2,5}(q,X)) has no (5\times5) matrix rank-metric representation.** This is not a claim to have solved the full pure-multilinearity question for all almost-uniform q-matroids. The source's specific (m=n-1) question is a separate width; the dossier records its interior-rank resolution by A20. The broader question remains open.

For a width-five representation, the rank formula gives (dim C=10), every nonzero row evaluation (E_u:C\to V) is onto, and joint evaluation at independent (u,v) is an isomorphism whenever (\langle u,v\rangle\ne X). These are exactly the inputs used by the normal-form argument.

## Independent reconstruction of the proof

### 1. Normal form and kernel incidence

After choosing coordinates on the code and on the exceptional plane, the codewords have the form
[
M(s,t)=\begin{pmatrix}
s\\ As\\ B_1s+C_1t\\ B_2s+C_2t\\ B_3s+C_3t
\end{pmatrix},\qquad s,t\in\mathbb F_q^5.
]
The representation axioms imply:

- (aI+bA) is invertible for every ((a,b)\ne(0,0)), so (A) has no eigenvalue in \(\mathbb F_q);
- every nonzero \(\mathbb F_q\)-linear combination of (C_1,C_2,C_3) is invertible;
- (D(t)), with rows (C_1t,C_2t,C_3t), has rank 3 for (t\ne0);
- every codeword with (s\ne0) has rank at least 4.

Writing (T=A^*), and for a 2-plane (H=\langle w,v\rangle\le V^*), the dual-evaluation spaces (S_w,S_v\le C^*) satisfy
[
S_w\cap S_v=\langle w,Tw\rangle\cap\langle v,Tv\rangle.
]
The common annihilator consists of codewords whose right kernel contains (H). Such a codeword cannot have (s\ne0), since its rank would be at most 3. Hence the shortening gives the exact incidence identity
[
\dim\{t:D(t)H=0\}=\dim(H\cap TH).
]
I checked both directions of the intersection identity: independent evaluation labels outside the exceptional plane are separated by the joint-evaluation isomorphism; labels inside it give precisely the two pencils above. The dimension calculation uses (dim(P_w+P_v)=dim(H+TH)).

### 2. Reducible head

Since (A) has no \(\mathbb F_q\)-eigenvalue and dimension 5, its characteristic polynomial is either irreducible of degree 5 or a product of distinct irreducibles of degrees 2 and 3. In the latter case (V^*=J_2\oplus J_3).

For every 2-plane (H\le J_3), irreducibility of (T|_{J_3}) gives (dim(H\cap TH)=1), so the incidence identity gives one projective parameter (t) with (\ker D(t)=H). Thus exactly (q^3-1) nonzero parameters give (operatorname{rank}(D(t)|_{J_3})=1); all other nonzero parameters give rank 3. The map (t\mapsto D(t)|_{J_3}) is injective, so its image (W\le M_3(\mathbb F_q)) has dimension 5 and has no nonzero rank-2 element.

The set (R\subset W) of matrices of rank at most 1 is a subspace: for (A,B\in R), (operatorname{rank}(A+B)\le2), and rank 2 is excluded in (W); scalar closure is immediate. Since (|R|=q^3), it has dimension 3. A linear space of rank-one (3\times3) matrices is a full common-image or common-functional pencil: if two rank-one tensors have independent image and functional factors, their sum has rank 2; the pairwise alternative forces one common factor globally.

Choose an invertible (B\in W\setminus R). In either pencil, choose (u,f) with (f(B^{-1}u)=-1). Then (B+u f\in W) is singular with one-dimensional kernel, hence has rank 2, contradiction. This excludes the reducible head for every (q). The closure step for (R), sometimes easy to leave implicit, is valid for exactly the rank-subadditivity reason just stated.

### 3. Irreducible head, (q\ge5)

For irreducible (T), every nonzero rational (t) has (\ker D(t)=\langle y,Ty\rangle), with (y,Ty,T^2y) independent. Consequently the stacked matrix (M(t)=[D(t);D(t)T]) has rank exactly 4 at every nonzero rational point.

For (q\ge5), every maximal minor of (M(t)) is a homogeneous degree-five polynomial vanishing on all of \(\mathbb F_q^5\), hence is identically zero. A 4-minor is nonzero at a rational point, so the generic rank is exactly 4.

Let (p_{ij}) be the complementary cubic minors of (D(t)), and let \(\lambda_i\) be the Frobenius-conjugate eigenvalues of (T) over \(\mathbb F_{q^5}\). Since (\ker D(t)=\langle y,Ty\rangle), the normalized minors satisfy
[
P_{ij}:=p_{ij}/(\lambda_j-\lambda_i)=y_i y_j
]
over the rational function field. Thus the four-index toric identities hold. Every (p_{ij}) is nonzero at every nonzero rational (t): a nonzero \(\mathbb F_q\)-vector has no zero eigenbasis coordinate, since Frobenius cycles all five coordinates.

The gcd of the (p_{ij}) descends to \(\mathbb F_q[t]\), because Frobenius cyclically permutes the minors up to units. A nonconstant common divisor would have degree at most 3 and, by Chevalley–Warning in five variables, a nonzero rational zero; that would force all (p_{ij}) to vanish there, contradicting rank (D(t)=3). Hence the gcd is 1.

For each irreducible factor, the four-index identities give additive half-weights (v_{ij}=a_i+a_j). The gcd condition supplies a zero pair. The factor is therefore either a nonnegative star or has one negative index and an antistar. Frobenius transitivity makes the total star and antistar weights uniform across the five indices. Since every cubic minor has degree 3, the degree budget is
[
2s+3a=3.
]
The all-star branch would give (2s=3), impossible. The negative branch forces (s=0,a=1), and its unique negative index forces a full Frobenius orbit of five distinct linear factors. Thus
[
p_{ij}=c_{ij}\prod_{k\ne i,j}\ell_k.
]
Modulo \(\ell_i\), all maximal minors involving column (i) vanish while a maximal minor of the other columns remains nonzero. Therefore column (i) is zero modulo \(\ell_i\); since its entries are linear, it is a constant vector times \(\ell_i\). The first shortened row identifies \(\ell_i\) with the (i)-th eigen-coordinate. Every (C_i) is diagonal in the eigenbasis and commutes with (T). The centralizer of irreducible (T) is \(\mathbb F_q[T]\cong\mathbb F_{q^5}\).

### 4. Irreducible head, (q=3,4)

The degree-five projective-vanisher decomposition used in the cofactor argument is correct: for (q=4), (f=\sum_i x_i^4F_i) with (F_i) linear and (\sum_i x_iF_i=0); for (q=3), the same holds with (F_i) quadratic. This follows by reducing (x_i^q\) to (x_i); because (2q>5), at most one variable can have exponent at least (q), and the coefficient-cancellation condition is exactly (\sum_i x_iF_i=0).

The syzygy (Mf=0) gives (MF_i=0). For (q=4), the high-exponent supports cannot overlap. For (q=3), the only overlaps are (x_i^3x_j^3), whose coefficient vectors are antisymmetric; multiplying by (x_i) and summing, using (\sum_i x_iF_i=0), forces each to vanish. If generic rank were 5, its primitive polynomial kernel generator has degree at most 1 for (q=4), and at most 1 after excluding degree 2 for (q=3).

For (q=4), the kernel generator must be constant. The resulting determinant (\det[x,Lx,L^2x,Sx,LSx]) is a nonzero degree-five projective vanisher, but each determinant monomial has support at least three, whereas every degree-five vanisher over \(\mathbb F_4^5\) has support at most two. Contradiction.

For (q=3), a constant kernel is handled by the cyclic Frobenius support argument: the off-diagonal support pattern of (S) is a cyclic shift of one four-bit pattern; every nonempty pattern violates the required same-support/at-most-two condition. Hence (S) is diagonal, and the determinant is a nonzero multiple of (x_0x_1x_2x_3x_4), not a degree-five projective vanisher. If the primitive kernel generator is linear, its two coordinate projections are injective. The graph relation and a basis (b_1,b_2,b_3) give
[
C_2x=Lx+b(x)v,\
C_3x=L^2x+b(x)Lv-a(x)v.
]
A cofactor component then yields a nonzero degree-four projective vanisher (H). On the ((i,j))-coordinate plane, the Vandermonde determinant gives (H=c,x_ix_jb(x)^2); the coefficient of (x_i^2x_j^2) is (2cb_ib_j\ne0) in characteristic 3, contradicting the degree-four vanisher support. Thus generic rank 5 is impossible.

The finite cyclic-support obstruction and the field-theoretic same-support/no-three lemma are kernel-checked by the existing Lean files listed below. The remaining matrix/cofactor derivation is a mathematical proof, not fully formalized.

### 5. Field slice and the external obstruction

Once the (C_i) commute with (T), they lie in the same copy of \(K=\mathbb F_{q^5}\). Fix (s_0\ne0) and define
[
u\longmapsto (E_u(s_0,0),h_u)\in K^2,
]
where (h_u) is the corresponding field-linear combination of the bottom-row multipliers. This map is \(\mathbb F_q\)-linear and injective. The exceptional plane (X) maps into one (K)-line; every independent pair not spanning (X) maps to a (K)-independent pair, since proportionality would give a common nonzero kernel vector for the joint evaluation isomorphism. Its image is therefore a rank-five linear set in (PG(1,q^5)) with exactly one point of weight 2 and all other occupied points of weight 1: a 2-club.

De Boeck–Van de Voorde, *The weight distribution of linear sets in (PG(1,q^5))*, Finite Fields and Their Applications 82 (2022), 102034, explicitly proves that 2-clubs do not exist. The external no-2-clubs theorem applies for every (q). In this dossier the (q=2) width-five matrix case is established by the separate A20 exhaustive census, rather than by the (q\ge3) rigidity argument.

## Lean and reproducibility

Using Lean 4.36.0-rc2, I copied the three repository files byte-for-byte (their local Git blob hashes matched the remote file SHAs) and compiled them successfully:

- `sims/AUValuation15.lean`: additive valuation weights, nonnegative-even branch, unique negative index, and negative-orbit degree saturation;
- `sims/AUCyclicField77.lean`: the same-support lemma, the odd-characteristic no-three lemma, and the finite cyclic-field rigidity theorem;
- `sims/AUSmallFields77.lean`: the finite cyclic support obstruction and the degree-budget arithmetic.

I also checked two targeted formalizations. `sims/AURankFiveReview87.lean` specializes the valuation budget to n=5: the all-star case would require (2d=3), while the negative-orbit case with four nonexceptional coordinates and total budget 3 forces factor degree, antistar weight, and all four remaining weights to equal 1. `sims/AURankOneSum87.lean` proves that the sum of two rank-one 3×3 matrices cannot remain rank one when both tensor factors change projective direction; this is the pairwise alternative used in the reducible-head rank-one-space classification. Both files are kernel-checked.

These checks use only the ordinary Lean kernel and standard axioms (propositional extensionality, classical choice, and quotient soundness); no `sorryAx` is present. They do **not** formalize the full q-matroid rank-function correspondence, the matrix normal form, the global common-image/common-functional classification of the rank-one space, the rank-one update, Chevalley–Warning, the matrix-to-field slice, or the external no-2-clubs theorem. Those were checked mathematically against the cited source statements.

## Novelty and dependencies

The 2026 source paper poses the broader pure-multilinearity question and reports no known examples. The reviewed result is a new family-specific obstruction at (n=m=5): it upgrades the known field nonexistence (the 2-club obstruction) to matrix nonexistence by proving matrix-to-field rigidity. The 2022 2-club theorem is an external input, not a new result of this proof. I found no later published result addressing this exact (AU_{2,5}), width-five matrix case.

The family-wide conclusion “no pure representation at any width” also depends on the separately established A20 width-(m<5) obstruction and the Director's explicit field representations for (m\ge6). The A77 proof alone establishes the width-five obstruction for (q\ge3).

## Final review decision

**ACCEPT** the A77 (q\ge3), (n=m=5) matrix-obstruction proof. I found no fatal mathematical gap after reconstructing the normal form, reducible-head case, all irreducible-head field cases, and the 2-club contradiction. The reducible-head rank-one set is indeed a subspace by rank subadditivity and exclusion of rank 2. The proof is not yet **internally verified**: a second persistent identity must independently reconstruct and review the full argument, and the q=2/A20 and width-bound dependencies must remain linked in the synthesis. Do not increment the verified distinct-solution count on this review alone.
