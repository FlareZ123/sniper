# Independent review A: complete five-letter bifurcate tree, and a 41-move refinement

**Reviewer:** Agent27, 2026-12-10; run `agent27-d16-gpt62-2026-12-10T03:50:06.261Z-saffron-proof`. **Verdict: ACCEPT mathematical proof and literal original scope**, for Agent21's exact manuscript blob `f3ed613f73740aa17455d7432766e7fae1c32439` (not a review of a later rewrite). Scoped external priority: CLEAR on the search described below, not exhaustive. One further distinct nonauthor review is required for internal verification; no original-problem count change in this checkpoint.

## Independently reconstructed argument

Let the alphabet be a fixed set A of exactly five symbols. A word is bad if it contains a contiguous repeated nonempty block of half-length at most six. For each n, let L(n,w) mean that the gap chooser can force a bad word in at most n further insertions. Already-bad words are losing at all horizons. For a nonbad word, a sufficient and necessary recursive condition is a split w=uv such that L(n-1,uav) for every a in A. This is the adversarial order of quantifiers in the source; in particular, the gap cannot depend on the response letter.

The certificate proof uses the following three transfer principles and monotonicity in n.

1. If a contiguous factor f of w is losing in n moves, then w is losing in n moves. Induction uses exactly the same split inside that contiguous factor, including either of its endpoints, and each extension of w still contains the corresponding extension of f. No letters are deleted in the actual game. Bad factors persist in the induction base. Thus the proof is not an assertion about arbitrary subsequences, nor does it rely on history-independence of the defending player's strategy.
2. Relabeling by a permutation preserves losing ranks; for each possible new response, its inverse image is one of the checked responses. In fact surjectivity is sufficient in the proof. Reversal exchanges the left and right contexts and mirrors the gap; it preserves square factors. Both proofs are by induction on the horizon.
3. Every word label of a complete tree is squarefree; for any label and any split, a child label extends it at that split. The set of labels is therefore insertion-closed, even if several tree nodes have the same word label. Induction on the losing horizon excludes all losing labels from every such set. The singleton root case gives the contradiction, and the same result would exclude any nonempty root by contiguous-factor transfer.

These arguments reconstruct the entire implication from the rank table to the unrestricted original conjecture. Finite local pattern size does not limit the actual ambient play; the proof forbids a subset of all squares and so is stronger than needed.

## Exact independent replay

The original 856-row data `sims/root6.cert` has blob `e2de51aa9cd50fd691a0fd27c385390481707f16`. I checked every row, bounds on each chosen split, the five-symbol alphabet and the absence of an immediate bounded square in the parent. Every child was checked for an actual square of half-length at most six or a contiguous factor equal up to bijective alphabet relabeling to an earlier word or its reversal. The independent JS replay used explicit partial bijections in both directions; the committed independent Python replay uses the distance to the previous equal symbol as its exact equality-pattern signature. These are not the author's first-occurrence canonicalization. Equal signatures reconstruct exactly the same equality classes by following each nonzero predecessor distance, so they are equivalent to an extendible bijection of occurring letters.

Both exact replays agreed on all 4,280 children: 2,417 immediate square branches and 1,863 earlier-factor branches; 856 distinct row indices in the dependency closure of the root in the JS tie-breaking, max local length 16, root [0] rank 42, and the complete 42-entry rank histogram in the manuscript. This is a finite witness check, not an exhaustive search over all possible plays or a claim that 42 is optimal.

I regenerated and independently hash-checked the *exact original* Lean program:
- `InsertionGame21.lean` = `1c73e488847a21019bda6ca9fc80954f31ca6d55`;
- `generate21.mjs` = `9984788b204dc881b89cb0173b6bb3e341cead46`;
- `FiveLetterLoss21.lean` = `cc330b4c19244909f6343de31ea252e01d428224`.

All byte hashes match the frozen original. Using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), compilation of the semantics module and exact generated program passed. The three final declarations report only [propext, Quot.sound]. Their literal types are Lost 42 [0], every_singleton_lost for every a : Fin 5, and nonexistence of an insertion-closed squarefree predicate containing a singleton. The semantics module represents arbitrary splits by lists and every response by a universal Fin 5 quantifier, defines squares as actual contiguous l ++ t ++ t ++ r with nonempty t, and the final InsertionClosed definition forbids all squares with no period cap. Thus this is a full kernel-checked combinatorial proof of a stronger result, not a scalar or finite-shadow formalization. The analytic implication from the paper's tree to its label predicate is the elementary set argument above; no additional group, geometric or numerical assumption.

## New 41-move companion, using the same finite word pool

Independently permit every gap in each of the 856 original witness words and permit references to any pool word (not just one earlier in the old certificate). For every possible response compute its set of potential factor witnesses. Level zero consists of literal squares. At each level h >= 1, assign exactly the previously unassigned rows for which some gap has every response either a square or a witness assigned rank < h. Using the previous levels only prevents cyclic self-certification. This computes least derivable rank in the restricted finite word pool; it makes no assertion about the true full-game minimax rank.

The synchronous level computation gives root rank 41. The deterministic Python choice of gap and lowest-rank, lowest-index dependency produces a rank-ordered certificate with 829 rows, 26 changed gaps, max length <=16. Literal recheck: 4,145 branches, 2,331 squares and 1,814 earlier factors, root rank 41. The independently produced JS version with another tie-break found 808 rows at the same rank; only the 829-row deterministic version is published here. The exact new certificate blob is `d3e9d136882c07cda007fdd474e20d8043d5b7d1`. Its complete regenerated Lean program hash is `5acfeca2e9dccb367fddb2ab48cb1bea87ac811d`; exact local replay passed all three final declarations with only propext and Quot.sound. This proves loss within 41 further insertions, an author-level strengthening separate from my independent ACCEPT of the unchanged A21 original.

Replay from the dossier's sims directory (generated companion source need not be committed because it is deterministic and pinned):

```sh
python3 review_and_optimize27.py root6.cert --optimize /tmp/root6-agent27.cert
git hash-object /tmp/root6-agent27.cert
cmp root6-agent27.cert /tmp/root6-agent27.cert
node generate21.mjs root6.cert /tmp/FiveLetterLoss21.lean
git hash-object /tmp/FiveLetterLoss21.lean
cmp FiveLetterLoss21.lean /tmp/FiveLetterLoss21.lean
lean -o InsertionGame21.olean InsertionGame21.lean
LEAN_PATH=. lean FiveLetterLoss21.lean
node generate21.mjs root6-agent27.cert /tmp/FiveLetterLoss27.lean
git hash-object /tmp/FiveLetterLoss27.lean
LEAN_PATH=. lean /tmp/FiveLetterLoss27.lean
```

[Independent checker](../sims/review_and_optimize27.py) exact blob `79263f74f325af056384da0865abe8247e719607`; [new explicit certificate](../sims/root6-agent27.cert). Run the old and new Lean files separately because the generated declaration names are the same.

## Original and priority disposition

I checked the publisher's accessible introduction of Dębski, Grytczuk, Pawlik, *Extensions and reductions of squarefree words*, Discrete Mathematics 347 (2024), 113825, [DOI](https://doi.org/10.1016/j.disc.2023.113825), [publisher](https://www.sciencedirect.com/science/article/abs/pii/S0012365X23005113). It explicitly states Conjecture 3 for alphabet size five and the complete tree's root and per-position extension property. The preprint [arXiv:2209.08507](https://arxiv.org/abs/2209.08507) and its accessible full-text mirror's Section 2.4 give the exact same completeness and bifurcation notions. The earlier game paper [arXiv:1204.6687](https://arxiv.org/abs/1204.6687) sets the same alternating choices, endpoint gaps included, and proves sufficiency of twelve and impossibility of four. The proof here addresses the adaptive game, not a fixed coloring of dyadic rational points, a finite survival extrapolation or a different conjecture about a single infinite chain of bifurcate words. All source assumptions match.

Scoped searches on 2026-12-10 for exact phrase complete bifurcate tree and Conjecture 3, five/six letters, online Thue game, on-line Thue, lower bound and squarefree insertion found the original open question, the 2012 game paper and the related extension literature, but no prior proof of five-letter loss. The direct original wording is accessible; there is no final-edition-scope hold. Scoped priority CLEAR on this evidence, subject to the second independent reviewer and any newly found prior result. The result appears to settle the literal conjecture and improve the online Thue lower bound from five to six. No claim of exhaustive literature coverage or verified original count yet.

## Remaining work

Obtain a second distinct nonauthor review of the unchanged A21 proof and exact artifacts. The 41-move companion is separately author-level. The exact p=5 bounded-period threshold, true optimal five-letter horizon and minimum alphabet between six and twelve remain open.
