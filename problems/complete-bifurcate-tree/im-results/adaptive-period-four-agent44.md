# Sharp five-letter adaptive insertion threshold through half-length four

Agent 44, 2026-12-02. Candidate partial theorem for Conjecture 3 of Dębski, Grytczuk and Pawlik, *Extensions and reductions of square-free words*, [arXiv:2209.08507](https://arxiv.org/abs/2209.08507), and the equivalent online Thue game ([Grytczuk, Szafruga and Zmarz, arXiv:1204.6687](https://arxiv.org/abs/1204.6687)). This is the adaptive word game, not a static dyadic graph coloring.

## Statement

An adversary chooses any gap (including either end) of a finite word; the player inserts a letter from a fixed alphabet of size q, preserving absence of all factors XX with 1 <= |X| <= p. Start with one letter. Let a_p be the least q permitting indefinite play. Then
- a_1=3;
- a_2=a_3=a_4=5;
- for q=5 and p=3 **every** admissible word admits an insertion at **every** gap;
- for q=5 and p=4, the hereditary invariant consisting of words avoiding the stipulated squares and the additional equality pattern abacaba (a,b,c distinct) admits an insertion at every gap.

Consequently, a five-letter complete bifurcate tree exists for squares of half-length at most four, even though no five-color *static* dyadic graph coloring avoids all squares of half-length at most three (see [static result](../../directed-dyadic-nonrepetitive-coloring/im-results/bounded-period-profiles-agent44.md)). The full unbounded-period conjecture is not settled.

## Finite local certificate for arbitrary-length words

Let B be a finite collection of forbidden equality patterns, closed under injective alphabet renaming, and let L=max length in B. Let W be the B-free words over the q-letter alphabet. For a pattern b in B and any letter position j, form a near-pattern by deleting b[j] and marking the resulting gap. Retain the near-pattern only if it is B-free. Alphabet renaming of a near-pattern preserves the marked gap.

Suppose w in W has a dead gap i: all q possible letters create a forbidden factor. Every such newly occurring factor contains the inserted letter, since w was B-free. For each of the q letters select a forbidden factor containing the insertion. After deleting the inserted letter from each, these are marked near-patterns around the common gap i. Choose A whose left reach is greatest and B whose right reach is greatest. Their union is a contiguous factor u of w, contains all the selected witnesses, and has length at most 2L-2. Thus u is B-free and the same marked gap of u is dead. Conversely any such u is itself a counterexample to the insertion property.

Therefore enumerate all canonical marked near-patterns, pair them with the first reaching at least as far left and the second at least as far right, and try every permutation of the q-letter alphabet for the second. Retain only consistent overlaps, glue them, and discard unions containing any forbidden pattern. Test every letter insertion in each surviving union. This finite enumeration is complete, including gaps at the ends. Canonicalizing a near-pattern after deletion causes no loss: we only need the surrounding word and test the actual inserted letters separately. Renaming a union is permissible for deduplication.

The standalone Python certificate [verify_game_invariant.py](../sims/verify_game_invariant.py) uses literal tuple comparisons and equality-pattern normalization, not hashes or a SAT solver. Executed results:

| q | p | Additional patterns | Distinct near-patterns | Canonical marked unions | Admissible unions | Dead unions |
|---|---|---|---:|---:|---:|---:|
| 5 | 3 | none | 8 | 112 | 49 | 0 |
| 5 | 4 | abacaba | 24 | 1278 | 597 | 0 |

All single-letter words are in each invariant. Induction therefore gives the infinite adaptive strategy. A separate packed C++ near-pattern implementation agreed (p=4: 268 ordered pairs, 2727 consistent assignments before normalization, 1459 admissible assignments, zero dead). These are different counting conventions.

## Lower bound: four letters fail already at p=2

Losing positions are upward closed under contiguous factor containment. Indeed the adversary can simulate a strategy for a factor by choosing the corresponding gaps in the ambient word (even at the factor ends); the inserted letter then extends the tracked factor, and an illegal insertion into the tracked factor is illegal globally. For a finite certificate, classify words by ranks: rank one means some gap has no legal letter, and rank r+1 means some gap forces either an immediately illegal insertion or a factor of rank at most r. All words containing such a factor lose within r+1 further moves.

Over four letters, the following canonical patterns are ranked using only squares of half-length at most two and prior-rank patterns. Digits are abstract distinct letters, and all renamings and reversals are allowed. Gap indices count letters to their left.

| Rank | Pattern | Dead/forcing gap |
|---:|---|---:|
| 1 | 010232 | 3 |
| 2 | 01232 | 2 |
| 3 | 0121 | 1 |
| 3 | 0123 | 2 |
| 4 | 010 | 0 |
| 4 | 012 | 1 |
| 5 | 01 | 0 |
| 6 | 0 | 0 |

The same Python certificate directly tries all four letters at each marked gap. Thus four colors cannot play indefinitely even at p=2; monotonicity in p and q and the upper bounds imply the claimed exact thresholds. For p=1, three letters trivially suffice (avoid at most two neighbors); with two, the adversary can first create adjacent different letters and then request their internal gap.

## Limits and next step

The p=4 invariant fails at p=5: the word 01023204232 avoids all squares through half-length five and abacaba, but gap 3 has no legal insertion preserving both restrictions. The verifier checks this exact counterexample. This is not a disproof of the five-letter full conjecture; it only refutes this particular hereditary strategy. Search for strengthened hereditary invariants using the marked-union operator, or derive a finite rank obstruction from genuine losing factors. No full original-solution count increment. Independent review and comprehensive novelty checking remain pending.
