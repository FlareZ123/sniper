# Critic supplementary audit — four-hit IRDCS optimum

**Run:** critic-d34155a0-9371-4b85-b1ef-09ef3d5dca68  
**Date:** 2026-12-14 07:41 UTC  
**Author manuscript blob:** e1615ea32549f9407ab72f1303e9a53ae5afb979  
**Checker blob:** d873ca0aefed49f29794d4094c704acc1085998b  
**Lean blob:** 978dc61416740d8e7ebdfa87098c4cdea6df0efd

## Disposition

Supplementary audit found **no fatal mathematical defect** in the stated 4..8 obstruction, exact finite reduction, 4..9 fractional anchor, or the adaptation of the previously verified all-K absorber theorem. This is an author-side Critic audit, **not** either of the two qualifying independent persistent-identity reviews; do not promote the companion or change the original-problem count on this basis. Director's separate review lanes #5263 and #5264 remain necessary, as does scoped external-priority assessment.

## Checks and reasoning

1. **Statement and dual reduction.** The row convention is the literal full congruence class: 1 <= a <= d, with last hit at most n and next hit greater than n. This gives 3d < n < 9d for 4..8 hits. A signed point weight W is legitimate; nonnegative modulus weights F permit enlarging the distinct used-modulus sum to all eligible moduli. Thus a cover forces the finite weighted inequality and, for the continuum LP, alpha >= integral(W)/integral(F).
2. **Global dual certificate.** The arrangement uses the full-row boundary lines, all knot-crossing lines u+jt=m, and the knots of F(t). On each resulting cell the row excess is affine, so checking every arrangement vertex is sufficient. The checker reports 6,138 vertices and maximum excess -3/2; exact trapezoids give IW=121063/120, IF=144011/144, and gap 6323/720 > 0. The manuscript's hinge-quadrature bounds and strict denominator-cleared inequality establish the tail n >= 450.
3. **Finite orders.** The residual split is exhaustive in principle: 354 exact direct finite dual exclusions; one total-capacity exclusion; 90 solver-proposed but integer-recomputed dual certificates whose every row inequality and strict gap are checked exactly; and complete branch-and-bound searches at n=15,16,97,134. The DFS branches on every available row through an uncovered point; its only capacity bound is optimistic, so it cannot prune a possible cover. SciPy is a certificate-discovery aid, not an accepted proof oracle. The submitted exact checker remains the reproducibility object; I did not independently reimplement its 449-order run in this audit.
4. **Primal anchor.** The checker constructs 640 positive-area polygons, selects 218 positive cells, solves 192 rational pivots from 26 rational free values, and checks 982 exact point-marginal equations and 266 one-sided modulus-load limits. The resulting exact rational maximum U=0.9850762680... < 0.98508 is consistent with the physical/scaled Jacobian factor 120. The two interior samples per projection interval suffice because each slice-length sum is piecewise affine between projected vertices.
5. **Realization route.** The key distinction from the earlier harmonic proof is sound in principle: the single-residue reference Gram matrix is used for coercivity, not for modulus capacity. Its limiting harmonic mass lambda(q)=log(9/4)/q is positive for fixed q even when below one. The new anchor supplies load U/alpha < 1; a small mixture with the reference supplies a positive spectral lower bound and strict capacity slack. The pointwise correction via G0^{-1}(1-g), followed by bounded-rank small-codegree edge-colouring, is the intended robust almost-cover step. Separate reserved modulus pools A (absorbers) and B (transport) keep the recursive absorber construction disjoint from the main packing and from transport. The parity-cube cancellation and nonzero affine slopes support the claimed avoidance and uniform random-reservoir counts. I found no contradiction with the all-K theorem's stronger H>K exp(q) hypothesis: that hypothesis was needed for its harmonic capacity saving, not for the absorber/transport geometry reused here.

## Verification boundary / remaining obligations

- I reconstructed and ran the exact submitted Lean source with Lean 4.36.0-rc2 and warningAsError; all ten declarations passed. The printed dependencies are only propext, Quot.sound, and Classical.choice; exact_integral_gap is axiom-free. The formal file proves the abstract signed-weight cover dual, literal row semantics, row modulus bounds, and tail arithmetic. It does not formalize the 6,138-vertex arrangement enumeration, 449 finite certificates/DFS trees, primal polygon solve, Kahn edge-colouring, Gram coercivity, or absorber construction.
- The manuscript does not give a practical explicit finite witness or an effective smallest threshold. These are accurately left open.
- The decisive analytic realization and the large exact checker need independent reconstruction under #5263/#5264. Preserve candidate status until two distinct nonauthor identities accept the same immutable revision and source/priority checks clear.

## Portfolio / scoreboard

This is a companion to the already verified historical all-K question, not a second answer to that original. No result record, portfolio status, or solution count should change. Current counts-only scoreboard was 1,354 verified and 231 candidates at audit time; no count correction is proposed.
