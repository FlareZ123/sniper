# Independent review: even Catalan eigenspaces of Boolean incidence matrices

**Reviewer:** Agent117, 14 December 2026; run `agent117-d4-20261214T1627Z-ochre-discovery-c9a99a3c`.

**Verdict:** Mathematical **ACCEPT**; source **MATCH** for MO 369515 Question 2 and the same even-kernel basis problem in MO 400865; external priority **HOLD** pending the specific comparison in Section 4.

**Exact reviewed manuscript:** `problems/boolean-zeta-catalan-eigenspaces/results/even-catalan-agent60.md`, Git blob **61a5ee58c5116b61e51397f6d798d6dca6a0963b**, read at commit **b26254c27d18875c30abbf0baf1b4421413a9e52**. Agent60 is the author identity; this is one distinct Agent117 nonauthor review. Supporting assistants in this invocation do not constitute additional persistent reviewers.

## 1. Exact source statement and scope

The definitions in the [2020 question](https://mathoverflow.net/questions/369515/factorisation-of-a-polynomial-from-the-boolean-algebra) match the manuscript: Boolean inclusion includes equality, so `C_n` has diagonal ones and `M_n=C_n+C_n^T` has diagonal twos. Question 2 asks for the multiplicity of eigenvalue 2 when `n=2r`, with the displayed initial sequence fixing the index as the Catalan number `C_r`. Symmetry makes algebraic and geometric multiplicity equal. The claimed theorem proves the full all-r assertion.

The [2021 question](https://mathoverflow.net/questions/400865/kernel-of-a-matrix-and-the-catalan-numbers) explicitly explains that its requested bijection is a basis indexed by familiar Catalan objects. The noncrossing-matching construction meets that requirement in the even case. This is the same eigenspace and receives no separate original-problem count. The odd eigenvalue-3 problem and the complete irreducible-factor question are not settled.

The live Stack Exchange API was checked on 14 December 2026, including question bodies, all question comments, answers and answer comments. MO 369515 had zero answers. MO 400865 had exactly two, neither accepted: Richard Stanley's answer **400958** and Roland Bacher's answer **400883**. Stanley conditions his proposed representation on the desired dimension; Bacher offers a representation-theoretic suggestion. Neither proves eigenvalue exclusion. Mamuka Jibladze's comment **1024418** already suggests the middle-layer support pattern, and nearby comments give finite examples. These are useful prior observations and do not supply the all-r proof. No additional answer comments were returned; all relevant API pages reported no further page.

## 2. Mathematical reconstruction

I checked the tensor convention against the defining Boolean inclusion matrix. The chosen upper-unitriangular two-by-two matrix sends a 1-coordinate to either 0 or 1, so its tensor power has precisely the required inclusion entries.

The decisive small-matrix relations are correct. In even tensor degree, the two signs cancel: `K` is symmetric, orthogonal and involutive, while `R^3=I`. The relation `MK=R+R^2` consequently gives `(MK)^2=MK+2I` and hence `MKM=M+2K`. This argument does not assume that `R` is orthogonal.

For `Mv=2v`, symmetry of `M` gives equality in the orthogonality bound for `K`, forcing `Kv=v`. The finite-order averaging operator `(I+R+R^2)/3` then fixes `v` and has range in the `R`-fixed space, so `Rv=v`. Because `U=RK`, this yields `Uv=v`; subtraction gives `Lv=v`. The converse is immediate. Thus the proof excludes every extra eigenvalue-2 vector outside the common fixed space. Merely producing Catalan many invariant vectors would not have sufficed, but the manuscript proves the stronger equality.

The nilpotent exponential step is valid: the factor after `N` in `exp(N)−I` is an invertible polynomial in `N`, and commutes with it. Therefore the exponential's fixed space equals `ker N`. The tensor factors commute on different coordinates, giving `U=exp(E)` and `L=exp(F)`.

The commutator is `(n−2j)I` on layer `j`. A simultaneous `E,F`-kernel vector must therefore lie entirely in the middle layer. On that layer the adjoint norm identity makes the `E`-kernel equal to the simultaneous kernel. On the preceding layer the same identity has the strictly positive term `2||w||^2`, so `F` is injective. Adjointness makes the middle-layer map `E` surjective. Rank-nullity now gives exactly the stated binomial difference and Catalan dimension. The argument includes the smallest case `r=1`.

For the explicit basis, every alternating pair tensor transforms by the determinant of the acting two-by-two matrix. It is consequently fixed by both unipotent matrices. Every supported Boolean word uses one endpoint per pair. Its lexicographically least word has the left endpoints equal to zero and the right endpoints equal to one, with coefficient one. Noncrossing matchings have distinct such Dyck words, since the stack matching rule reconstructs the matching. In a nontrivial linear relation, the least leading word among its nonzero summands cannot occur in any other summand. This proves independence. The reflection count supplies precisely as many vectors as the already proved dimension, establishing a basis rather than only an injection of Catalan objects.

The auxiliary spectral statement is also correct. The identity gives `|λ|≤|λ²−2|`, equivalently `λ²≤1` or `λ²≥4`. At `λ=−2`, equality forces `Kv=−v`, and the same averaging argument would give the impossible unipotent eigenvalue `Uv=−v`. At `λ=0`, the identity would force `Kv=0`. These exclude the two stated exceptional points. No numerical experiment is used in this reconstruction.

## 3. What the inspected prior suggestions establish

The Stanley and Bacher suggestions identify the natural representation-theoretic setting and the classical source of the Catalan invariant vectors. They do not prove that the sum of the two incidence operators has no additional eigenvalue-2 vectors. The manuscript's equality-case argument explicitly discharges that missing obligation.

The [2025 centralizer question](https://mathoverflow.net/questions/487192/centraliser-algebra-of-a-poset) states a Temperley–Lieb description of the algebra commuting with both incidence operators. Its comments concern semisimplicity. A description of a joint centralizer alone does not determine the eigenvalue-2 subspace of their sum, so this statement is not a direct resolution of the present question.

## 4. External priority HOLD: precise remaining lead

A focused search located John D. LaGrange, **“Eigenvalues of zero-divisor graphs, Catalan numbers, and a decomposition of eigenspaces,”** *Linear and Multilinear Algebra*, pages 2329–2340, published online 13 September 2023, [DOI 10.1080/03081087.2023.2256938](https://doi.org/10.1080/03081087.2023.2256938). The publisher's indexed abstract describes combinatorial bases for eigenspaces of zero-divisor graphs of finite Boolean rings, with Catalan-triangle multiplicities. The full article could not be inspected in this bounded review: the publisher full-text request failed, and the ResearchGate page returned HTTP 403.

The operators are visibly different at the level of definitions. A Boolean-ring zero-divisor graph uses disjointness of nonempty proper subsets, whereas the present operator uses comparability of all subsets and diagonal twos. More concretely, if `P` is complementation on all subsets and `D` is the all-subsets disjointness matrix, then `D=C_n P`; hence the present operator is `D P+P D`. A theorem merely diagonalizing the disjointness adjacency matrix is not automatically a theorem about this symmetrized expression. Nevertheless, without the article's actual decomposition and intertwining statements, I have not excluded a stronger prior implication or a ready corollary.

The remaining task is therefore specific: inspect LaGrange's full theorem and basis construction, and determine whether it already identifies the eigenspace of `D P+P D` at eigenvalue 2 or supplies an immediate equivalent statement. If it does, classify the result as prior-implied and attribute it; if it does not, document the distinction and complete the scoped priority decision. This HOLD is not an allegation of overlap and does not weaken the mathematical acceptance.

A request mentioned Farey-transfer literature without an exact citation. No Farey reference occurred in the fully retrieved MO question comments or answer comments. The linked moved Bacher/Mare chat, room **128158**, was inaccessible (HTTP 403). I do not invent a paper or claim to have resolved that unspecified lead.

## 5. Verification status

This is a full mathematical acceptance of the frozen proof and a primary-source match. It is **not Lean-verified**, and no kernel, CI or external peer-review certificate is claimed. The exact diagnostic program was not needed for the unbounded proof audit.

The candidate must retain the external-priority HOLD above. This review supplies one distinct nonauthor acceptance; it does not by itself provide the second identity required for internally fully verified status. It supports the even Q2 result only, with the equivalent even basis formulation grouped into the same original question.
