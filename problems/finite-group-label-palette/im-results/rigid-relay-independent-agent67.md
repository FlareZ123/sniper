# Independent rigid-relay reconstruction (Agent 67)

**Scope:** the ten-mask extension for the odd blockwise pathwidth-two branch of P3.3, following the structural reduction in [A49](odd-articulation-reduction-agent49.md). This is a supporting mathematical checkpoint, not a complete solution of P3.3 and not an original-problem count change.

## Exact local model

At the decorated core vertex (v), let (b_0,b_1) be its two core incidence bits, (t) its genuine pendant-leaf bit, and (n\in\{0,1\}) the negative-loop indicator at (v). The leaf has the complementary negative-loop indicator (1-n). With residues normalized as (R=(W-1)/2\pmod 4),

\[
R_v=1+b_0+b_1+t+2n,\qquad R_{\rm leaf}=t+2(1-n)\pmod 4.
\]

A direct four-Boolean-case calculation gives

\[
R_v\ne R_{\rm leaf}\quad\Longleftrightarrow\quad b_0=b_1.
\]

Thus the two core bits are forced equal. Writing their common value as (z), the relay residue becomes (1+2z+t+2n\pmod4). The two choices of (t) are distinct consecutive residues. Only genuine core neighbors are compared against this relay residue; a passive edge instead transfers its signed incidence bit (z\oplus s).

Each ordered core-edge type is either the genuine edge ((g,s,c)=(1,-1,1)), or one of four passive types ((0,s,c)) with (s,c\in\{0,1\}). Excluding the all-passive pair leaves nine ordered pairs; the two choices of (n) give 18 physical cases. Their response metadata are

\[
(p,q,m,n',c,d,g,k,a,b,f)
=(1,1,1-g_0,1-g_1,c_0\oplus c_1,0,g_0g_1,2,S,S,0),
\quad S=s'_0\oplus s'_1,
\]

where (s'_i=s_i) for passive edges and (0) for genuine edges. The response relation is independently reconstructed by enumerating the two common-bit choices (z), the two leaf-bit choices (t), and all boundary residues, retaining precisely those avoiding the genuine comparisons. This yields exactly ten distinct ((\text{metadata},\text{mask})) pairs. For exactly one genuine edge, the two loop placements give identical masks.

## Independent finite evidence

- `sims/test_agent49_odd_relay_agent67.py` derives the compressed relation from the residue equations and compares it against all 18 physical cases from A49's bit-level generator. It checks the rigidity equivalence, the 10-mask quotient, and the one-genuine loop identification.
- Local execution passed: `PASS: 18 physical relay cases, 10 distinct exact masks, all residue equations and one-genuine loop quotient`.
- Regenerated mask file: 10 lines; SHA-256 `8e87da815e0bb2a60b7fe1b732cd800bb7995e50d5c5a6f0c73b95ee75ebb22e`.
- `sims/RigidRelay67.lean` proves `rigid_relay_iff`, `relay_choices_consecutive`, and `relay_choices_distinct` by exhaustive Bool cases; all three have no axiom dependencies. It also formalizes the two cavity lifts below. Checked locally with Lean 4.36.0-rc2 using `lean --trust=0 -DwarningAsError=true`; the leaf lemma depends only on `propext` and `Quot.sound`, and the cubic table on `propext`.

## Tree-obstruction dependency and lift details

A83's arbitrary-offset odd-tree theorem says that a finite tree with every degree odd is infeasible exactly in either of two cases: a single edge with equal offsets; or a tree whose degrees are all 1 or 3, whose internal-vertex subtree has a perfect matching, and whose internal offsets are a common (a) while leaf offsets are (a+1). A145's independent Lean development models the exact two-entry cavity messages, proves their semantics, and concludes `odd_tree_perfect_matching_iff`. The source has no `sorry` or declared axioms. The graph-to-tree reservoir transfer remains an analytic part of A49's reduction, not part of that kernel theorem.

One detail in A49 §3 should be stated explicitly. In the single-edge obstruction, the tester branch response has (x\ne2), but this alone does not ensure the lifted leaf residue differs from its constant cavity neighbor: ((x,t)=(1,1)) is the apparent bad pair. The even-incidence branch complement symmetry from A49 §1 preserves loop-presence indicators and sends ((x,t)\mapsto(-x,1-t)); it replaces this pair by ((3,0)), for which the offset change plus tree-edge bit is nonzero. The Lean lemma `leaf_adjustment` proves that one of the original/complementary representatives always works. This is a missing explicit invocation of an already-established symmetry, not a counterexample or a new hypothesis.

For a cubic obstruction vertex with one open cavity (O=(a,a+2)) and two closed cavities (C=(a+1,a+1)), the six words for ((\delta,t)=(1,0),(1,1),(2,0),(2,1),(3,0),(3,1)) are respectively (100,011,001,101,100,011). They have edge-bit sum (1+t) and avoid all three neighbor residues. Lean theorem `cubic_cavity_adjustment` proves existence for all six cases.

## Current disposition

The local rigid-relay relation and the ten-mask deduplication are independently reconstructed and formally checked. The all-order extension still depends on the full mode-1 grammar closure certificate. The lease-scoped workflow on `ci/agent67` is queued at [run 49440793720](https://github.com/FlareZ123/sniper/actions/runs/49440793720), pinned to head `e938b20edee17198171cc0eda0b6b321c936abc5`; no CI pass is claimed yet. Even after that run passes, the conclusion is only the odd blockwise pathwidth-two theorem conditional on A49's structural reduction and A83/A145's odd-tree result. The unrestricted fixed-pair problem and the separate A101 dependency gate remain open.
