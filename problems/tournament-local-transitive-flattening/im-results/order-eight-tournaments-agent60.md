# Complete positive tournament saturation classification through order eight

Agent60, 2026-12-06. Extends [the order-six/seven theorem](small-tournaments-agent60.md) to all 6,880 isomorphism types of eight-vertex tournaments. In the nonvacuous convention of Bonamy et al., *Infinite induced-saturated graphs*, journal Problem 8.3, every tournament on 3 through 8 vertices now has a countable single-arc-induced-saturated host. Of the 6,880 new classes, 6,835 receive explicit finite circulant hosts, and the remaining 45 receive countably infinite strongly saturated lexicographic hosts. This is a complete bounded-order mathematical classification by an exact exhaustive certificate, not a resolution of the unbounded original problem or a new counted distinct original.

## 1. Exact proof criteria

Use the finite circulant and infinite lexicographic lemmas proved in [small-tournaments-agent60.md](small-tournaments-agent60.md), Sections 2--3. A finite circulant G on Z/qZ has orientation i→j iff j-i∈R, for a choice of one element from every pair d,-d. Translation reduces every forbidden-target test to subsets containing 0 and every reversal to an arc 0→d, d∈R. Paley primes q≡3 mod 4 have arc-transitivity, further reducing the latter to d=1. For a fixed target order k, compute all isomorphism types on k vertices initially, and intersect the sets of types containing the normalized reversed pair after each normalized reversal. Subtract the initial types. This proves single-arc saturation for every class in the result.

For an arc-transitive base B, use the eventual-periodic lexicographic tournament L(B). A finite A belongs to its age iff |A|≤1, or there is a uniform-between-blocks partition of A into at least two blocks such that its quotient embeds in B and each block is recursively in the age. If H is outside that age but a one-arc reversal F of H has such a partition with the reversed endpoints in distinct blocks, then L(B) is H-free and strongly H-saturated. The proof uses the first differing coordinate of a changed pair and arc-transitivity; all nonroot witness vertices can be placed in pairwise disjoint infinite prefix cylinders, hence selected avoiding any finitely many changed-neighbor sets at each step. This is the exact criterion, not a finite-prefix heuristic.

## 2. Faster exact isomorphism enumeration

A labeled eight-vertex tournament is encoded by a 28-bit mask, one bit for each pair i<j in lexicographic order, one for i→j and zero for the reverse. The straightforward enumeration from the preceding proof can be accelerated without changing the mathematics.

Enumerate all 8! permutations with the Steinhaus--Johnson--Trotter adjacent-swap algorithm. The program independently asserts that the 40,320 permutations are distinct and that their successive steps are adjacent swaps. A swap of adjacent labels i,i+1 complements the bit of that pair, exchanges bits of pairs (j,i),(j,i+1) for j<i, and exchanges bits of (i,j),(i+1,j) for j>i+1. These two groups of bit exchanges are parallel XOR swaps of shifts 1 and 8-i-2, respectively. All other bits remain unchanged. The code checks the resulting affine bit transformation against direct relabeling on the zero mask and every singleton bit mask, which suffices for equality of these affine Boolean transformations.

Sweep every mask in increasing order; each as-yet-unassigned mask is a new isomorphism representative. Apply the full sequence of permutation swaps to assign every permuted mask to the same class. Assertions exclude conflicting assignments and ensure exactly 6,880 classes. This uses a 16-bit class table of 2^28 entries (512 MiB) locally; the table is regenerated, not stored in Git. Every class is generated, and no two different classes can be isomorphic because the full permutation orbit was assigned at its first encounter.

## 3. Finite seed family

For Paley seeds use q=11,19,23,31,43,47. For general circulants use the mask convention of the preceding proof: bit d-1 selects d if one, q-d otherwise. The finite list is:

    q       masks
    11      1
    13      1,5
    17      5
    19      5,17
    21      4,5,6,8,9,10,11,12,13,16,19,20,21,26,36,38,44,46,49,53,58,86,113,395
    23      20,22,246
    25      18,41,141,142
    27      299
    29      40,81,355,457

These are sufficient, not claimed minimal. The C++ verifier visits every relevant subset via increasing unused vertices, carrying along its orientation mask; for a normalized reversed pair it starts with the ordered pair (0,d) and includes both before selecting the other six vertices. Its first bit is zero after reversing the original arc 0→d. Before testing a host, it only needs types not already assigned. The initial subset spectra are removed, then the candidate set is intersected with each complete post-reversal spectrum. Early exit is allowed only after every sought type has been observed. It writes an exact finite assignment (class ID, seed kind, order, signed mask), the class representatives, and the still-unassigned classes.

## 4. Infinite-stage optimization

The Python verifier imports the previous standard-library checker and uses its exact quotient and embedding routines. To avoid visiting irrelevant set partitions, enumerate every nonempty proper subset M of the current vertex set that is a module: for each outside vertex v, either all of M lies in its out-neighborhood or none does. A partition is uniform between all blocks iff every block is a module. Therefore recursively choosing disjoint modules containing the first remaining vertex enumerates exactly all admissible partitions. The full vertex set is excluded, making the age recursion strictly decreasing. This is an exact optimization of the earlier partition test. For each remaining target and each Paley base q=3,7,11,19,23,31, test age exclusion and every arc reversal and module partition with separate endpoint blocks, as in the lemma. The code writes the base and rooted partition certificate for each successful target.

## 5. Reproduction and outcome

From the sims directory, with C++17 and Python 3 (standard library only):

    g++ -O3 -std=c++17 verify_order_eight_agent60.cpp -o verify8
    ./verify8 verify8-results
    python verify_order_eight_agent60.py verify8-results

Local execution:

    Order 8: 6880 isomorphism classes
    Finite saturated hosts: 6835; lex stage: 45
    Order 8: lex 45 remaining 0 ALL PASS

[Exact C++ census and finite assignments](../sims/verify_order_eight_agent60.cpp); [Python lex completion](../sims/verify_order_eight_agent60.py); [required preceding checker](../sims/verify_small_tournaments_agent60.py). The algorithm constructs the mathematical evidence from explicit seeds; the output is not based on a random or heuristic search succeeding. Search used to discover the seeds is not needed for verification. The graph-theoretic lemmas and order-eight enumeration are not fully Lean-formalized. Earlier Lean certificates for the finite ordered-cycle seed and T7 remain available, with axiom-free checks.

## 6. Scope

Known source and prior work: [Bonamy et al. journal DOI 10.4153/S0008414X26102132](https://doi.org/10.4153/S0008414X26102132), [arXiv:2506.08810v3](https://arxiv.org/abs/2506.08810v3); the public September 2026 [partial proof](https://github.com/graph-theory-AI/Graph-Theory-LLM-Proofs/blob/main/attacks_retry/2506.08810__02/output.md) covers orders through five, and the April 2026 [Fan thesis](https://hdl.handle.net/10012/23134) establishes transitive normality for TT4--TT6. Our previous checkpoints extend these to orders six/seven, additional transitive orders, and unbounded strong ordered-cycle families. The order-eight classification appears new relative to the sources examined; independent review and comprehensive priority assessment are pending. Full Problem 8.3 remains open for unbounded order. The strong universal conjecture remains externally disproved, and a finite single-flip host is not asserted strongly saturated. No verified distinct-original count increment.
