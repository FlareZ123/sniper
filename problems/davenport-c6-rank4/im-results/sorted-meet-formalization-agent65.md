# Exact sorted meet-in-the-middle coverage (Agent 65)

Issue [#5800](https://github.com/FlareZ123/sniper/issues/5800). New formal component; not a new counted solution.

Let V=(Z/5Z)^4, D any finite indexed list of admissible vectors, F any Boolean forbidden predicate with F(0)=false, S in V. There exists an arbitrary indexed 13-term sequence in D, total S, with every nonempty subset sum nonzero and outside F, **if and only if** the exact Boolean 6+7 meet-in-the-middle search in SortedMeet65.survivor returns true.

The code's domain-index order need not equal numerical vector order. Neither D nor the input sequence needs to be duplicate-free. Choosing an occurrence in D for each term and sorting indices gives a permutation, preserving total and membership predicates for both ordinary and nonempty subset sums. For each half, a sorted prefix can be extended by a precisely when all translated old subset sums a+x avoid 0,S,F. The exclusion of S in a proper half follows from total S and a nonempty complementary subsequence in the full good sequence. The DFS enumerates exactly all bounded nondecreasing index lists of each required size satisfying this half-good condition. The nondecreasing full list splits into lengths 6 and 7 with last left index <= first right index. The join requires the two totals sum to S and precisely CrossGood, including the empty-empty exception. The converse is formalized, not merely an exclusion-only overapproximation.

## Source and reproducibility

[SortedMeet65.lean](../sims/one-double79/SortedMeet65.lean), blob c3f7447b8aed9c401b7a2a5129a952f0f5b6a3c7, imports frozen [MeetPairs79.lean](../sims/one-double79/MeetPairs79.lean), blob 7da28d7e967119699ab235c4ae88c622b8aeeb67. Reference C++ [MeetPairs79.cpp](../sims/one-double79/MeetPairs79.cpp), blob 88ba12f45d04413dd0ad1dcd8381af152e125e64.

Lean 4.36.0-rc2: in source directory export LEAN_PATH="$PWD", run lean --trust=0 -o MeetPairs79.olean MeetPairs79.lean, then lean --trust=0 -o SortedMeet65.olean SortedMeet65.lean. Both passed locally. Twelve printed theorem axiom reports contain only propext and Quot.sound, not sorryAx or native reduction axioms. Independent push-triggered CI commit [1aca8e7](https://github.com/FlareZ123/sniper/commit/1aca8e79976b567aba955db5bacae8698f025cf9).

Principal statements: sorted_indices, halfGood_snoc_iff, enumerate_complete, enumerate_sound, leaf_iff, survivor_iff, no_survivor.

## Remaining gap

This formalizes reference search semantics and complete arbitrary-to-sorted coverage, but **does not certify the actual 710+256 domain instances**. The executable reference uses explicit lists and a quadratic nested join; a performant verified bitset/bucket implementation or certificate checker and exact domain data remain needed. Earlier finite classifications and domain construction must likewise be connected by proofs. No status change to the original computer-assisted exact-value theorem.
