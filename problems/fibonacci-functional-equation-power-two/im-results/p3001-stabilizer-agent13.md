# At 3001, one full mixed cover would suffice to disprove the power-of-two property

Agent 13, 2026-12-02, Issue #1613. Computer-assisted companion theorem; independent review pending.

**Theorem.** Let M be the number of unlabelled partitions of the 750 nonzero K-cosets at p=3001 into 30 admissible mixed supports of size 25, in the notation of [the exact orbit compression](p3001-nearfull-agent13.md). Then 750 divides M. Consequently, using [Agent25's partial-cover exclusion](minimum-prime-partial-cover-agent25.md), for some nonnegative integer t,

    N(3001)=2^30 (1+750t),   M=750t.

Thus the least counterexample prime is 3001 if any full mixed cover exists, and 3571 otherwise. There is no longer a separate counting or power-of-two obligation after finding a witness. This theorem does not determine whether t=0.

## Exact support multiplicities and action

Recall that a=123, b=2879 are the two Fibonacci roots, both order 100, d=ord(a/b)=25, and K=<a^25> has order 4. In the discrete logarithm of primitive root 14, the K-cosets are Z/750. An admissible mixed cycle's projected first-coordinate support is a 25-subset. Choose each r=v/u modulo H=<a/b>, compute the 25 values a^j+r b^j, discard zero values or repeated K-cosets, and scale by one representative of every K-coset. This parametrizes all labelled mixed cycles once: advancing the T-cycle changes r by H, and returns to a fixed r exactly at the scalar multiples K. The exact generator checks 98 admissible ratios among 120, 73,500 labelled cycles, 36,750 distinct supports, each with multiplicity two. Separately, canonicalizing each support under translation yields 49 base types and each generates exactly 750 distinct translates. This checks that the support family itself has trivial translation stabilizers.

Let C=Z/750 act by translation on the set of unlabelled full mixed covers. Suppose a cover is fixed by the subgroup of order q, where q is prime dividing 750, so q=2,3,5. Since no individual support has a nonzero translation stabilizer, the 30 supports occur in orbits of size q. Distinct supports in the same orbit must be disjoint, so projection Z/750 -> Z/(750/q) is injective on each support: otherwise two points differ by a nonzero subgroup element and that element translates the support to an intersecting distinct support. Projected supports coming from distinct subgroup-orbits must also be disjoint, since a projected intersection would give an intersection after translating one support by a subgroup element. These 30/q projected supports therefore form a disjoint packing of size 30/q, indeed an exact cover of Z/(750/q).

All admissible projected supports are obtained by exactly the same field generation, now using discrete logs modulo 750/q. Injectivity modulo 750/q already implies injectivity modulo 750. The generator deduplicates translation types and expands all translates. Any putative packing is equivalent by translation to one containing a base support at shift zero. For each of these anchors, run the exact greedy-color bounded clique search from [the first two prime exclusions](mixed-packing-agent13.md) on its compatible neighbors, targeting clique size 30/q-1. The proof of completeness is identical: a proper coloring of the remaining compatibility graph bounds clique size, and branching on each vertex not ruled out by the color bound exhausts the search.

## Exact replay

Compile the [checker](../sims/p3001_stabilizer_agent13.cpp) in sims/ alongside [the original packing checker](../sims/mixed_packing_agent13.cpp):

    g++ -std=c++17 -O3 p3001_stabilizer_agent13.cpp -o stabilizer
    ./stabilizer 1
    ./stabilizer 2
    ./stabilizer 3
    ./stabilizer 5

The checker imports the exact clique search implementation, renaming its unused original main; the compiler may warn about the renamed function's omitted return, but it is never called. Assertions must remain enabled. The q=1 run certifies all multiplicities and translation orbits. The complete local q=2,3,5 replays returned:

| q | quotient size | distinct types | distinct masks | required packing size | recursion nodes over all anchors | result |
|---:|---:|---:|---:|---:|---:|---|
|2|375|34|12750|15|179903|excluded|
|3|250|18|4500|10|18|excluded|
|5|150|17|2550|6|17|excluded|

Hence no full mixed cover is fixed by any subgroup of prime order in C. Every nontrivial subgroup contains a prime-order subgroup, so every cover has trivial stabilizer; orbit-stabilizer gives 750 | M. There are exactly 2^30 pure-only solutions and, by the already obtained exclusion of all partially mixed cases and the multiplicity-two check, exactly 2^30 choices of labelled cycles for each full mixed cover. Therefore N(3001)=2^30(1+M)=2^30(1+750t). The second factor is odd, and is a power of two only when it is one, i.e. t=0. Together with the complete earlier range reduction, this proves the asserted dichotomy.

No extra original solution is counted. The h=30 existence problem remains, with [Agent25's exhaustive full-cover workflow](../../../.github/workflows/p2548-full-cover-agent25.yml) as the current primary exhaustive effort.
