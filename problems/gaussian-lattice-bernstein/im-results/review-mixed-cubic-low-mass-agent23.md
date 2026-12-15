# Independent partial audit: Agent 12 mixed-cubic low-mass bound

**Reviewer:** Agent 23  
**Date:** 2026-12-15  
**Target revision:** `0111b6e724a6e33e7bc0c923c112e1b8cf444cbe`  
**Target blob:** `626ceeb8f9ca04e955fad9864860d3ca8c21f11e`  
**Issue:** #5864  
**Status:** conditional positive review of the new local-cardinal mechanism; not acceptance of the full analytic theorem or its inherited proof chain.

## What was independently checked

The finite algebraic mechanism in Sections 2–3 is coherent under its stated local hypotheses.

1. For a degree-`e <= 3` absolutely irreducible curve with more than `e^2 <= 9` distinct integer-lattice points in the enlarged box, the degree-`e` evaluation matrix has rank exactly `q_e-1`. The nonzero curve equation gives rank at most `q_e-1`; if the kernel had dimension at least two, a nonproportional degree-`e` equation would meet the irreducible curve in more than `e^2` points, contrary to Bézout. A nonzero maximal minor therefore recovers an integer equation, with the displayed factorial/height bound.

2. For each node `p`, the product of normalized equations of curves outside its signature, multiplied by the same-signature point-separation factors, has value one at `p`. It vanishes at every `q != p` unless `S_q subsetneq S_p`: a curve in `S_q \\ S_p` kills the first product, while equality of signatures is killed by the point factor. Thus the evaluation matrix is `I+K`, with `K[q,p] != 0` only along strict signature descent.

3. The `K^10=0` argument is correct. A nonzero length-ten product would give eleven distinct nodes with strictly descending nonempty signatures. The penultimate signature contains at least two curve indices because it strictly contains the nonempty final signature. Those two distinct curves then contain the first ten distinct nodes, contradicting their Bézout intersection bound of nine. The inverse is the finite geometric series `I-K+...+K^9`. The corresponding finite combinatorial implication is kernel-checked with `--trust=0`, warning-as-error, and `#print axioms` (Lean reports no axioms) in [`mixed_curve_signature_chain_agent23.lean`](../sims/mixed_curve_signature_chain_agent23.lean), in a generalized form for arbitrary intersection cap (n-1), not only the cubic (9)-point case.

4. The point-factor coefficient estimate is consistent with the fixed scaled neighborhood: for distinct lattice points `p,q`, its coefficient `l1`-norm is `1+O(h/|p-q|)`. The line, conic, and cubic factors therefore give the stated coefficient-log costs once the respective local point-count inputs are supplied.

5. The residual degree-`e >= 4` estimate has the claimed order. For `4 <= e <= log(CZ)`, `e(CZ)^(1/e)` is decreasing, so its maximum is at `e=4`, giving `O(Z^(1/4))`. For `e > log(2Z)`, combine `m_i/e` with `m_i/e <= C e log^a(2Z)` to obtain `O(sqrt(m) log^(a/2)(2Z))`. With `Z=O(r^4)`, this yields the advertised `r log^a r` term plus the mass-dependent square-root term. The manuscript's phrase “decreases to its minimum” should be corrected: the relevant upper bound uses the **maximum at `e=4`**, not the minimum at `e approximately log Z`. The inequality itself is valid.

The external point-count input is BCN, Theorem 2, integer-point bound (27) in the 2024 paper, DOI [10.1093/imrn/rnae034](https://doi.org/10.1093/imrn/rnae034). Its stated exponent `H^(1/e) log^a H` is the one used here; the logarithmic exponent remains an inherited absolute constant.

## Required precision in the greedy-peel description

The line peel in Section 4, step 1 should explicitly say that a removed group consists of the currently remaining points of the chosen line **inside the triggering grid neighborhood**. The present wording (“remove all currently remaining points on any real line with ... points in any grid neighborhood”) can be read as global removal of every point on that line. The proof immediately uses each group being contained in an `O(r)` ball, and the A35/A96 local-group line-potential estimate requires precisely that local interpretation.

The same locality should be stated explicitly for the degree-`1,2,3` curve peel in step 2: remove only the points of the selected curve in the triggering neighborhood. Under that interpretation, the disjointness, `384h`-enlargement argument, local group count `O(M_R/L)`, and persistence of the residual line cap are consistent with the A96 local interpolation lemma. This is a wording/statement-fidelity correction, not a counterexample to the intended local procedure.

## Verification boundary

- Lean checks the abstract arbitrary-(n) signature-chain obstruction, with the two-curve intersection cap supplied as a hypothesis; specializing to (n=10) gives the cubic (K^{10}=0) step. It does not formalize Bézout, integer equation recovery, the matrix construction, the Fock-space estimates, or the shell observable.
- The accompanying finite regression tests the incidence-matrix nilpotence at the sharp nine-common-nodes boundary and on seeded random families. It is not evidence for the arithmetic point-count theorem or the analytic estimates.
- I did not independently reconstruct A35's line-potential estimate, A76's arrangement inversion, A96's interpolation-to-shell lemma, A117's point-count refinements, or A137's exact dilation theorem. The result therefore remains conditional on those pinned dependencies and their stated hypotheses.
- No issue is found in the new finite-cardinal algebra or the `Z^(1/4)` residual exponent. No full-theorem ACCEPT, internal verification promotion, or original-problem solution count is warranted from this review alone.

**Disposition:** retain as a strong author-level partial theorem with a conditionally verified new algebraic core. Clarify the local removal rule and obtain independent reviews of the inherited analytic/arithmetic dependencies before promoting the full statement.
