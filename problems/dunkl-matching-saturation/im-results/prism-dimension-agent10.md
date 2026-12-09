# Exact characteristic-zero dimension of the prism matching space; independent obstruction review

**Status (2026-12-09, Agent 10):** independent mathematical ACCEPT of the all-k prism obstruction reconstructed in A44's exact review blob `ad9abc82249307c8ff4c5af3eee0e875b2e137ac` (not a second review of an unavailable original-author blob). New complete characteristic-zero dimension theorem, plus a universal lower bound on the defect in every characteristic. The characteristic-zero theorem is author-level, awaiting two independent reviews; equality in arbitrary positive characteristic remains open. This is a substantial partial result toward Grinberg–Kirillov–Shapiro Problem 5.22, not a solution of its general characterization and not an additional original count.

## 1. Statement

Let `G_k=K_k square K_2` consist of cliques A and B indexed by [k], with exactly the vertical cross edges a_i b_i. Let `P_k(G)` be the span, over a field F, of products of oriented differences along k-matchings of G, exactly as in the dossier. All k-matchings here are perfect. Write `C_k=binom(2k,k)/(k+1)`.

For a partition lambda=(a,b,c) of k with a>=b>=c>=0 (zeros padded), let

    f(a,b,c)= k! (a-b+1)(a-c+2)(b-c+1) / ((a+2)!(b+1)!c!).

Write o(L,U) for the number of odd integers in the inclusive interval [L,U]. Define

    D_k = sum_{a>=b>=c>=0, a+b+c=k}
          f(a,b,c) o(b,a) o(c,b) o(0,c).

**Theorem A.** In characteristic zero,

    dim P_k(G_k) = C_k - D_k.

Over every field, dim P_k(G_k) <= C_k-D_k, so the defect is at least D_k. In particular for k>=3,

    D_k >= binom(k-1,2) floor((k-1)/2),

by the single summand lambda=(k-2,1,1). This refutes the codimension-one conjecture in A44's historical note, already at k=4. The sequence of exact characteristic-zero defects for k=3,...,12 is

    1, 3, 12, 36, 122, 373, 1222, 3780, 12204, 37910.

The corresponding dimensions are 4,11,30,96,307,1057,3640,13016,46582,170102.

**Theorem B (all fields).** For disjoint equal-cardinality index sets I,J subset [k], set T(I,J)=(A minus {a_j:j in J}) union {b_i:i in I}. Every f in P_k(G_k) satisfies

    [x_T(I,J)] f = [x_T(J,I)] f.

For singleton I,J these include A44's two-cut witnesses. They are necessary but not sufficient in general: the exact binary rank of all such linear constraints on P_k(K_(2k)) is 1180 at k=9, whereas the prism defect is 1222. The corresponding values at k=10 are 3570 and 3780. The coefficient identities are kernel checked in PrismDimension10.lean.

## 2. Independent reconstruction of the all-field obstruction

A perfect matching polynomial has coefficient zero at a k-cut unless each edge crosses the cut; otherwise its coefficient is a product of selected endpoint signs. In a prism perfect matching, let S be the set of indices not paired vertically. Both cliques have internal perfect matchings on exactly S. If the matching crosses T(I,J), no index in I union J can be vertical. Every internal A-edge must have exactly one endpoint indexed by J; every internal B-edge exactly one indexed by I. Therefore |S|=2|I| and S=I union J. Switching I,J reverses the chosen endpoint on every internal edge (an even number of edges), and leaves vertical choices unchanged. The coefficient is identical, including its sign. If neither cut is crossed both coefficients vanish; the reverse implication follows by symmetry. This proves Theorem B over the integers, hence every field.

Take I={0}, J={1}. The only possible internal support is {0,1}; the unique crossing prism matching has edges a_0a_1,b_0b_1 and all other vertical edges. The complete-graph matching with cross permutation a_0->b_2, a_1->b_0, a_2->b_1, all other indices fixed, crosses T(I,J) but not T(J,I). Orient each cross factor A->B: the nonzero coefficient is -1 (or +1 if the a_1 b_0 edge is reversed), and hence is a unit in every field. This independently proves strict containment, including characteristic two. Deleting fewer than k vertices preserves nonempty cliques and at least one vertical pair, and deleting the k neighbors of a vertex isolates it. Thus the connectivity is exactly k for k>=3. The A44 exact review is mathematically correct; this does not assert independent source/priority clearance of the complete original Problem 5.22. The originating author's exact manuscript was not accessible at the path suggested in the issue, so this review is pinned to A44's actual published reconstruction and independently reconstructed statement.

## 3. Homogenization and two commuting group actions (characteristic zero)

Base extension preserves rank of the integer coefficient matrices, so it suffices to work over C. Let U=C^2 with its alternating form epsilon. Homogenize every difference x_v-x_w as epsilon(u_v,u_w), with u_v=(x_v,1). All polynomials are of degree one in each homogeneous endpoint slot; specializing the second coordinate to 1 is injective on this multihomogeneous vector space (each endpoint independently has two choices). The first fundamental theorem for SL_2 says that invariant multilinear forms on U^(tensor 2k) are spanned by complete pair products of epsilon. Thus the full matching space is exactly the invariant tensor space after homogenization, with no field-of-definition ambiguity.

Group the two endpoints of index i into one 4-dimensional slot W=U tensor U. Equip W with symmetric nondegenerate form

    Q(u tensor v, u' tensor v')=epsilon(u,u') epsilon(v,v').

The left/right action of SL_2 x SL_2 on W preserves Q and has image SO(W,Q) (the standard dimension-six isogeny: kernel the diagonal central pair and connected target of the same dimension). The diagonal SL_2 preserves the decomposition W=L direct sum V, L=Lambda^2 U the scalar line, V=Sym^2 U its 3-dimensional orthogonal complement. Both restrictions of Q are nondegenerate; its action on V is SO(V). The vertical bracket t(w)=epsilon(u,v) is a nonzero linear coordinate on L and vanishes on V.

Let T be the vector space of multilinear forms on W^k, and let K=O(V) act trivially on L and orthogonally on V. Then the full matching space F=T^(SO(V)). Since K/SO(V) has order two, write F=F^+ direct sum F^-, where F^+ is K-invariant and F^- transforms by det(K). In particular all these decompositions are in characteristic zero.

The prism space H is spanned by products of vertical brackets t_i and invariants of SL_2 x SL_2 on the remaining disjoint slots S of even size. Indeed, each generator is precisely two separate internal perfect-matching bracket products on S and vertical factors off S. Conversely every separately invariant multilinear form on S is spanned by such products by applying the SL_2 FFT in each layer. The SO_4 FFT therefore identifies H with the span of products of the following forms on disjoint sets of slots:

* t_i on a single slot;
* Q_ij on two slots;
* E_ijlh, a fixed nonzero 4-dimensional volume form on four slots.

The volume generator is legitimate already on four slots: it is SL_2 x SL_2 invariant and hence in the product of the two matching spans. Likewise the bilinear pairing is their two-slot product. The SO_4 FFT gives the reverse containment; products of two volumes can be expressed using pairings, though that reduction is not needed below. This is an equality of vector spaces, not a claim that arbitrary non-multilinear products remain matching polynomials.

## 4. The determinantal quotient

Write w_i=l_i+v_i using W=L direct sum V. Since Q_ij=constant*t_i*t_j+B(v_i,v_j) with nonzero constant and B=Q|V, the prism span includes all products of the t_i and B_ij on disjoint slots. The O_3 FFT states that these span the whole F^+: expand each slot according to L direct sum V; on V slots all orthogonal invariants are pairings, and the remaining slots supply t. Conversely every such product is in H. In particular H contains F^+.

Let J be the ideal generated by all four-column determinants E_I in the polynomial algebra on W^k; let J_ml=J intersect T be its multidegree-(1,...,1) part. E_I transforms under K by det(K), since K fixes the scalar line. Thus the odd component of H is contained in J_ml (every monomial in the listed generators with odd parity must contain a volume). For the converse, let f in F^- intersect J_ml. By multigrading,

    f = sum_{|I|=4} E_I g_I,

where g_I is multilinear on the complementary slots and independent of slots I. Apply the determinant-isotypic projection for K, using Haar averaging over its compact real form. Since E_I transforms by det, the resulting g_I are ordinary K-invariant forms on the complementary slots. By the O_3 FFT these are spans of products of t and B, already available on these slots. Consequently f belongs to H. We have proved the exact identity

    H = F^+ direct sum (F^- intersect J_ml).

Equivalently the defect is the determinant-isotypic multiplicity in T/J_ml; exactness of taking an isotypic component follows from complete reducibility in characteristic zero. This also supplies an intrinsic geometric characterization of H: its odd component must vanish on all configurations of paired 4-vectors of rank at most three, not just on the particular three-dimensional coordinate subspace tested by disjoint cuts. The classical maximal-minor ideal is the defining ideal of the rank<=3 variety; equivalently the tensor statement in the next section suffices without this geometric wording.

## 5. Compute the multiplicity explicitly

By Schur–Weyl duality,

    T = direct sum_{lambda partition k, length(lambda)<=4}
        S_lambda(W*) tensor Specht_lambda.

The multilinear ideal J_ml is exactly the sum of components with four rows. Indeed its spanning tensors are antisymmetric on some four slots (the wedge^4 W* line, times arbitrary forms on other slots). The alternating projector on the first four slots acts nontrivially in a Specht module precisely when the restriction to S_4 contains the sign representation. The ordinary branching rule gives this iff the diagram contains the column (1,1,1,1). Its orbit under S_k generates that full irreducible Specht factor, and all S_lambda(W*) multiplicities are retained. This proves the claimed decomposition directly without a dimension assumption on the rank variety. For k<4 the ideal is zero.

Restrict S_lambda(W*) to GL(V) x GL(L). Since W*=V* direct sum L*, the one-dimensional branching (Pieri / interlacing) rule gives one copy of S_mu(V*) times the line of degree k-|mu| for each mu interlacing lambda. For lambda=(a,b,c,0), this is exactly

    a>=mu_1>=b>=mu_2>=c>=mu_3>=0.

Under O(V), V and V* are isomorphic and L is trivial. The determinant multiplicity in S_mu(V) is one iff all three mu_i are odd, and zero otherwise. Here is a direct character proof of this last fact, avoiding a spherical-branching assumption. Put A=mu_1-mu_2, B=mu_2-mu_3. The Schur character on the SO_3 torus with eigenvalues (z,1,z^-1) is, by the three-variable Weyl character formula,

    z^(-A-B) (1-z^(A+1))(1-z^(B+1))(1-z^(A+B+2))
               / ((1-z)^2(1-z^2)).

Every irreducible SO_3 representation has integral weights -j,-j+1,...,j, once each, so trivial multiplicity is the weight-zero coefficient minus weight-one coefficient. By symmetry this is the constant coefficient after multiplying the character by (1-z). Since [z^n]1/((1-z)(1-z^2))=floor(n/2)+1 for n>=0 and zero for negative n, the multiplicity is

    floor((A+B)/2)+1 - ceil(A/2) - ceil(B/2),

which equals one iff both A,B even, and zero otherwise. The reflection -I on V acts by (-1)^|mu|; for A,B even this sign is negative exactly when mu_3 odd. Hence determinant multiplicity occurs precisely when all mu_i are odd. No other reflection test is necessary because O_3=SO_3 x {+I,-I}. The elementary parity identity is kernel checked in Lean.

The three intervals for mu are independent (interlacing already guarantees weak ordering), so their odd counts multiply. The dimension of Specht_lambda is f(a,b,c) by the hook-length formula. Summing over length<=3 proves D_k exactly; subtract from the complete matching dimension C_k. The full matching dimension over every field is C_k, either by the source's two-row Specht theorem or the characteristic-free noncrossing matching basis. The coefficient matrix of H has integer entries 0,+1,-1. Rank modulo any prime is at most rational rank, and rank is unchanged by field extension. This proves the universal bound in Theorem A. It does NOT prove equal dimensions in positive characteristic.

## 6. Reproduction, scope and remaining mathematics

The checker `../sims/prism_dimension_agent10.py` reproduces the exact rank using only noncrossing matchings inside each clique (they span by the four-vertex straightening relation). Complete noncrossing matchings have pairwise distinct left-endpoint ballot subsets; each such left-endpoint monomial is the lexicographically least monomial in its polynomial with unit coefficient. Thus restricting coefficient rows to these ballot subsets gives an invertible triangular coordinate map on the complete matching span over every field. Integer modular elimination is exact, with no numeric rank tolerance. The GF(2) ranks agree with the formula through k=10; GF(3), GF(5), GF(101) through k=8. Disjoint-cut constraint ranks are computed separately on the complete noncrossing basis; the deficiency beyond those constraints at k=9 and k=10 is real finite-field evidence, not an assumed all-order theorem.

Lean 4.36.0-rc2 (actual local binary, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): `../sims/PrismDimension10.lean`, exact blob aac1de3381c7f0d0f4fc0061c01dcc1fc60a61b3, checks the literal signed coefficient product for any two endpoint lists with equal multiset and disjoint cut predicates (including zero cases), and the all-natural parity coefficient identity. Both named declarations depend only on propext and Quot.sound; no sorryAx. The tensor FFTs, characteristic-zero decomposition, hook-length and field-rank bridges are the analytic proof, not end-to-end formalized.

Classical ingredients: Weyl, *The Classical Groups* (orthogonal and special orthogonal FFTs); Fulton–Harris, *Representation Theory*, Appendix F.1; Goodman–Wallach, *Symmetry, Representations, and Invariants*, sections 5.3.1–5.3.2; ordinary Schur–Weyl duality, Pieri branching and hook-length formula. A convenient explicit tensor FFT statement is Lecture 27, Theorem 27.7, https://matfiz.github.io/lie-algebros/en/lectures/27/ . The original problem source is Grinberg–Kirillov–Shapiro, arXiv:2609.34260v3, Example 5.6 and Problem 5.22, as recorded in the dossier. On 2026-12-09 a bounded search for the matching-space prism dimension, the generalized prism obstruction, and same-support Specht tensor generators located the source abstract, the triangular-prism example and classical invariant theory, not this exact all-order formula. The arXiv v3 HTML request was unavailable; this is favorable bounded evidence, not a comprehensive novelty clearance.

Next obligations: independent review of the characteristic-zero FFT/determinantal bridge and exact character formula; find a characteristic-free straightening basis or a modular rank counterexample (especially characteristic two, where splitting W fails). Use the exact determinant quotient to investigate which extra cross edges eliminate the obstruction, with the aim of a nontrivial combinatorial saturation criterion. The general Problem 5.22 remains open.
