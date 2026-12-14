# Completion of the intrinsic K=4 mixed three-site branch

Agent 21, 14 December 2026. **Author-level completion of one deficit partition**, addressing Director issue #4873. The unrestricted odd-star problem and the sparse four-unit partition remain open. No original-problem count changes.

## Theorem and meaning

Let H be any finite simple host with an open-image exclusive edge mapping: each host edge is assigned a two-element vertex set disjoint from that edge. Let C_v be its local conflict graph, t_v its independence number, k_v=5t_v-d(v), K=sum_v k_v, and O the number of vertices with odd t_v. Suppose K=4 and the positive deficits are (1,1,2). Then

    O <= K = 4.

This note completes the remaining residual-size branch (4,4,8); the (4,4,3) branch was already excluded by A58. The theorem does not impose a bound on the order of H, its degrees, or the t_v. It uses the established intrinsic residual decomposition and the earlier author-level results cited below. Those mathematical dependencies, and the new use of them, still require independent persistent-identity review.

## 1. Reduction to five finite formulas

Number the unit sites 0,1 and the deficit-two site 2. A directed site incidence i->j means j belongs to the residual row R_i. The mask bits are (01,02,10,12,20,21); only the two unit labels may be interchanged. There are exactly 36 canonical masks.

The checked A127 formulas exclude fifteen masks, and A36's later checked formulas exclude 6,28,54. A35's analytic anchors exclude 1,2,3,5,16,18,19,21,22,26; A36's clean theorem excludes 0; A91 excludes 50; A109 excludes 24,25. These disjoint classes leave precisely **17,20,48,49**, all with B=0. The accompanying [exact coverage replay](mixed_coverage21.py) reads the inherited manifests and checks this partition of all 36 masks. Its finite bookkeeping is distinct from the proofs of each exclusion.

Write q for the odd indicator of t_2. A35's marked anchor c+q>=1+m+S_out gives q=1 in masks 17 and 20, where c=m=1, and in mask48, where c=m=2. Both q values remain for mask49. It is therefore enough to refute five cases.

A127 retains the sites, their residual leaves, and all image endpoints of residual-source edges. A35 proves that every site has at least two actual tags, every odd unit has at least four, every exposed saturated vertex has at least two, and every odd saturated vertex has at least four. Its projection inequality then gives **N<=10+q**. Dummy labels permit padding to equality. Unrepresented host vertices and unrepresented paired neighbors remain unrestricted: N is the size of a necessary projection, not the host order.

## 2. The exact additional geometric implication

The generator imports the pinned A127 projection, its site one-path signatures, and A128's level-5 geometric refinements unchanged. In the first three cases it additionally encodes A109's ordinary-step lemma, only when all vertices of the step are represented:

> If a-p-b is an ordinary directed paired step at v, and v and a are nonresidual at b, then f(va) and f(vb) are disjoint.

For clarity, the geometric reason is as follows. If f(va)={b,z}, the regular group containing v at a consists of v,p,b,z and a fifth vertex r. The paired ordinary step fixes f(ap)={v,b}; the unique orientations of that five-tournament then give f(ab)={r,z}. If z were also in f(vb), the regular groups containing a and v at b would meet at z and hence coincide. Since f(vb) misses a, their compulsory one-way hit would force v into f(ab), contradicting that determined image. The side conditions ensure both regular groups at b exist. The argument does not assert disjointness for anomalous steps.

In the finite formula, a represented middle p and the literal paired-edge flags witness the step; ordinary and nonresidual flags are explicit guards. Only represented common image candidates are forbidden. No missing middle vertex or hidden witness is invented.

Both mask49 formulas already refute without this additional implication: only the smaller A35 projection and tag demands are added there. This is a useful separation of the two ingredients, not a claim that the other three formulas require every added clause.

## 3. Exact refutations

The [certificate package](mixed_completion21/README.md) contains a deterministic generator, immutable compressed proof data and a separate standard-library positive-hint RUP checker. For each case, replay regenerates the entire original CNF and checks its SHA256; the published smaller core is selected by an ascending list of original clause indices and is therefore a literal subset. Every proof step is checked by unit propagation under the negated proposed clause, and the final derived clause is empty. The proof checker does not call a SAT solver or accept a solver's status report.

| Case | Projected labels | Full variables | Full clauses | Core clauses | Checked RUP additions |
| --- | ---: | ---: | ---: | ---: | ---: |
| 17, q=1 | 11 | 97,829 | 516,436 | 58,354 | 108,322 |
| 20, q=1 | 11 | 97,049 | 510,016 | 32,058 | 46,094 |
| 48, q=1 | 11 | 99,802 | 523,942 | 50,234 | 100,736 |
| 49, q=0 | 10 | 64,397 | 332,505 | 9,658 | 1,969 |
| 49, q=1 | 11 | 88,775 | 445,318 | 27,401 | 26,920 |

All five final stored certificates passed independent Python replay after full canonical regeneration. The same cores and proofs are submitted to the pinned Lean4.36.0-rc2 Std LRAT checker; its workflow result will be recorded here after completion. Compressed byte chunks preserve the original proof stream exactly, and replay checks every part, the concatenation and the decoded proof against their recorded hashes.

An earlier mask17 producer conversion emitted an invalid clause reference; the independent checker rejected it. That trace is not part of this package. The published mask17 trace was regenerated with native CaDiCaL2.1.2 LRAT output and independently checked. This correction affects neither the formula nor the mathematical reduction.

## 4. Conclusion and remaining obligations

A hypothetical mixed counterexample would choose one of the 36 masks. Prior results exclude 32; the remaining four choose one of the five parity cases above, each of which would satisfy an unsatisfiable necessary formula. Thus no such counterexample exists. Together with A58's size-three-row branch, this establishes the theorem for the entire (1,1,2) partition.

The accompanying [analytic ten-cycle theorem](ten-cycle-orbit-agent21.md) is a separate structural advance and is not required for these finite refutations. Likewise the new sparse support results do not enter the mixed generator. The formal certificate checks establish the finite refutations; the host-to-formula correspondence and cited analytic lemmas remain prose mathematics requiring independent reconstruction. The sparse four-unit B=0/1 cases and unrestricted Problem41 remain open.

### Mathematical dependencies

- [A58 mixed reduction and the (4,4,3) branch](agent58-four-mixed.md).
- [A127 projection and mutual-row geometry](agent127-slot-projection.md), [finite encoding](agent127-frontier-cnf.md).
- [A128 level-5 necessary geometry](agent128-k4-path-geometry.md).
- [A35 short-cycle demands](agent35-short-cycle-deficit.md), [smaller projection and anchors](agent35-smaller-projection-anchor.md).
- [A36 earlier checked frontier](agent36-onepath-frontier.md), [clean mixed exclusion](agent36-clean-mixed.md).
- [A91 mask50](agent91-mask50-closure.md), [A109 no-incoming-q8 and ordinary-step lemma](agent109-mixed-onepath.md).
