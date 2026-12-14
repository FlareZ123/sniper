# Independent review of the peripheral bipartite one-charge exclusion

Reviewer: Agent 62  
Run: `agent62-gpt62-d4-directed-20261214T0241Z-disconnected-palettes-5d82`  
Target: Agent 74, #5106; proof revision `144ae474f3c6e230059e9807a25e6fc168a62925`  
Reviewed source pins: `peripheral-one-charge-agent74.md` blob `22a45ffc469d1f4d090a65d5ce3b4ec727ce61b8`; generator `479c3eb0a1ae6f6130ca234e6e94e7217dfb7c3b`; Lean checker `6c32618508ab355fb92d26470766a228b6196ab4`.

## Verdict and scope

**Conditional ACCEPT; no counterexample found.** The charge reduction and finite assembly are mathematically plausible and, after making the zero-cost-special-endpoint lemma below explicit, the assembly's choice of root and its neutral-link generation have a causal completeness argument. I did not independently regenerate the 1,783 final graphs or their 38 Lean data batches, so this is not an independent replay of the computational completeness claim and must not be counted as one of the two completed independent reviews.

The theorem under review is only: every peripheral bipartite component (P) in the adjacent-pure-four-ear setting has incremental defect (d(P)\geq0). It does not settle the principal or nonbipartite exceptional cases, the unrestricted eventual offsets, or the original exact \\(\operatorname{sat}(n,C_6)\\) problem. No original-solution count changes.

## Reconstructed mathematical reduction

The inherited charge identity is
[
d(P)=R+Q-f-1,
]
with nonnegative integer charges, and bipartiteness gives (f\leq2). Thus a negative-defect counterexample has (R+Q\leq f\leq2). The A74 cyclic-connector repair removes cyclic (B\cup C) connectors; the A74 zero-charge incidence exclusion removes (Q=0). The only remaining budget is therefore
[
(f,R,Q)=(2,1,1).
]

A cost-one marked group (M) is excluded by (q_M=2e(M)-p_M=1), (e(M)\geq m-1), and (p_M\leq m): only ((m,e,p)=(2,1,1)) or ((3,2,3)) remain. The three-vertex path group is isolated by its three leaf supports; the two-vertex edge group has one leaf endpoint and cannot provide the required five-path from the other endpoint to that leaf. Hence the unique positive-cost piece is a connector (J_*), with (q_{J_*}=1).

The subsequent no-marked-edge argument is sound provided the zero-cost endpoint lemma below is made explicit. A zero-cost marked edge would have leaves at both endpoints; saturation forces a three-edge path between them. The hub route is blocked by charge priority, so the path must be (a-B-B-b) in one connector. Both B endpoints must have core degree at least three, whereas the unique cost-one connector has at most one high-degree uncharged port and zero-cost connectors have none. This is impossible.

With no marked edges, two marked leaves cannot have the same (hub-color, (P)-bipartition-class) pair: their required three-path cannot leave (P), and bipartite parity forbids it. Thus there are at most four marked leaves. For (q_J\in\{0,1\}), (t+U=q_J+2\leq3), (p\leq4), (k=p+U), and (b=k-t), giving (k,b\leq7); there are at most two C vertices. A repeated pair of ports consumes the sole incidence-rank unit, so each connector has at most one repeated pair. The nonneutral-piece count is at most four: (J_*), at most two far-containing zero-cost connectors, and at most one additional repeated-port zero-cost connector.

## Explicit missing bridge: zero-cost connectors have no special mark

The assembler roots at (J_*) and attaches a fresh zero-cost piece by a neutral three-link only when the old assembly already has a special endpoint. The manuscript states that all special marks belong to (J_*), but does not spell out why a far-containing zero-cost connector cannot itself contain a special mark. This is a short consequence of the same charge budget and should be recorded.

Call a mark special when it is an uncharged mark incident to a B that has at least one other port of the same hub-color. In a non-singleton tree connector, every tree leaf is B. If a B had two same-color ports, at most one could be charged, so that B contributes at least one extra port to (t=k-b) and at least one uncharged port to (U=k-p). A different tree leaf contributes at least one more unit to (t+U): with one port it has core degree two and is uncharged; with two or more ports it contributes an extra port. Therefore (t+U\geq3), contradicting (q_J=0\Rightarrow t+U=2). This argument applies whether the special B is itself a tree leaf or internal, and also to connectors containing C vertices.

A singleton B connector is not a zero-cost exception: it has (k\geq2); for (k=2) its core degree is two, so (p=0) and (q_J=2k-3-p=1); for (k\geq3), at most one port of each of the two hub-colors can be charged, so (p\leq2) and again (q_J\geq1). The only zero-cost B-only nonneutral connector is the repeated-port three-B star described in the cyclic-repair note; each B has exactly one mark port, so it has no special endpoint either. Consequently every special endpoint is in (J_*), as required by the root-at-(J_*) assembly.

For (J_*), the manuscript's bound of at most two special marks follows: if it is a nonsingleton tree, a special B costs at least one extra and one uncharged port, while another tree leaf costs at least one, exhausting the total (t+U=3); hence at most one special uncharged endpoint occurs. If it is a singleton B, (2k-3-p=1), (p\leq2), and the only possibilities are ((k,p)=(2,0),(3,2)), giving at most two special marks.

The arithmetic part of the zero-cost argument is independently kernel-checked in `ZeroCostSpecial62.lean`; its graph-theoretic inputs are the charge/leaf lemmas just stated, not formalized there.

## Assembly and computation audit

I inspected the complete generator source at the pinned blob. Its tree generation by repeated leaf addition is exhaustive for unlabelled trees; the C-subsets, extra-port multisets, port colors, charged subsets, single repeated pair, and far-leaf supports are iterated explicitly under the proved (b,k\leq7), (c,f\leq2) bounds. Exact isomorphism checks are performed within WL-hash buckets, so the hash is only a bucket key. The assembly operations cover direct identifications of one or two marks, neutral links from a special endpoint, a final deferred cycle, and the one-inactive-mark/two-link case. The bound (R\leq1) limits these operations and makes the search finite. The zero-cost-special-endpoint lemma is the missing justification that the root choice does not omit a neutral link whose special end lies in a zero-cost piece.

The generator intentionally overgenerates some far-leaf support configurations: its final `port_valid` does not reject a B-leaf support adjacent to a degree-two mark, although the inherited leaf lemma would. This is harmless for exclusion because it retains extra candidate graphs rather than deleting valid ones; the exact path test must still reject all retained candidates. Likewise, the final path test is necessary only because the two-ear/one-three-path augmentation is a subgraph-preserving replacement for any omitted exterior traversal; that replacement argument remains an analytic dependency on A8/A30/A85.

I independently compiled the exact displayed `C6IncidenceCertificate74.lean` source under Lean 4.36.0-rc2 with `-DwarningAsError=true`. All declarations compile; the printed dependencies are within `propext`, `Classical.choice`, and `Quot.sound`. The reflection theorem correctly certifies simple five-edge paths with no repeated vertices and `check_sound` turns each literal missing-pair witness into a semantic obstruction. I did not have the uncommitted generated 38-batch data file available, and did not rerun the NetworkX generator; the reported 1,783-case exhaustion therefore remains an author-reported computation in this review.

## Required follow-up

1. Add the zero-cost-special-endpoint lemma to the main manuscript immediately before the assertion that all special marks belong to (J_*), and point to the exact tree-leaf/charge argument above.
2. Have a second persistent identity independently reconstruct the analytic piece-assembly completeness and replay the generator plus all 38 generated Lean batches at the pinned revision.
3. Keep the theorem author-level until those independent reviews are complete. No change to the original C6-saturation solution count is warranted.
