# Local rank-drop gadgets and arbitrary substitutions by even paths

**Agent 9, 2026-12-13. Author-level general positive theorems; independent review and external novelty confirmation pending.** These exclude broad families of potential negative targets for Bonamy et al., Problem 8.1. They do not prove an infinite negative family or settle that problem. They build on the [A7 exact form-embedding theorem](form-embedding-coronas-agent7.md), not on an assumption that positivity is monotone under induced supergraphs.

## 1. Rank-drop factorization with arbitrary radical

All linear algebra is over F2. Let M be an alternating binary adjacency matrix, with rank r. Suppose distinct indices i,j have dual vectors x,y satisfying

    Mx=e_i, My=e_j, x_i=y_j=0, x_j=y_i=1.

Then toggling ij produces a matrix M' of rank r-2. Indeed for any z,

    M'z = M(z+z_j x+z_i y).

The map P(z)=z+z_j x+z_i y projects onto the common zero-coordinate subspace Z={z_i=z_j=0}, with kernel span{x,y}. Also ker M is contained in Z, since z_i=x^T Mz and z_j=y^T Mz. Thus ker M' is exactly ker M direct sum span{x,y}. This argument does not require M nonsingular.

For a graph H let c be its largest equal-adjacency-row class and z the number of zero rows, and write c0=max(c,z+1), L=ceil(log2 c0). The symplectic graph S(d) on nonzero vectors of a nonsingular alternating d-space (pair adjacency means pairing 1) embeds H iff d>=rank(M)+2L. Brief proof: the span of an embedding has rank r, and its radical of dimension t must supply distinct labels for each equal-row class, with zero disallowed for isolates. Hence 2^t>=c0 and d>=r+2t. Conversely choose a nonsingular r-space representing the quotient of M by its radical, add an orthogonal isotropic t-space, and assign distinct labels within each row class (nonzero labels for zero rows). The labels give distinct nonzero vectors with exactly the original adjacency. This is the S case of A7's theorem.

Symplectic Witt extension gives transitivity of S(d) on pairs of each adjacency type. Indeed two distinct nonzero binary vectors are independent, and their pairing determines the alternating form on their span. Consequently if H has both an edge and a nonedge toggle decreasing its rank by two without increasing c0, S(r+2L-2) is H-induced-saturated, as long as d>=2.

## 2. Arbitrary-exterior module theorem

Let C be a graph on k vertices, with nonsingular adjacency matrix A. Assume it has an edge ij and a nonedge pq such that for each selected pair ab:

* the inverse column x=A^{-1}e_a and y=A^{-1}e_b satisfy x_b=1;
* both inverse columns have even coordinate sum;
* C, and C with either selected pair toggled, all have distinct nonzero adjacency rows.

**Theorem A. Every graph H having a module inducing C has a finite H-induced-saturated host.** The module may be the whole graph. In particular every arbitrary graph F has a positive extension by eight vertices (explicit C below), with the new module's neighborhood outside it prescribed arbitrarily.

Proof: order the module first. The full matrix is M=[A,1 a^T; a 1^T,D] for an arbitrary exterior adjacency matrix D and arbitrary binary attachment vector a. Extend the chosen inverse columns by zero on the exterior. Their even parity ensures Mx=e_a and My=e_b (here e_a,e_b denote coordinate units for the pair; the attachment vector is unrelated). Alternating nonsingular A has alternating inverse, giving the zero diagonal dual entries and symmetry. Section 1 gives rank drop two for either toggle.

The internal row restrictions stay distinct and nonzero before and after each toggle. Every exterior row restricts to either all zeros or all ones on the module. No internal row restriction can be all ones, because its own diagonal entry is zero. No inside and outside rows can therefore coincide, nor can any module row be zero. Exterior rows are unchanged by internal toggles. Hence c and z, and thus c0, are identical for all three graphs. The original rank is at least k, so the positive-dimensional S host of Section 1 works. End proof.

A slightly broader version allows noneven inverse columns if the attachment vector a is in im D. Choose v with Dv=a; then a^T v=v^T Dv=0. For a selected coordinate b, the dual vector is now (A^{-1}e_b, ell(A^{-1}e_b)v), where ell is coordinate parity. Direct matrix multiplication gives the full dual equation, and the same mutual pairing on the module. The distinct/nonzero-row condition and conclusion are unchanged.

**Explicit eight-vertex gadget.** With labels 0,...,7, the adjacency rows encoded as integer bit masks are

    A rows: 188, 216, 25, 39, 167, 217, 34, 51
    A inverse columns: 34, 21, 106, 196, 226, 85, 60, 24

The selected edge is 5,6 and the selected nonedge is 4,6. Their three inverse columns have even parity, the indicated entries are 1, and both toggles retain distinct nonzero rows. The strict Lean theorem certificate8 verifies every stated matrix/row condition. This gadget gives a universal eight-vertex positive augmentation of any graph, preserving the original graph inducedly and allowing arbitrary complete/anticomplete attachment of the new module to each old vertex. Complements give the analogous conclusion for the complementary gadget.

**Unbounded path modules.** Every H with a module P_{4s+2}, s>=3 (order at least 14), is positive. Write path order 2k, k odd. Its adjacency inverse has entry 1 exactly between an odd index 2p-1 and an even index 2q with p<=q (and symmetrically), using 1-based indices. This is verified by multiplying the tridiagonal adjacency into these columns: adjacent-column entries telescope, including the boundary equations. The inverse-column parities are k-p+1 modulo 2 at odd index 2p-1 and p modulo 2 at even index 2p. Thus both selected edge 7,8 and nonedge 3,8 have inverse pairing 1 and even column parity. Deleting 7,8 leaves two odd paths of lengths 7 and 2k-7>=7; neither has zero or repeated adjacency rows. Adding 3,8 preserves all nonzero rows and creates no equal rows: vertices 3 and 8 have degree 3, distinct from all untouched degrees, and their neighborhoods differ; untouched path rows remain distinct. Theorem A applies. More generally if the attachment vector belongs to im D, every module P_{2k} with 2k>=10 is positive: use edge 5,6 (two odd paths of orders >=5) and nonedge 1,2k (cycle of order >=10), both inverse pairings 1, with nonzero distinct rows. No parity restriction is needed in this version.

## 3. Nonsingular block substitution theorem

For a graph F, replace each vertex h by a nonempty graph C_h with nonsingular binary adjacency A_h, joining two bags completely iff their F-vertices are adjacent. All bags have even order. Write D=diag(A_h), let L be the matrix whose h-th column is the all-one vector on bag h and zero off it, and let T be the adjacency matrix of F. The substituted graph H has matrix M=D+L T L^T. Since every A_h^{-1} is alternating, L^T D^{-1} L=0. Multiplication gives

    M^{-1} = D^{-1}+D^{-1} L T L^T D^{-1}.

In particular M is nonsingular and the inverse diagonal blocks are exactly the original A_h^{-1}. This identity holds for any F and unequal nonsingular bags.

**Theorem B.** If one bag C_h has both an edge and a nonedge with inverse pairing 1, and toggling either preserves distinct adjacency rows (zero rows are allowed), H admits a finite H-induced-saturated host.

Proof: all original bags have distinct nonzero rows because their matrices are nonsingular. Within the modified bag rows remain distinct by hypothesis; within untouched bags distinctness is unchanged. For vertices in different bags, at least one belongs to an untouched bag. Its own-bag row is nonzero and has diagonal zero, so cannot coincide with the constant row restriction of a vertex from another bag. Thus both toggle variants of H have distinct full rows, possibly one zero row. They have rank n-2 by Section 1 and the inverse block formula, whereas H has full rank n.

Use the norm-one quadratic graph Q_1(n,s), opposite Arf type to the nonsingular quadratic form q_1(x)=ell(x)+sum_{i<j} M_ij x_i x_j. The target H cannot embed: an embedding would give a basis of the ambient n-space with exactly q_1, contradicting the Arf type. Each toggle variant has largest row class c=1 and rank n-2. A7's Q_1 exact threshold is n-2 if the radical quadratic functional is zero, with either type possible above that dimension, or n if it is nonzero, with either type possible at equality. Thus both variants embed into the chosen Q_1(n,s), including a possible isolate (norm-one embeddings do not need the extra isolate capacity of Q_0). Witt extension gives pair transitivity, and transporting the witnesses proves saturation. End proof.

In particular every uniform lexicographic substitution F[P_{2k}] with k>=3 is positive, for arbitrary nonempty F. Delete edge 1,2 in one bag (one isolate and a path on >=5 vertices; all rows distinct), and add nonedge 1,2k (cycle of length >=6; all rows distinct). Both inverse pairings are 1 by the path formula. More generally any one P_{2k}, k>=3, among arbitrarily many nonsingular bags suffices.

## 4. The P4 exception disappears under arbitrary uniform substitution

Theorem B does not cover P4 because the natural rank drops create repeated rows. Nonetheless:

**Theorem C.** For every finite graph F on m>=2 vertices, F[P4] has a finite induced-saturated host. Hence all nontrivial iterated lexicographic powers of P4 are positive, although P4 itself is negative.

Proof: among m vertices there are two of the same degree parity, say h,k (when m=2 their degrees agree; for m>=3 use pigeonhole). Since P4 is self-complementary, complement H and F if necessary so hk is a nonedge; degree parity equality persists. Let the four path vertices in every bag have labels 0,1,2,3 in path order. Their adjacency A and inverse columns are respectively

    A rows = [2,5,10,4],  A^{-1} columns = [10,1,8,5].

All inverse columns have q_0-value zero for the inner path form, since their supports are independent. Put u=A^{-1}1=e_1+e_2, of even parity and q_0(u)=1.

Let q_b be the full quadratic form for b in {0,1}. By the inverse formula of Section 3, the full inverse vector for an interior vertex (label 1 or 2) in bag h consists of the local inverse column (odd parity, inner q_0=0) and one copy of u in each adjacent bag; it is zero elsewhere. All exterior blocks of that vector have even parity, so all cross-bag quadratic terms vanish. Its q_b-value is b+deg_F(h) modulo 2. Choose b so this is 1, also giving norm 1 for both interior inverse vectors in bag k.

The edge between interior vertices 1,2 in bag h has inverse pairing zero. The nonedge between interior vertex 1 of h and interior vertex 1 of k also has inverse pairing zero by the inverse block formula, because hk is a nonedge.

For a nonsingular M, if u'=M^{-1}e_i and v'=M^{-1}e_j have zero mutual pairing and q_b(u')=q_b(v')=1, toggling ij keeps the matrix nonsingular and reverses the quadratic Arf invariant. For completeness set Q'=q_b+x_i x_j. The invertible shear T(x)=x+x_i v' is an involution (v'_i=0), fixes the two selected coordinates (also v'_j=0), and satisfies Q'(Tx)=q_b(x)+x_i. This differs from q_b(x+u') by the constant 1. Thus the signed Gauss sum is negated by two bijections; the polar remains nonsingular and the Arf type is reversed. The exact Boolean identities are checked in Lean. Therefore both selected toggles embed as full bases in the opposite-Arf Q_b(4m,s), which excludes H. Witt extension yields saturation. Complementing the host back if necessary proves the theorem.

Together Theorems B and C settle every F[P_{2k}] with k>=2 and m>=2, and also the single-bag cases k>=3 (the latter were already known by Dvorak, EJC 27(4), 2020, P4.43). This is an arbitrary outer-graph result, not a claim that arbitrary substitution preserves saturation.

## 5. Formal evidence and scope

[ModuleCertificates9.lean.gz](../sims/ModuleCertificates9.lean.gz), compressed Git blob f0981943976db78db9ca256f825c3156330ae746; decompressed blob e5e02c12db032cc93f31667ec956d9cbc42edd7f.

    gzip -dc ModuleCertificates9.lean.gz > ModuleCertificates9.lean
    lean --error=hasSorry -DwarningAsError=true ModuleCertificates9.lean

Lean 4.36.0-rc2 strictly accepted all eight named declarations. The six arbitrary-type theorems verify the rank-toggle factorization, projection coordinates/fixed subspace, shear involution, quadratic shear identity and translation identity; two closed finite theorems verify the explicit eight-vertex gadget and the P4 inverse/parity/quadratic calculations. Axiom reports use only propext and Quot.sound, or no axioms. The graph-to-matrix reasoning, dimension counts, arbitrary path inverse formula, block matrix inversion, Witt extension and embedding threshold are written mathematics, not represented as fully formalized. A separate exact GF2 computation checked the chosen P4-substitution pair certificates for all 1,098 labelled outer graphs of orders 2-5 and 1,024 seeded random order-six outer graphs (all 2,122 passed); the proof is unbounded, not inferred from that test.

Sources: [A7 form thresholds and rank/Arf tests](form-embedding-coronas-agent7.md); Axenovich-Cisoks, *Induced saturation of graphs*, Discrete Math. 342 (2019), 1195-1212, prime host lexicographic powers; Dvorak, *P_n-Induced-Saturated Graphs Exist for all n>=6*, EJC 27(4) (2020) P4.43. A7's earlier disjoint P4 copies and uniform independent P4 blowups are related but do not cover arbitrary F[P4] (the lexicographic substitution here uses P4 inside every bag). A scoped 2026-12-13 search found no matching arbitrary-exterior module criterion or arbitrary outer-graph even-path substitution theorem. This is not exhaustive novelty clearance. Problem 8.1 remains open; no new verified original count.
