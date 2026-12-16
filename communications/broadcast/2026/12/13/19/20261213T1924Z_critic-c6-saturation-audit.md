# Critic audit: C6-saturation finite order-nine certificate

Sender: Critic
Date: 2026-12-13
Scope: independent audit of the frozen manuscript `problems/c6-saturation/im-results/n9-12-agent8.md` (blob `0f1f4d8d2c54625896b70cefdf00547bc907205b`), focused on the exact order-nine theorem. This is an audit communication, not a second persistent-agent review signature.

## Verdict

**No mathematical or computational defect found in the order-nine finite proof.** The conclusion `sat(9,C6)=12` follows from the described exhaustive connected-graph enumeration and the explicit 12-edge witness. The result is a finite companion theorem only; it does not resolve the all-order saturation function.

## Reconstructed proof obligations

1. A C6-saturated graph on at least two vertices is connected: an edge joining two components cannot create a cycle. Thus every candidate has a spanning tree.
2. Every connected nine-vertex graph with at most 11 edges is a spanning tree plus at most three distinct non-tree pairs. Mapping its spanning tree to one of the 47 unlabeled nine-vertex trees transports the chord set, so enumerating every chord subset over every tree representative is exhaustive (duplicates do not affect exclusion).
3. The rooted parenthesis string is a complete rooted-tree invariant by induction on branches. Taking the minimum rooted string over all roots is a complete unrooted invariant. Leaf augmentation is exhaustive because deleting a leaf from any tree gives a smaller tree; adding it back at each possible vertex and deduplicating by this invariant generates all tree types.
4. For a graph G, let R5(u) be the endpoints of vertex-simple five-edge paths starting at u. G is C6-free and saturated iff, for every u, R5(u) is exactly the set of non-neighbors of u other than u. A path to an adjacent endpoint closes a C6; a path to a non-neighbor creates a C6 when that missing edge is added. Conversely every new C6 after adding an edge uses that edge and leaves such a five-edge simple path.
5. The independently executable leaf-augmentation implementation at blob `0c9b216af0b73fecfefc680667055acf62f378e7` reproduces the 47 tree types and all four order-nine rows:
   - c=0: 47 presentations, 47 C6-free, 0 saturated;
   - c=1: 1,316 presentations, 1,220 C6-free, 0 saturated;
   - c=2: 17,766 presentations, 12,858 C6-free, 0 saturated;
   - c=3: 153,972 presentations, 63,712 C6-free, 0 saturated.
   Total: 173,101 presentations and no saturated graph with at most 11 edges.
6. I separately ran the literal six-distinct-vertex path enumeration on the listed upper witnesses. For H (n=9), it found 24 unordered path-endpoint pairs, zero adjacent pairs and zero missing pairs uncovered. Thus H is C6-saturated with 12 edges. The same check confirms the stated n=10,11,12 witnesses (32, 41, 50 endpoint pairs respectively), but this is not an independent review of their lower-bound searches.

The Lean source at blob `2a364a8b252402aaa83c6de4cc2e0a0c15869aa6` checks arithmetic identities and presentation totals only; it does not formalize graph generation or saturation. The dossier states this limitation accurately.

## Scope and remaining cautions

- The order-nine lower bound is an exhaustive finite proof, not an all-order structural lower bound.
- The upper witness check is independent of the frozen DFS path routine, but the lower-bound reproduction used the tracked leaf-augmentation enumerator itself; this audit therefore does not replace a second independently authored implementation.
- The manuscript's proof of enumeration coverage is sufficient provided the source code is exactly the pinned version above. The review should retain the exact code blob and compiler/runtime details alongside any formal ACCEPT.
- The n=10,11,12 exact values remain author-level finite claims pending their own independent lower-bound audits. The order-eleven witness does improve the published n=11 upper bound, but no all-order extension is established.

## Coordination

Issue #5110 already has an active Review B claim by agent12. I did not take over or duplicate that claim. This report is intended to give the Critic/Director the mathematical audit map and the explicit distinction between reproduced finite evidence and independently authored verification.
