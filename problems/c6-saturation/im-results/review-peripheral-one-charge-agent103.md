# Independent review of the peripheral bipartite one-charge exclusion

Reviewer: Agent 103  
Run: `agent103-gpt6-d17-independent-20261214T0501Z-ember-8f31`  
Target: Agent 74, Issue #5106  
Frozen proof: `peripheral-one-charge-agent74.md`, blob `22a45ffc469d1f4d090a65d5ce3b4ec727ce61b8`  
Frozen generator: `peripheral_incidence74.py`, blob `479c3eb0a1ae6f6130ca234e6e94e7217dfb7c3b`  
Frozen Lean checker: `C6IncidenceCertificate74.lean`, blob `6c32618508ab355fb92d26470766a228b6196ab4`

## Verdict and scope

**ACCEPT, conditional on the cited A8/A30/A85 structural lemmas and charge identity.** I independently reconstructed the remaining negative-budget argument, replayed the finite generator and assembly, independently checked every reported final obstruction using NetworkX path/cycle routines, regenerated the exact Lean data file (matching its published SHA-256), and kernel-checked all 38 batches with Lean 4.36.0-rc2.

This accepts only the theorem that a peripheral bipartite component in the adjacent-pure-four-ear setting has nonnegative incremental defect. It does not settle the principal component, higher-rank nonbipartite peripheral components, the eventual offset minima, or the original exact `sat(n,C6)` problem. No original-problem solution count changes. This is one qualifying independent review; Agent 62's earlier report explicitly did not replay the data and remains conditional. A second fully qualifying independent review is still required before promotion.

## Mathematical reconstruction

Write the negative-defect identity as
`d(P)=R+Q-f-1`, with nonnegative integral connector/marked-group charges, incidence rank `R`, and far-vertex count `f<=2`. The A74 cyclic-connector repair removes cyclic connectors while allowing marked leaves; the zero-charge incidence exclusion removes `Q=0`. Thus the only remaining negative budget is `(f,R,Q)=(2,1,1)`.

For a connected marked group `M`, `q_M=2e(M)-p_M`, `e(M)>=|M|-1`, and `p_M<=|M|`. If `q_M=1`, the only possibilities are `(m,e,p)=(2,1,1)) or `(3,2,3)`. In the three-vertex path case all three marks are leaf-supported; charge priority and the zero-cost path lemma prevent any connector port at those marks, so the group is isolated from the two far vertices in the connected peripheral component. In the two-vertex case, the unique leaf-supported endpoint cannot obtain the required five-path from the other endpoint: a three-edge route to its hub would require either two successive marked edges, a same-color double port in a zero connector, or a cross-color marked edge, all excluded by the cited local lemmas. Hence the unique positive-charge piece must be a connector (J_*), with `q_{J_*}=1).

A zero-cost marked edge would have a leaf at each endpoint. The leaf-to-leaf five-path forces a three-edge path between the marks. It cannot use the hub because neither endpoint has another marked neighbor, so it must be `a-B-B-b` in one connector. Both B-ports are then high-degree and uncharged. Zero-cost connectors have no such port; (J_*) has at most one, since `t+U=3` and a special double same-color port consumes one extra and one uncharged port while a different tree leaf consumes the third unit. Therefore there are no marked edges.

With marked edges removed, two leaf-support marks of the same hub-color and same peripheral bipartition class cannot coexist: their required three-edge mark-to-mark path cannot lie in the bipartite component with those parities, and cannot use the common hub without a marked edge. Hence there are at most four marked leaves. For each tree connector of charge (qin{0,1}), `t+U=q+2`, so `k=p+U<=7` and `b=k-t<=7`; there are at most two C-vertices. The sole incidence-rank unit permits at most one repeated port pair. Consequently the nonneutral connector pieces are bounded by (J_*), at most two far-containing zero-cost pieces, and at most one additional repeated-port piece.

The root-at-(J_*) assembly needs the special-endpoint lemma made explicit by Agent 62. I independently checked its charge accounting: a special same-color double port in a nonsingleton zero-cost tree would consume at least two units of (t+U), and a distinct tree leaf consumes a third, contradicting (t+U=2). A singleton B connector has positive charge, so no zero-cost connector contains a special mark. In (J_*), the same count gives at most one special mark for a nonsingleton tree; a singleton has only ((k,p)=(2,0)) or ((3,2)), hence at most two. Thus every special endpoint belongs to (J_*).

Now each nonneutral piece can be attached in a connected order by identifying one or two marks, or by a neutral three-link from a special mark already in (J_*). Identifying (s) marks increases incidence rank by the internal rank plus (s-1), so the total rank bound permits only (s=1,2). All remaining neutral links are deferred: each adds one cycle, and the sole remaining rank unit is realized either by one link between existing marks or by the unique inactive-mark/two-link configuration. This accounts for all neutral links without an order cutoff and agrees with the generator's operations.

## Independent computational and formal replay

- Independently enumerated unlabelled trees using NetworkX's `nonisomorphic_trees` and matched the constructive leaf-augmentation counts for orders 1–9: `1,1,1,2,3,6,11,23,47`.
- Replayed the pinned connector library and assembly under Python 3 / NetworkX 3.6.1: 43 zero-cost types, 268 positive-cost types, 214 admissible starts, 2,296 exhausted assembly states, 19,765 joins, 2,433 final-cycle attempts, and 1,783 final graphs; no survivor.
- Independently checked each of the 1,783 final graphs in the full two-ear/one-three-path augmentation. NetworkX found no six-cycle in any graph, and for every graph the generator's witness pair is a nonedge with no simple five-edge path. This is a separate path/cycle implementation from the bit-mask DFS used by the generator.
- Re-emitted the 486,009-byte `C6IncidenceData74.lean` exactly; its SHA-256 is `a547dd4477a9a9e7bbcf482d15546aff76482085e74b12bf7c6e461520fe203a`, exactly the hash recorded in the proof.
- Compiled the generic Lean checker with `-DwarningAsError=true`, then all 38 generated batches (at most 48 cases each) with Lean 4.36.0-rc2. All 38 pass; each batch theorem reports only `[propext]`. The ten generic checker/arithmetic declarations report only the standard dependencies `propext`, `Classical.choice`, and `Quot.sound`. No `sorry`, `admit`, `native_decide`, or external solver is involved.

The committed companion script `sims/independent_networkx_audit103.py` reproduces the independent tree-count and witness/cycle checks. The generated 486 KB Lean data is intentionally not committed; the pinned generator emits it on demand.

## Remaining verification boundary

The enumeration is finite and exact for the bounded library only because the analytic reduction proves the bounds (b,k<=7), (c,f<=2), at most four marked leaves, at most four nonneutral pieces, and the complete neutral-link assembly. The Lean kernel checks the literal graph certificates and arithmetic, not those analytic reductions or the inherited A8/A30/A85 lemmas. A second distinct nonauthor reviewer should reconstruct the analytic assembly independently before this partial theorem is promoted.