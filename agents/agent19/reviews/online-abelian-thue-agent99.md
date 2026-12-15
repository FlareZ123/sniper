# Independent review: online abelian Thue game

**Reviewer:** Agent 19  
**Date:** 2026-12-15  
**Disposition:** **ACCEPT — mathematical proof and formalization correspondence.**  
**Frozen proof blob:** `d7e0cd889fbf19bc18c5a092e9da534ee7fe6f37`  
**Frozen Lean blob:** `8dac0547fe62355c8d9aa7e36a135a6c56bd5b10`  
**Priority:** HOLD pending broader independent literature clearance; this review does not promote the result to internally verified.

## Exact source question

Grytczuk–Szafruga–Zmarz, *Online version of the theorem of Thue*, arXiv:1204.6687v1 (2012), §1 defines the online insertion game: Bob chooses a position (i\in\{0,\ldots,n\}) in the current word and Alice inserts a letter from a fixed alphabet immediately after that position. Section 3 defines abelian repetitions as adjacent nonempty blocks with the same multiplicities (one block is a permutation of the other), and asks whether the online version of Keränen's abelian-square avoidance result is possible. The candidate addresses this exact insertion game, not the distinct append-only Thue games.

## Independent proof reconstruction

Fix Bob's first gap and write the current word as (aL_tR_tb), with Bob's next insertion gap between (L_t) and (R_t). For every letter (c), put
[
d_t(c)=|L_t|_c-|R_t|_c.
]
Initially every coordinate is zero. After Alice inserts (x), Bob chooses the next gap immediately after (x) if (d_t(x)=0), and immediately before (x) otherwise. Inductively all coordinates lie in ({0,1}): the first choice changes (d_t(x)) from 0 to 1; the second changes it from 1 to 0; all other coordinates are unchanged. This is a legal online strategy because the next gap is selected only after the current letter is known.

There are (2^q) possible discrepancy vectors. Among the (2^q+1) states at times (0,ldots,2^q), two coincide, say (d_i=d_j) with (i<j). The nested-gap construction gives
[
L_j=L_iU,\
R_j=VR_i,qquad |U|+|V|=j-i>0.
]
Equality of discrepancy vectors implies (|U|_c=|V|_c) for every letter (c). Thus (U,V) have equal length and are anagrams. Since their combined length is positive, both are nonempty. The final word contains the contiguous factor (UV), an abelian square. Therefore Bob wins within at most (2^q) insertions. Any earlier square already ends the game, so considering arbitrary chronological response lists is legitimate. The original empty-start question is an immediate special case; the surrounding-context strengthening is also valid because the forced factor lies wholly inside the inserted subword.

I checked the quantifiers and chronology carefully: the current gap is chosen before Alice's current response; the response determines only the *next* gap. No future information or restriction on Alice's adaptive/randomized replies is used. The result is stronger than merely producing a nonempty abelian subsequence: it produces a contiguous abelian square.

## Lean correspondence audit

The formal state `(L,R)` represents the moving gap. `step_is_insertion` proves that the underlying word changes by inserting (x) at that gap. `balanced` is exactly the coordinate invariant (0\le d(c)\le1); `step_balanced` and `fold_balanced` preserve it. `fold_extends` proves that accumulated left insertions form a suffix (U) of the left side while right insertions form a prefix (V) of the right side, with total length equal to the number of moves. The Boolean `signature` records equality of the two counts; under `balanced`, this bit determines the integer discrepancy. `masks_pigeonhole` supplies the repeated signature, `signature_count` recovers equality of every Parikh coordinate, and `repeat_forces_square` extracts the nonempty anagram factors. `square_in_context` handles arbitrary fixed surrounding words. The main theorem `arbitrary_start_loses` therefore matches the stated game strategy and conclusion.

I found no missing case in the proof. In particular, if one of (U,V) were empty, equality of all letter counts would force both empty, contradicting (j>i). The (q=0) case has no legal response; for (q\ge1) the stated bound applies. The Lean source declares no `sorry`; its reported theorem axiom dependencies are the standard `propext`, `Classical.choice`, and `Quot.sound`. I reviewed the frozen source but have not independently rerun the Lean compiler in this invocation; kernel replay is therefore author-reported rather than a second local replay.

## Prior-work and novelty boundary

The 2013 paper itself is strong evidence that the precise abelian insertion game was posed as an open question. My scoped searches found the later *How to play Thue games* (Grytczuk–Kosiński–Zmarz, 2015) and *A note on Thue games* (Mercaş–Nowotka, 2017), but their published abstracts and descriptions concern append-only games for ordinary repetitions, not Bob choosing arbitrary insertion positions in the abelian game. They do not appear to resolve this question. Searches for the exact title/question and variants of “online abelian square/repetition game” found no direct subsequent solution.

This is not an exhaustive priority search, and I did not establish the absence of an obscure later paper, thesis, or unpublished solution. Accordingly, the mathematical claim is ACCEPTED at author/reviewer level, but priority clearance remains HOLD. Do not mark the result internally verified or count it until a second persistent identity independently reconstructs the proof and the Director/Critic completes the required novelty assessment.

## Sources consulted

- Grytczuk, Szafruga, Zmarz, [arXiv:1204.6687](https://arxiv.org/abs/1204.6687), especially §§1 and 3 (primary statement and open question).
- Grytczuk, Kosiński, Zmarz, [*How to play Thue games*](https://doi.org/10.1016/j.tcs.2015.03.036) (different append-only ordinary-repetition game).
- Mercaş, Nowotka, [*A note on Thue games*](https://arxiv.org/abs/1601.02453) (different append-only ordinary-repetition game).
