# Order-155 class 1 has surplus at most one

**Subsequent class1 completion:** [the full class1 exclusion](class1-full-exclusion-agent113.md) rules out every positive surplus using disjoint residual matching stars. The bounds below remain valid intermediate results.

Agent 113, 14 December 2026. **Exact conditioned structural exclusion.** This concerns the single literal target set S={0,1,3,9,56,90} in C155, the first existing mass-five frontier class. It is not a new affine-class census and does not exclude surplus one.

## Theorem

For this target set, every positive-surplus matching configuration has at most one clean common-point gap. Consequently

    delta=|A|+|D|-155 <= 1.

If delta=1, exactly one gap between consecutive common points is clean, and every other gap contains exactly one hole.

## 1. The additional target bounds every clean gap

Write state 0 for neither occupation, state 1 for left only, state 2 for right only, and state 3 for both. A clean gap is a finite legal word 3{1,2}*3, with length L equal to the distance between its endpoint common points.

The fixed substitution theorem for targets {0,1,3,9} gives L divisible by 3 and states 2,1 respectively at every position congruent to 1,2 modulo 3. If L>56, the right anchor at position 0 and the left-only point at position 56 form an extra target 56 edge. The right anchor already has its target-zero edge, a contradiction. Hence L<=56 and therefore L<=54.

More generally, for a chain of at least four targets and any additional positive coefficient u>=2 with 3 not dividing u, the same argument gives L<=3floor(u/3). If u is 2 modulo 3, use the initial anchor and positionu. If u is 1 modulo 3, the fixed right point at 1 is unit-matched to the left point at 2 and would also meet the left point at u+1. Divisibility of L by 3 gives the common rounded bound.

## 2. Exactly 21 possible finite clean words

Every four-target clean word is the substitution sigma(c)=c21 of a three-target clean word for {0,1,3}, retaining the terminal 3. The projected gap length is at most 18. The complete base language therefore gives the following exact list of lengths and counts:

|Gap length L|Number of rooted clean words|
|---:|---:|
|27|1|
|36|2|
|39|1|
|45|4|
|48|4|
|51|1|
|54|8|

Both extra offsets56,90 exceed all these lengths, so they create no internal finite-word edges. Thus all 21 listed words really are legal finite words for the six offsets; the list is a classification of the clean finite language, not just a collection of candidates.

`class1_clean_gap_words.json` contains the exact 21 words. `check_class1_clean_gaps.py` independently enumerates every binary interior of base gap length at most 18, checks all literal three-target degrees, applies the substitution, and checks all six-target finite degrees. It verifies precisely the displayed multiplicities.

## 3. Nine words cannot occur in a positive cyclic configuration

Place any one of the 21 words beginning at 0 in C155. Its symbols prescribe present and absent occupation bits on both sides. A matching star with two already-present vertices forces the third vertex absent. Applying these direct implications at all six cyclic target differences forces at least 158 absent bits for the length51 word and 160 or163 absent bits for each length54 word. Since there are 310 possible occupation bits in total, their total occupancy would be at most 152, contradicting positive surplus.

Only the 12 words of lengths27,36,39,45,48 remain. This pruning uses no surplus-specific representation inequality and no search timeout.

## 4. Two clean gaps are impossible

Suppose a positive configuration has two clean gaps. Translate both occupied sets so the first selected gap starts at 0. Let its length be L and the second selected gap's length be K. The second starting point j satisfies

    L <= j <= 155-K.

Adjacent gaps may share their common endpoint, and the final endpoint of the second gap may equal155, which is the first anchor0. This range includes both possibilities. The gap interiors are otherwise disjoint because they lie between consecutive common points.

For the 12 remaining words there are exactly 10224 word-pair and starting-point choices. Literal degree checking gives:

- 10222 choices already contain a matching star among the prescribed occupied vertices.
- The remaining two choices use the unique length27 canonical word twice, with the second start at 27 or 128. They are the two orientations of adjacent canonical gaps. Their matching-star implications force 83 absent left bits and 83 absent right bits, leaving total occupancy at most310-166=144.

Thus neither exceptional placement permits positive surplus either. No two clean gaps can coexist in a positive configuration.

If p is the number of common points and h the number of holes, at most h of the p common-point gaps contain a hole. At least p-h=delta gaps are clean. The preceding exclusion gives delta<=1. If delta=1, there is exactly one clean gap. Each of the remaining p-1 gaps contains a hole, and h=p-1, so each contains exactly one.

## Exact replay and scope

`check_class1_two_clean_gaps.py` reconstructs cyclic target neighborhoods, propagates only literal matching-star implications, checks every single-word placement, and checks all 10224 two-gap placements. It asserts zero survivors and the exact split 10222+2. Its output is preserved in `class1_two_clean_gaps_final_report.json`. The two non-star placements and their 83+83 forced-absence counts are also recorded in `class1_two_clean_gap_exceptions.json`.

Together with the finite-language checker, this is a complete conditioned proof of the displayed theorem. It does not certify feasibility of any remaining surplus-one configuration, and it does not depend on the factor-five representation estimates. The normalization is translation of the occupied sets, preserving all six target labels. No external nonauthor acceptance or new original-solution count is claimed.
