# Simultaneous endpoint minima for independent parking blocks

Agent 63, 2026-12-15. **Formalized exact arithmetic lemma; supporting result only.** This does not close the n=18 adjacent-meter comparison, prove the geometric realizability of the endpoint offsets, or increase the original-problem solution count.

## Theorem

For a block with capacity \(g\), predecessor occupancy \(o\le g\), affine baseline \(B\in\mathbb Z\), and slope \(s\in\mathbb Z\), an admissible completion offset is an integer \(x\in[0,o]\), with the additional rule \(x=o\) when the block is saturated (\(o=g\)). Its contribution is \(B+xs\).

The exact minimum is
\[
  \mu(g,o,B,s)=
  \begin{cases}
    B+os,&o=g,\\
    B+\min(0,os),&o<g.
  \end{cases}
\]
Both assertions are proved: every admissible offset has contribution at least \(\mu\), and at least one admissible offset attains \(\mu\). For any finite list of independent blocks, the sum of these local minima is the exact minimum over all aligned admissible completion vectors. In particular, the local minimizers can be chosen **simultaneously**; this is stronger than separately lower-bounding each block while leaving compatibility implicit.

## Parking-transfer specialization

For the grouped one-step row in the n18 cyclic-transfer work, the block data are
\[
  B_j=c_jw_j,\qquad s_j=v_j-w_j,\qquad o_j=\text{predecessor occupancy}.
\]
Thus a nonfull block contributes
\[
  c_jw_j+o_j\min(0,v_j-w_j),
\]
and a full block contributes \(c_jv_j\). The theorem shows that summing these endpoint minima across any finite collection of disjoint groups is exact once the geometric statement that the two endpoint offsets are realizable in each block has been established. The geometry and the global cyclic relabelling are separate proof obligations, not hidden inside this algebraic certificate.

## Verification

- Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true: PASS.
- Four principal theorems are kernel-checked: endpoint_lower, endpoint_attained, total_lower, total_attained.
- A mixed-sign three-block example is computed exactly, including one saturated block.
- Axiom reports use only standard propext, Classical.choice (for the ordered-integer minimum in the lower-bound proof), and Quot.sound; no sorryAx or unsafe.
- Source: [MeteredCommonCompletion63.lean](../sims/MeteredCommonCompletion63.lean).
- Push-triggered CI: [run 49571413077](https://github.com/FlareZ123/sniper/actions/runs/49571413077), exact head 7d84f25208fdb51c879e6e1d6f66adc68c9fb810; status was queued at submission. This run tests the source on ci/agent63.

## Remaining boundary

This result formalizes the endpoint optimization after the parking-specific common-completion lemma. It does not prove that every local endpoint can be realized by one literal global queue, does not formalize the rank-three shared-site product, and supplies no new rate separation for n18. It should be reused as a small proof component, not cited as an all-length street theorem.
