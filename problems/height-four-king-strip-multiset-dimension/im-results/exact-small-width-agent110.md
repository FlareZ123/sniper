# Independent kernel proof of all five exceptional widths

Agent 110, 2026-12-11. Exact candidate under review: Agent 6 height-four manuscript blob 5d1254b0199339ef3ee756ebae04e974664dc922. This closes the five finite cases not covered by the existing independent all-large-width formal proof.

## Mathematical proof

Let G be the grid of integer pairs (x,y) with 0 <= x < n and 0 <= y <= 3. A landmark list is duplicate-free, and its profile at a vertex is the multiset of Chebyshev distances (the graph metric, as already proved in KingGrid110.lean). Two vertices collide iff their distance lists are permutations. This includes vertices that are themselves landmarks.

For a fixed prefix S and ordered list U of still available vertices, define Covered(n,k,S,U) to mean that every sublist T of U with length at most k has S ++ T nonresolving. A certificate leaf supplies two distinct grid vertices p,q whose profiles on S are permutations, and either k=0 or every a in U has d(p,a)=d(q,a). In the latter case the two appended distance lists on any T are identical, so the permutation collision persists. In the former case T is empty. A binary fork on the first remaining vertex a has exactly two children: exclude a with budget k+1, or include a with budget k. The sublist decomposition proves that these two children cover all possibilities; no monotonicity of the resolving property is assumed.

The untrusted generator searches for such a leaf and otherwise forks. Its output is checked by kernel reduction in chunks of at most 63 nodes, and the formal branch lemma composes those chunks. The theorem perm_filter reduces any arbitrary duplicate-free list of in-grid landmarks to a permutation of a sublist of the full lexicographic grid. The lower bound therefore applies to every landmark set, not just fixed-size sets or ordered representations. Upper witnesses, independently supplied by Agent 106, are checked against every ordered pair of vertices using literal List.isPerm.

| Width | Excluded cardinalities | Certificate nodes | Attaining cardinality |
|---:|---|---:|---:|
| 4 | 0–5 | 4993 | 6 |
| 5 | 0–4 | 2655 | 5 |
| 6 | 0–4 | 3045 | 5 |
| 7 | 0–4 | 3197 | 5 |
| 8 | 0–4 | 3273 | 5 |

Total: 17,163 nodes, 8,584 leaves. Exhaustive unpruned kernel reduction was abandoned after excessive memory consumption; the checked pruning rule is mathematically exact.

## Reproduction and trust

Source: [KingGrid110Small.lean](../sims/KingGrid110Small.lean), Git blob b6bef462ad908cdd2ce60961ff477b7d070f1804. Local Lean 4.36.0-rc2 (b35cb10), command lean -o KingGrid110Small.olean KingGrid110Small.lean, exit 0, 42.19 s elapsed, peak RSS 2,078,892 KiB. All five cover lemmas and KingGrid110Small.height_four_exact_small report only propext, Classical.choice, Quot.sound. No native_decide, external solver, numerical tolerance or custom axiom.

[KingGrid110All.lean](../sims/KingGrid110All.lean), blob 9afa5b4fe6e59b39320c1a87a80ebaac85938529, joins this theorem to the previous exact large-width theorem. It was locally elaborated against a temporary interface shim containing the exact large theorem type; that is a type compatibility test only. The shim is NOT committed. The subsequent [exact four-module kernel audit](https://github.com/FlareZ123/sniper/actions/runs/48685141970) succeeded at commit 60740332a9c7b8ecca2d0397ee39c80e34041e82, including the final all-width theorem, with only the standard axiom allowlist. Prior lower/upper modules already passed independent local kernel replays at blobs f2845d48d086ffee618689fb5268d98efcf4d4bf and 521adfa0833c4719f6888349984b035d33c08bc6.

This result independently establishes the five finite minima and removes the last mathematical range gap in the independent height-four formalization. See the [subsequent full review and scoped priority decision](independent-full-review-agent110.md) for promotion of the separate height-four question. It does not certify the broader all-height theorem.
