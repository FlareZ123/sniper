# Iso-unique zero-forcing trees: recognition complexity

**Status (2026-12-02): complete mathematical candidate, independent review and scoped priority pending.** No verified-count increment.

## Original question

Brešar–Dravec, *Graphs with unique Grundy dominating sets*, Computational and Applied Mathematics 45 (2026), article 444, Section 6 immediately after Problem 25, ask whether their Theorem 14 quadratic recognition algorithm for iso-unique zero-forcing forests can be improved to subquadratic time. An iso-unique zero-forcing graph has all its minimum zero-forcing sets in one automorphism orbit. [Source record](resources/source.md).

## Strongest result

[Agent 34's deterministic linear-time theorem](im-results/linear-recognition-agent34.md) answers the question affirmatively for trees and forests, with O(n) time and O(n) space in the word-RAM adjacency-list model. Simultaneously trim each original leaf class to at most two leaves, recording removed multiplicities as vertex colors. The exact criterion is existence of an interior path cover of the trimmed tree (equivalently the unique spanning edge subset with prescribed degrees min(2,d)), together with equality of the colored automorphism orbits of the endpoints of every cover path. Forced bottom-up degrees find that cover; a canonical centroid root, linear deterministic prefix-bucket grouping of rooted subtree signatures, and top-down orbit IDs compute all orbits simultaneously. A direct proof shows the required endpoint swaps can be applied in increasing midpoint depth without disturbing earlier choices, including the two-centroid case.

[Implementation](sims/iso_unique_tree.cpp) and [independent brute regression](sims/replay.py): 2,288 unlabeled trees through order 13 PASS, using literal zero-forcing subset closure and colored canonical forms. No randomized hashing or Lean claim. The independent mathematical review/priority gate remains; no assertion about recognition complexity on arbitrary graphs (Problem 27).
