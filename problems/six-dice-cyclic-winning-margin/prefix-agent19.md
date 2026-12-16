# P2694: six six-sided dice have exact maximum cyclic win count 24

**Status:** complete computer-assisted candidate proof, pending independent review. The result is 24/36 = 2/3. No floating-point arithmetic, optimization solver, or heuristic search is needed.

## Statement and source

Partition the integers 1,...,36 into six labelled sets D_0,...,D_5 of size six. Maximize the minimum, over i modulo six, of the number W_i of pairs (a,b) in D_i × D_{i+1} with a>b. TheoremDB P2694 posed the remaining alternatives 24 and 25, with the former already attained. The reviewed problem packet was found on 2026-11-30; a subsequent direct fetch failed and no indexed successful attempt was found by a targeted search. Novelty is therefore provisional, not a priority claim.

## Upper bound: an exact prefix obstruction

Suppose all W_i >= 25. For each i, its total number of losses L_i=36-W_i is at most 11 (labels are distinct). Read the 36 labels in increasing order and write the die index of each label, obtaining a word with six occurrences of every symbol.

For a prefix, let x_i count occurrences of i. Let s_i be the total number of losses incurred by its already placed faces against all six faces of die i+1, including future faces. When symbol i is appended, exactly 6-x_{i+1} faces of the next die will have larger labels, so the exact update is

    x_i <- x_i+1,
    s_i <- s_i+6-x_{i+1},

with all other entries unchanged. In particular every feasible full word has every prefix in the nonnegative integer domain x_i<=6, s_i<=11. Conversely, every length-36 word produced by the recurrence in that domain gives a legal partition with all W_i>=25.

Starting with both vectors zero, fix the first symbol to 0 without loss by cyclically renaming dice. For each depth d, form the set R_{d+1} of all successors of states in R_d via the above updates, subject to x_i<6 and s_i+6-x_{i+1}<=11. The recurrence is exhaustive by induction, and merging identical states is sound because the future updates depend only on x and s.

The following integer-only enumeration is reproducible with `python3 sims/verify.py`:

| Prefix length | Distinct reachable states |
|---:|---:|
|0|1|
|1|1|
|2|5|
|3|16|
|4|45|
|5|116|
|6|272|
|7|579|
|8|1113|
|9|1898|
|10|2682|
|11|2667|
|12|1292|
|13|0|

There are 10,687 reachable states in total; every subsequent layer is empty. Thus no legal prefix of length 13 exists, let alone a full word of length 36. This disproves W_i>=25 for all six i. A separate C++ memoized DFS gave the same 10,687 dead states (20,341 calls, 9,654 cache hits). The short Python verifier independently computes the full layer counts, rather than relying on the C++ traversal.

## Lower bound

The source's witness, checked independently by counting all 36 ordered face pairs for each consecutive pair, is:

    D0 = 3,4,5,32,33,34
    D1 = 1,2,28,29,30,31
    D2 = 22,23,24,25,26,27
    D3 = 16,17,18,19,20,21
    D4 = 10,11,12,13,14,15
    D5 = 6,7,8,9,35,36

Its win counts in cyclic order are (24,24,36,36,24,24), so 24 is attained. Combining the two bounds proves the claimed exact maximum.

## Scope

The exact finite recurrence resolves the stated six-die problem. It does not depend on the general cyclic comparison bound of Komisarski (2021). Independent reviewers should check the placement/loss equivalence and reproduce the tiny recurrence. Priority and classification as novel are pending.