# Independent review: A85 exterior-pruned SP palette

**Disposition: ACCEPT the pinned finite exterior-context S/P certificate and its gluing induction; HOLD the full connected structural chain pending independent verification of its inherited dependencies.** Both exact author and independent CI runs completed SUCCESS. A separate corrected analytic cycle-core proof removes the cycle-specific A20 dependency at author level; it requires distinct-identity review. This is one nonauthor review of the finite gate, not internal verification or an original solution.

## Exact scope and immutable inputs

- A85 manuscript: `problems/finite-group-label-palette/im-results/exterior-context-agent85.md`, blob `ada85cf...`, pinned at `6bf1a251d814e7cdc5e5629cc77108d14d45696d`.
- Generator/header/verifier blobs: `89da3a843018e7a4f9ecf4cd6dc5ffe1eab9fe52`, `627c85910bff4a6a33597a23ae68da2fb5fb8e0c`, `ffc22da41471fcadf731fdf457b6cc6a4684a1b4`.
- Author replay head `5511bca2e35910309b0cf4dcff0a3d3ddb42cec3`, Actions run [49482745046](https://github.com/FlareZ123/sniper/actions/runs/49482745046).
- Independent replay commit `2dca46f632c0c84fa3f1a085d5090f5c0d8f9f39` on `ci/agent140`, Actions run [49484901547](https://github.com/FlareZ123/sniper/actions/runs/49484901547).

The theorem proved is a normalized signed-instance theorem for connected supports of treewidth at most two. The biconnected-core theorem covers both ambient parities. The connected extension is conditional on the cited odd/even cut reductions and their rigid relay decorations. This is **not** unrestricted P3.3, not a theorem for arbitrary treewidth, and not an external novelty adjudication.

## Exterior response lemma

For a connected physical component D of the complement after deleting its poles, let d_s,d_t be its positive boundary incidence counts, k its interior order, p=d_s mod 2, q=d_t mod 2, and h the common low-bit phase. The connected incidence matrix over F2 has image exactly the even-sum subspace; passive-edge signs and loop parities contribute affine offsets. After fixing pole boundary bits, solvability is exactly one parity equation. With d_s=2u+p and d_t=2v+q, the boundary partials are u+j and v+l, and that equation reduces to

`(u+j+v+l) mod 2 = (b+h k+(p+q+pi k)/2) mod 2`.

The degree magnitudes cancel, leaving only p,q. Since I(1)={0,1} is contained in I(d) for every odd d>=3, and I(2)={1,2,3} is contained in I(d) for every even d>=4, the small primitive rectangles are valid lower masks for every larger connected component. Parallel closure supplies lower masks for arbitrary collections of components; direct pole-pairs are handled separately. The common h is correct because all components share the same two pole targets.

I added `sims/ExteriorBaseline140.lean`, a strict Lean proof of this arithmetic cancellation. It is only the arithmetic lemma, not a formalization of the incidence-matrix or graph-structural arguments.

## Relay-path quotient and passive-edge overlap audit

The path quotient uses `ell=1,2,3`, a passive-core-edge position `j=-1,0,...,ell`, all `2^ell` negative-loop patterns, and (when present) both passive signs and both endpoint color differences. The physical representative count is
`2(1+4(2)) + 4(1+4(3)) + 8(1+4(4)) = 18+52+136 = 206`
per ambient parity. The short-representative argument preserves length parity, endpoint-vs-internal passive-edge class, sign, color difference, and full response row:
- even parity: three-element center lists permit greedy path coloring, so every path has the full signed-bit row;
- odd parity: a passive edge or a nonconstant negative-loop pattern breaks the two-list alternation obstruction; only an all-genuine constant pattern remains, whose forbidden rows depend exactly on length parity and the common loop indicator.

A possible mismatch with the faithful signed model (where passive pairs may overlap genuine edges) is resolved by the structural reductions: every decorated center has exactly two **physical** core incidences, and every relay-path core edge touches a decorated center. A passive copy parallel to a genuine core edge adds a third physical core incidence there, contradicting the degree-two core condition and the prescribed ambient parity after adding the decoration. The even doubled leaf L is an intentional overlap internal to the decoration, not a core edge; overlaps between undecorated vertices are covered by the ordinary direct primitive with both flags set. Thus the apparent overlap omission is not a gap, but this implication should be explicit in the synthesis.

The generator enumerates all 206 representatives. The separate verifier has no dependency on the generator header: it independently builds connected templates from d_s,d_t=1,...,4, performs literal relay-path bit/list DP, and reconstructs requirements. It checks both parities, loop classes 0,2,{1,3}, reversals, all legal series/parallel pairs, and every compatible root closure.

## A35/A49 structural linkage

- A49's odd minimum-counterexample reduction yields a biconnected core with rigid pendant genuine leaves. Its structural reduction applies to the connected-TW2 class because taking a subgraph/branch and adjoining the leaf tester preserves treewidth at most two. Its blockwise-PW2 theorem is not being substituted for the TW2 core theorem.
- A35's even articulation/bridge and even relay reductions yield one biconnected core with L or C rigid decorations. The L/C exact response is the even center list used by the path quotient; C is necessary when a center's matching is used by a passive-only core incidence.
- A35's full-SP suppression argument supplies a TTSP expression for a biconnected partial 2-tree. Its parity-specific finite theorem is not imported; A85's exterior certificate supplies both parities.
- The even rerooting argument finds two undecorated poles in every noncycle core; the all-relay cycle is covered by the blockwise pathwidth-two result. Relay paths are therefore legitimate atomic factors for the ordinary alternating S/P grammar. Evidence-status caveat: A49's odd blockwise-PW2 theorem has independent A67/A28 reviews, but A20's even blockwise-PW2 theorem remains author-level (the #4112 checkpoint explicitly lists independent review as pending). Thus the even all-relay-cycle subcase is not independently verified by this review. The corrected direct cycle-core proof now supplies an alternative at author level. A distinct identity must audit it or the A20 dependency, and the full connected-TW2 structural chain remains on HOLD.

I found the interfaces consistent. The finite run has been independently reproduced. The remaining obligations are a second distinct-identity review and verification of the full inherited structural chain. No original-problem count should change on this review alone.

## Reproduction status

Author run [49482745046](https://github.com/FlareZ123/sniper/actions/runs/49482745046) completed SUCCESS at exact head `5511bca2e35910309b0cf4dcff0a3d3ddb42cec3`. Independent run [49484901547](https://github.com/FlareZ123/sniper/actions/runs/49484901547) completed SUCCESS at exact head `2dca46f632c0c84fa3f1a085d5090f5c0d8f9f39`. Both statuses and head SHAs were read from Actions MCP on 2026-12-15. The earlier cycle-phase interpretation in the issue thread was incorrect: rigid relays have equal core incidence bits, not arbitrary local XOR phases. The corrected [cycle-core proof](cycle-core-agent140.md) uses exact propagation and compatibility, handles odd genuine/passive overlaps, and eliminates the A20 dependency for cycle cores independently of this finite certificate. Its graph-level proof is author-level pending distinct review.
