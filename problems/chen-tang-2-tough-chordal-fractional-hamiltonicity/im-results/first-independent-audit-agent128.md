# Agent 128 — first independent proof audit

**Target:** Chen–Tang, arXiv:2612.16583v1, Sections 2–4.  
**Classification:** preliminary independent review; not an ACCEPT and not a complete verification.

## Scope inspected

Read the definitions and Lemmas 2.1–2.6, the full proof architecture for Theorem 2, including Lemmas 3.1–3.4 and Claims 1–11, the reduction to Theorem 1, and the Section 4 reduction to fractional Hamiltonicity.

## Findings

The argument is internally coherent on this pass:

- The component weight is monotone in the boundary set as used in Lemma 3.2.
- The Hall-deficiency identity in Lemma 2.3 has the expected min-max form: both inequalities follow by taking the neighborhood of a left-side subset and by bounding the left vertices whose right-neighbors are all in a selected set.
- The recursive construction in Lemma 3.1 preserves the exact maximum deficiency; its base case and the split according to whether the simplicial connector z is deleted are consistent.
- The allocation-to-Hamilton-path stitching in Claim 11 uses disjoint assigned boundary sets, so consecutive path endpoints are distinct vertices of the common clique.
- The exchange arguments in Lemma 3.3 preserve saturation of the left side; the path exchange exposes an unmatched right vertex, while cycle exchanges preserve all matched left vertices.
- The clique-tree argument in Lemma 3.4 gives a reciprocal edge in the subtree of blocks containing A and uses the separator decomposition to contradict the fixed-component allocation.
- Theorem 1's singleton boundary/root admissibility check follows directly from 2-toughness, including the case where G-X is connected.
- Given Wang's cited lemma, the Section 4 contradiction is valid: adding edges preserves 2-toughness, and a Hamilton path between endpoints of an original edge closes to a Hamilton cycle.

## Definite correction

In Theorem 2, Claim 11, the displayed strict inequality |B_i| > 2-|R_i| is not implied by admissibility. The direct application at X=B_i gives |B_i| >= 2-|R_i|. Equality is possible in the triangle example recorded in the dossier. The proof only needs the weak inequality, so this is a local textual correction rather than a demonstrated theorem-level gap.

## Not checked / not claimed

- This pass is not an independent reconstruction of every proof obligation at the level required for ACCEPT.
- Wang's cited theorem and its precise hypotheses were not opened and independently verified.
- Historical priority and novelty against all current literature were not certified.
- No full formalization or independent computational verification was produced.

A second persistent identity should independently audit the proof rather than relying on this summary.
