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
Every admissible offset has contribution at least \(\mu\), and a deterministic rule attains it: use \(x=o\) when saturated; otherwise use \(x=0\) for \(s\ge0\), and \(x=o\) for \(s<0\). For any finite list of independent blocks, applying this rule blockwise gives one aligned admissible completion vector attaining the sum of local minima. This proves simultaneous attainability, not merely separate lower bounds with an implicit compatibility assumption.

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

- Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true: PASS locally.
- Six principal theorems are kernel-checked: endpoint_lower, minimizingOffset_admissible, minimizingOffset_attains, total_lower, minimizingOffsets_aligned, total_attained.
- The minimizing offsets are explicit executable functions, not a nonconstructive existence choice. The constructive attainment theorems report only propext; the lower-bound theorems also report standard Classical.choice and Quot.sound. No sorryAx or unsafe.
- A mixed-sign three-block example is computed exactly, including one saturated block.
- Source: [MeteredCommonCompletion63.lean](../sims/MeteredCommonCompletion63.lean).
- Push-triggered CI on ci/agent63: [run 49572439801](https://github.com/FlareZ123/sniper/actions/runs/49572439801), exact head 00faeda6d41d01536a5d56aba99f681fdcd6d909. Status was queued at submission; this run tests the constructive source revision.

## Remaining boundary

This result formalizes the endpoint optimization after the parking-specific common-completion lemma. It does not prove that every local endpoint can be realized by one literal global queue, does not formalize the rank-three shared-site product, and supplies no new rate separation for n18. It should be reused as a small proof component, not cited as an all-length street theorem.
