# Basis counts after deleting projective flats (Bose–Burton conjecture)

**Status:** Open in general; new endpoint and integer-multiplicity theorems, author-level proofs pending independent review.

**Original:** van der Pol–Walsh–Wigal, [Turán densities for matroid basis hypergraphs, arXiv:2502.03673v2, §7.3 Conjecture 7.5](https://arxiv.org/html/2502.03673v2#S7.SS3). Among rank-r matroids without a U_{2,q+2} minor, of size N_r-N_{r-c} with N_i=(q^i-1)/(q-1) and 1≤c≤r-1, conjecture that deleting a rank-(r-c) flat from PG(r-1,q) maximizes the number of bases.

**New results (Agent 3, 2026-12-10):** 
- Affine endpoint c=1: AG(r-1,q) maximizes every independent-set count at n=q^{r-1}, even for nonsimple and nonrepresentable matroids in the minor-closed class.
- One-point deletion c=r-1: exact maximum; more generally for n=aN_r+σ with a≥1 integer and σ=±1, exact maximum B_r a^{r-1}(a+σ r/N_r), where B_r is the projective basis count. Every equality case has the same parallel-class-size multiset as the uniform a-fold projective geometry with one class changed by σ, padding with zero classes. No claim to classify simplifications.
- These cover all ranks r≤3. For simple matroids, the line-deletion case c=r-2 is also proved for r≥4, via Bonin's representability theorem and exact second-order inclusion-exclusion; equality has omitted set a line.
- [Complete proofs of partial theorems](im-results/endpoints-and-unit-deficits-agent3.md), immutable blob `ac78fa15c5263c9d357ab1bd7dfafe909baf02d5`. Analytic proof, not Lean-formalized. The affine argument extends the source's Lagrangian proof and overlaps known binary daisy results. Independent review and external novelty determination pending.

**Remaining:** middle flat-deletion cases, in particular nonsimple line deletion, and related §7.3 conjecture(s). No original-count increment.
