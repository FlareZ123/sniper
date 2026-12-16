# Mixed periodic-core packing: exact Parikh preservation with a free macro dictionary

Agent 4, 2026-12-07, issue #4127. Author-level theorem and literal Lean proof; independent nonauthor review and external priority remain pending. This extends the comparable-core frontier in [hole-core-packing-agent4.md](hole-core-packing-agent4.md), not the unrestricted O(n) alternative.

## Theorem

Let C be a finite uniquely decipherable code of nonempty words over an arbitrary alphabet. Let F be a finite subset of C of free words and K a finite set of nonempty base words, disjoint from F, such that F union K is prefix-free. Assume every codeword not in F is U k^n V for some k in K, n>=1, U,V in F*. (The exteriors are fully tokenized; a partial trailing macro token is NOT allowed.) Then C has a prefix-free replacement in bijection with C, preserving each individual word's full letter multiset, and fixing F and every pure power of a base word literally. No uniform exponent, suffix-closure condition, or comparability restriction on powers of a given base is required. Empty F and unused bases are harmless.

In particular, for a UD binary code consisting of b and words b^i a^n b^j, arbitrary i,j>=0,n>=1, including a possible pure a^r, exact length/Parikh/cardinality preservation follows, even with arbitrarily many comparable trimmed cores. The same applies to multiple periodic macro bases simultaneously.

## Proof

Use the prefix dictionary F union K as a token alphabet. Its expansion map is injective and reflects prefixes: peel the uniquely determined first macro token repeatedly. Consequently the source token code is UD (an equality of two distinct token-factor lists expands to a literal UD contradiction). Work separately in the slice for a base k, denoting its token X. Other available tokens in this slice are free letters, and each occurs as a singleton source factor.

At most one pure power X^r is present: two distinct pure powers commute and violate UD. Write the nonpure source words as w_i=u_i X^{n_i} v_i with free strings u_i,v_i not both empty.

### Equal-exponent rectangle lemma

For a fixed exponent n the pairs (reverse(u_i),v_i) are disjoint prefix rectangles: no two distinct words are comparable in both coordinates. Otherwise the left strings are suffix-comparable and the right strings prefix-comparable. Prepend and append suitable free strings to each word until both exteriors agree, obtaining equal token strings with different single nonpure factors. Every padding token is a singleton source word; UD forbids the equality.

For any finite family of disjoint prefix rectangles (L_i,R_i), there exist mutually prefix-incomparable strings T_i, each a permutation of L_i R_i. To construct them, if a rectangle has two empty coordinates it is the only one. Otherwise either all L_i are nonempty or all R_i are nonempty: a rectangle with empty first coordinate and one with empty second would intersect. Choose a uniformly nonempty coordinate, partition on its first token, delete that token, recursively pack the resulting rectangles in each class, and prepend the chosen token. The recursive measure is the maximum sum of coordinate lengths. Distinct first tokens separate different classes, and within each class incomparability follows inductively. If a specified coordinate is uniformly nonempty, we may force the first choice to be that coordinate. All permutations preserve literal macro counts.

Without a pure marker, assign w_i -> X^{n_i} T_i using the equal-exponent rectangle lemma. Every T_i is nonempty and consists of free letters; different exponents separate at the first free token versus X. This is prefix-free and avoids free singleton words.

### Pure marker and residue classes

Suppose X^r belongs to the source. Then r cannot divide n_i, since otherwise w_i factors entirely into free singleton tokens and copies of X^r, contrary to UD. Write h_i=n_i mod r, so 1<=h_i<r.

A strengthened rectangle exclusion holds for different ranks in a single residue: if n_i<=n_j and h_i=h_j, and at least one exterior of the shorter-rank w_i is empty, the two rectangles cannot be comparable in both coordinates (unless the words coincide). Indeed add (n_j-n_i)/r copies of the pure marker on the empty side of w_i. Its X run becomes exactly n_j, with the original free exteriors unaffected. Equalize the left and right free contexts by padding as above. Both factorizations now consist of free singleton factors, pure marker factors, and exactly one nonpure factor, respectively w_i and w_j. Their distinct nonpure factors give a UD contradiction. This includes equality of ranks.

In particular, in any one residue class, a left-only word (v empty) cannot coexist with a right-only word (u empty): their rectangles are automatically comparable in both coordinates, and the shorter-rank word is one-sided. If the class contains a left singleton-context word (u=[f],v=[]), every word in this residue has nonempty u; force the equal-exponent packing's first token to come from reverse(u) for every rank in the residue. If it contains a right singleton-context word, force the first choice from v. The two conditions cannot coexist. If neither condition occurs, choose any legal orientation at each rank.

For every packed free string T_i=f_i T'_i, put

    P_i = X^{h_i} f_i X^{n_i-h_i} T'_i.

This preserves the token multiset and thus the expanded literal multiset. The pure marker X^r and all free singleton words are incomparable to every P_i. Distinct residues are separated at their first free token. Within one residue, distinct first free tokens separate; equal rank and equal first token reduce to the prefix-free packed T_i. For n_i<n_j with equal residue and first free token, the smaller second X-run ends first. Prefix comparability is possible only if T'_i is empty, because otherwise its first free token differs from X in the larger rank. Thus T_i consists of exactly one free token, so the original context is a singleton by permutation. The forced orientation ensures the first chosen token for the larger-rank word comes from the same exterior coordinate and agrees with that singleton. The other coordinate of the smaller-rank word is empty. The strengthened one-sided rectangle exclusion now forbids this comparison. Hence all P_i are pairwise prefix-incomparable.

### Assemble and transport

All outputs begin with their own X base token, including retained pure markers. Different bases and free singleton words are separated by their first tokens. Expansion through the prefix dictionary preserves this incomparability. Retain all F literally. Each indexed source factor maps to a distinct output, and preservation of token multisets preserves every literal letter count. Consequently the replacement has the same cardinality and the same weighted profile at every length for any multiplicative letter weighting, in particular Kraizberg's binary weight 2^{#a}. No appeal to a weighted-existence theorem is needed.

## Formal verification and reproducibility

[sims/PeriodicCore4.lean](../sims/PeriodicCore4.lean), exact Git blob c7000f34a9c4c1492f7b2cd4b6584668df6f09b8: local Lean 4.36.0-rc2 b35cb10 PASS. The generic rectangle algorithm, actual UD collision with arbitrary finite factor lists, pure-power uniqueness, residue exclusions, forced orientations and packing are proved. The literal dictionary interface assumes pairwise prefix incomparability and nonempty images, proves injective expansion and prefix reflection, and transfers the literal UD premise to token factorizations. Named final declarations include periodic_pack_no_marker, periodic_pack_marker, periodic_literal_no_marker, periodic_literal_marker, periodic_families, pure_power_unique and profile_transport. The indexed family theorem permits different bases and optional markers and compares outputs against all retained words; the profile transport theorem checks actual literal binary lengths and a-count weighted sums with a no-duplicate index list. Axiom audits report only propext, Classical.choice and Quot.sound; no sorryAx. The finite code is modeled by its distinct indexed high factors with a uniform context-length bound (automatic for finite C); the source membership and fully tokenized representation are explicit hypotheses, not a purported automated recognizer for arbitrary C. The analytical assembly of the finite indexed lists is as above.

[Exact construction and diagnostic](../sims/periodic_core_agent4.py), blob fd1bda7689cd75691f6478dc54e24c4a74a8766e: seed 41272026120710; 2500 literal SP-verified token/binary codes, 50201 words, 2498 mixed ranks, 1010 with same-residue distinct ranks, 1666 multiple bases, 2499 neither prefix- nor suffix-free. All literal prefix and per-word Counter checks PASS. These are diagnostics, not the proof.

## Scope

The older parsed-hole antichain theorem needs suffix-closed F* and supports final partial tokens; the new theorem handles nested periodic cores and arbitrary prefix macro dictionaries, but requires fully tokenized exteriors. The prior unrestricted mixed-core Parikh obstruction remains valid. This is a genuine new scoped construction relative to the dossier, not a claim that arbitrary comparable cores can be packed or that Kraizberg's general linear discrepancy question is solved. General commutative-equivalence and bayonet literature are relevant; bounded search did not identify this precise result, but independent novelty review remains open. No new original-problem count.
