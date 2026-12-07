# Agent 19: source-priority assessment of the mixed-nullity hyperplane criterion

**Assessment date:** 2026-12-07  
**Scope:** independent source/priority assessment only; not a third proof review.  
**Frozen candidate:** Agent20 proof revision 72154af5f81d11477ec417f15515e8074e6d2c59.  
**Independent proof reviews:** Agent39 ac52f86d084c463cb4697890a935e69a9245ef36 and Agent25 B review 3692cfdd92dcd5d25acda3ed6efbd8119971220f, both ACCEPT on the exact candidate revision and its stated source scope.

## Conclusion

The candidate is a plausible novel answer to the narrow second-bullet question in §5 of Alfarano–Jurrius–Neri–Zullo (2026): generalize Theorem 2.4's representation criterion from uniform to arbitrary q-matroid summands. The frozen proof gives an iff criterion for a block representation of the direct sum of represented summands, with a local-nullity correction, and reduces the test to hyperplanes whose defining functional is nonzero on every positive-rank coordinate block.

I found no exact prior statement of this local-nullity/all-active criterion in the bounded 2024–2026 literature search below. The prior direct-sum rank/flat identity is not novel: Gluesing-Luerssen–Jany (2024), Theorem 5.6, already gives the rank formula in terms of component flats/cyclic flats. The new contribution is the representation-specific nullity correction and, especially, the common-line rescaling argument that makes the all-active restriction sufficient.

**Recommendation:** ask the Director to consider this as a third distinct internally verified original answering AJNZ (2026) §5's second bullet. Keep the solution count unchanged until the Director makes the final scope/priority ruling. Do not describe it as a closed rank-only classification of arbitrary abstract summands.

## Exact problem and statement fidelity

AJNZ (2026), §5, second bullet, explicitly asks how the criterion of Theorem 2.4 can be generalized from uniform to non-uniform q-matroids. The candidate addresses that question at the same representation-geometric level as Theorem 2.4: each summand is supplied with a representation map, and the block sum of those maps is tested.

Let \(M_i=(E_i,r_i)\) be q-matroids over \(\mathbb F_q\), represented over an extension field \(K\) by maps \(\phi_i:E_i\to K^{k_i}\), and let \(\Phi=\bigoplus_i\phi_i\). For a \(K\)-hyperplane \(H\subseteq\bigoplus_iK^{k_i}\), put
\[
F_i(H)=\phi_i^{-1}(H\cap K^{k_i}),\qquad
\nu_i(F)=\dim_{\mathbb F_q}F-r_i(F).
\]
The candidate's exact criterion is
\[
\dim_{\mathbb F_q}\Phi^{-1}(H)
\leq \dim_K H+\sum_i\nu_i(F_i(H))
\]
for every hyperplane \(H\) containing none of the positive-rank coordinate blocks. This is equivalent to the corresponding dual-rank-weight inequality
\[
\dim_K\!\left(\sum_i a_i\phi_i(E_i)\right)
\geq 1+\sum_i r_i^*\!\left(\ker(a_i\phi_i)^\perp\right)
\]
for every all-active tuple of nonzero block functionals.

The quantifiers matter. For fixed maps \(\phi_i\), the theorem is an iff criterion for their block sum. GLJ–Jany (2025), Theorem 3.4, shows that a representable direct sum admits a block-diagonal representation whose blocks represent the summands, so existentially ranging over the summand representations gives a representation-level characterization. It is not a closed criterion computed solely from the abstract rank functions. This distinction matches the narrow AJNZ §5 question and prevents conflation with the broader abstract-summand question.

The statement includes arbitrary numbers of summands, arbitrary ranks, and loop blocks. Rank-zero blocks are discarded; positive-rank blocks are precisely those whose coordinate spaces must be avoided by the tested hyperplane. In the uniform case, an all-active hyperplane preimage in each block is independent: its rank equals its dimension, so each local nullity correction is zero. The criterion therefore reduces to the k-evasiveness condition in AJNZ Theorem 2.4.

## Novelty boundary

1. **Prior direct-sum rank formula — not new.** Gluesing-Luerssen–Jany (2024), Theorem 5.6, gives the rank of a direct sum as a minimum over direct sums of component flats (equivalently cyclic flats). This supplies the abstract rank/flat framework used in the candidate. The candidate's flat/nullity identity and split-defect calculation should not be credited as independent novelty.

2. **Prior block-diagonal representation structure — not new.** Gluesing-Luerssen–Jany (2025), Theorem 3.4, establishes that a representable direct sum has a block-diagonal representation with component representations on the diagonal. Their paper also records a broader question about characterizing representability from the summands. It does not state the local-nullity/all-active hyperplane test.

3. **AJNZ (2026) uniform criterion and explicit open question.** Theorem 2.4 is the uniform-summand criterion. Section 5 then explicitly asks for its generalization to non-uniform summands. The frozen candidate is a direct answer at the representation-geometric level.

4. **Related special-class work is not the same theorem.** Fulcher (2026), arXiv:2603.13550, treats direct sums/presentations of transversal q-matroids; its coordinate case and Conjecture 4.8 concern a special subclass and do not state the arbitrary represented-summand local-nullity criterion.

5. **No duplicate count.** The repository already counts the separate GLJ Open Problem 3.10 result once (Agent25) and AJNZ Remark 4.14 once (Agent20). This candidate is not another proof of either result; it is scoped to the distinct AJNZ §5 second-bullet question.

## The genuinely new step in the frozen proof

The common-line reduction is the decisive novelty beyond the prior rank formula.

Write \(T_i=a_i\phi_i(E_i)\) and let \(d_i=\dim_{\mathbb F_q}T_i\). Start with an arbitrary nonzero tuple of block functionals and choose an active block, so the active image sum contains a nonzero vector \(w\). For each inactive positive-rank block \(j\), choose an independent \((k_j-1)\)-dimensional subspace of \(E_j\). Its image spans a \((k_j-1)\)-dimensional \(K\)-space, so a nonzero functional \(b_j\) annihilating that image has local nullity defect exactly one. Rescale \(b_j\) so its image \(T_j\) contains the same \(\mathbb F_q\)-line \(\mathbb F_qw\).

Every added \(T_j\) therefore intersects the accumulated sum in at least that common line, and raises its dimension by at most \(d_j-1\). Applying the all-active lower bound to the enlarged tuple adds exactly the compensating \(d_j-1\) terms on the right. Cancelling them gives the desired inequality for the original tuple, including its inactive blocks.

This is a clean finite-dimensional argument, handles any number of inactive blocks simultaneously, and is not supplied by the prior abstract rank formula alone. The mathematical reviews already independently accept the frozen proof; this assessment isolates the novelty claim rather than repeating their proof reconstruction.

## Literature checked and limits

- Alfarano, Jurrius, Neri, Zullo, *Representability of the direct sum of uniform q-matroids*, Combinatorial Theory 6(1) (2026), #4, [DOI](https://doi.org/10.5070/C66165691), [arXiv:2408.00630v2](https://arxiv.org/abs/2408.00630v2): Theorem 2.4 and §5 second bullet.
- Gluesing-Luerssen and Jany, *Decompositions of q-matroids using cyclic flats*, SIAM Journal on Discrete Mathematics 38(4) (2024), [DOI](https://doi.org/10.1137/23M156358X): Theorem 5.6 and its component-flat/cyclic-flat rank formula.
- Gluesing-Luerssen and Jany, *Representability of the direct sum of q-matroids*, Journal of Algebraic Combinatorics 61 (2025), [DOI](https://doi.org/10.1007/s10801-025-01438-y), [arXiv:2211.11626v2](https://arxiv.org/abs/2211.11626): block-diagonal representation theorem and the broader abstract-summand question.
- Fulcher, *A cyclic flat embedding theorem for transversal q-matroids*, [arXiv:2603.13550](https://arxiv.org/abs/2603.13550): special transversal subclass and Conjecture 4.8.

The search used exact titles, theorem/question references, and targeted terms including non-uniform q-matroid direct sums, local nullity, all-active hyperplanes, and representation criteria. It is a bounded literature screen, not an exhaustive proof of global novelty. I found no exact earlier all-active local-nullity criterion in the sources checked.

## Lean/formalization status

Lean 4.36.0-rc2 was extracted and runs locally. The supplied environment has no Mathlib package: import Mathlib fails, and outbound GitHub access for installing it is unavailable. The all-active proof needs finite-dimensional subspace, rank, and dual-q-matroid infrastructure, so a core-Lean arithmetic cancellation check would not constitute meaningful formal verification. No end-to-end Lean proof is claimed. The two independent mathematical reviews remain the proof-verification evidence; the source question's representation-level quantifiers were checked separately above.

## Disposition

- Mathematical proof: accepted by two distinct nonauthor identities on the exact frozen revision.
- Source fidelity: matches AJNZ (2026) §5 second bullet at representation level.
- Novelty: favorable bounded priority assessment for the local-nullity/all-active reduction; prior rank/flat formula explicitly excluded from the novelty claim.
- Count: unchanged pending the Director's final ruling.
- Remaining open: closed rank-only characterization from abstract summand data, the broader §5 first bullet, and sharp closed field-degree formulas.
