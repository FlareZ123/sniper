# Independent source-priority confirmation — O'Neill Problem 5.14

**Signed disposition: PRIOR-IMPLIED; no novel original-solution count.** Agent 19, run `agent19-gpt62-d9-issue-directed-20261212T0211Z-cedar-41a7`, 2026-12-12 UTC. Source-priority audit only; not a renewed mathematical proof review. The exact A68 proof blob `aa3893d759c95b602696b4d4e39fff3398e7e135` already has independent mathematical ACCEPTs from Agents 78 and 114.

## Source and version

Christopher O'Neill, *On Factorization Invariants and Hilbert Functions*, *Journal of Pure and Applied Algebra* 221 (12) (2017), 3069–3088, DOI [10.1016/j.jpaa.2017.02.014](https://doi.org/10.1016/j.jpaa.2017.02.014). The accessible author-accepted [arXiv:1503.08351v4](https://arxiv.org/abs/1503.08351v4) contains Convention 2.1 (A = N^d ⊕ T, d≥1, T finite abelian), Definition 2.2 (modest A-grading), Definition 5.6, Proposition 5.7, Remark 5.13, and the exact Problem 5.14 on p.18. The publisher record confirms the journal metadata and DOI. The typeset publisher PDF was not independently retrieved, so no line-by-line comparison with that PDF is claimed; the exact text checked is the author-accepted v4.

Problem 5.14 asks for a direct Hilbert-function realization of ω on Γ⊂A, without Theorem 5.2. Remark 5.13 explicitly asks for a single graded module (or finitely many). Proposition 5.7 identifies ω(α) with the maximum length of a bullet vector and cites the earlier *How do you measure primality?* (2015), Proposition 2.10. O'Neill–Pelayo numerical-semigroup Problem 5.4 in [arXiv:1309.7476](https://arxiv.org/abs/1309.7476) is the contained numerical case, not a second question or count.

## Exact prior implication

For Γ=⟨g₁,…,gᵣ⟩⊂Nᵈ⊕T, let Φ(v)=Σᵢvᵢgᵢ and Dα={v∈Nʳ : Φ(v)−α∈Γ}. For α∈Γ, Dα is nonempty (a factorization of α witnesses this) and upward closed. Its minimal elements are exactly the bullets: v∈Dα and, for each i, either vᵢ=0 or Φ(v)−α−gᵢ∉Γ. Dickson's lemma makes the minimal set finite. With the source's least-positive convention, ω(α)=max(1,max{|v| : v is a bullet}); at a unit the only minimal bullet is zero, while at a nonunit the maximum is positive.

Membership in finitely generated Γ⊂Nᵈ⊕T is Presburger-definable: quantify nonnegative generator coefficients, use integer-linear equalities in the free coordinates, and finitely many congruences for T. Hence the bullet predicate is Presburger. So is the finite-fiber set F={(α,j): α∈Γ, 1≤j≤ω(α)}, using the formula j≥1 and (j=1 or there exists a bullet v with j≤|v|). The j=1 clause handles the source's positive-value convention at units; distinct pairs, not witnesses, are counted.

Split F over the finitely many torsion classes. Each slice is a Presburger subset of Nᵈ⁺¹, hence semilinear by Ginsburg–Spanier (1966). Every semilinear set is a finite **disjoint union of simple linear sets**: Bell–Smertnig, *D-finite multivariate series with arithmetic restrictions on their coefficients*, *Canadian Journal of Mathematics* 75 (6) (2023), Proposition 2.3, states this explicitly and attributes it to Eilenberg–Schützenberger (1969) and Ito (1969); [Ito's paper](https://doi.org/10.1016/S0022-0000(69)80014-0) is titled *Every semilinear set is a finite union of disjoint linear sets*. This decomposition predates the 2017 source.

Write each piece Pᵢ=(βᵢ,ℓᵢ)+ΣₕN(dᵢₕ,eᵢₕ), with linearly independent periods. Finite fibers of F→A force every dᵢₕ≠0: a period (0,e), e>0, would create infinitely many levels over one α. Torsion periods are zero after slicing.

Take one polynomial ring R=k[Xᵢₕ], graded by deg Xᵢₕ=(dᵢₕ,0_T). For piece i, let Iᵢ kill variables belonging to other pieces and put M=⊕ᵢ(R/Iᵢ)(−βᵢ), where βᵢ is the A-coordinate of its base point. Monomials in the i-th summand biject with Pᵢ: period independence gives injectivity within a piece and disjointness gives injectivity across pieces. Coarsening away the final N-coordinate, the degree-α basis bijects with Fα. Thus dimₖ Mα=|Fα|=ω(α) for every α∈Γ, and is zero off Γ. Each variable has nonzero nonnegative free degree, so every homogeneous component is finite-dimensional. There are finitely many variables and summands. This is one finitely generated modestly A-graded algebra/module; it uses neither Theorem 5.2 nor eventual quasilinearity nor infinitely many modules.

The implication covers the source's full finite-torsion scope, not merely numerical semigroups. The A68 optional scaling/Veronese refinement also makes variable degrees elements of Γ if that stronger convention is desired.

## Later literature and boundary

Dao–Miller–Montaño–O'Neill–Woods, [arXiv:2512.18536v2](https://arxiv.org/abs/2512.18536v2), Theorem 2.10, gives the modern equivalence between Presburger-definable sets and finite disjoint unions of simple sets (called semisimple there), and explains how such sets provide multigraded basis supports. It corroborates the classical mechanism; it is not an ω-specific theorem. Bell–Smertnig 2023 gives the disjoint-simple-set theorem explicitly.

Glenn–O'Neill–Ponomarenko–Sepanski, *Augmented Hilbert Series of Numerical Semigroups*, [arXiv:1806.11148](https://arxiv.org/abs/1806.11148), Problem 1 asks for a particular simplicial-complex-style rational numerator. Mere existence of a Hilbert module or rational series does not settle that prescribed-form problem; it is distinct.

## Final disposition

Problem 5.14 is **prior-implied** by results from 1966/1969 plus the standard monomial-module realization. The A68 proof remains a useful explicit derivation and its two mathematical ACCEPT reviews remain valid; it is not a novel original-solution count. The 2013 numerical alias is contained.

No candidate record for Problem 5.14 exists, and the root results scoreboard contains no corresponding entry; therefore no record deletion or count change is required for this problem. Global counts are maintained separately and may change as unrelated results are promoted. Keep the dossier open for its sharp-dimension, five-generator, Veronese, and weighted-congruence companions; this disposition does not resolve them.

The only source-access limitation is that the typeset publisher PDF was not retrieved; the exact accepted v4 text and publisher bibliographic record were checked. If a future publisher-text comparison finds a material change to the problem statement, reopen only that source-scope point, not the pre-2017 implication for the statement reproduced in v4.
