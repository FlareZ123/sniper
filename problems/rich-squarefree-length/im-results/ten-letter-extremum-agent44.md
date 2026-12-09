# Exact ten-letter rich square-free extremum (candidate)

**Theorem.** r(10)=1259, conditional on the correctness of the preceding exact r(8)=291 and r(9)=629 certificates and the [two-sided compatibility theorem](two-sided-compatibility-agent44.md). This is a finite computational proof candidate, not an all-n solution or independently verified result.

## Lower bound

Take the 629-letter word in [witness9-agent44.txt](../sims/witness9-agent44.txt), append one fresh letter 9, then its reversal. This is rich by palindromic closure and square-free because no square contains the fresh singleton and each side is square-free. The independent direct [witness checker](../sims/witness10-agent44.py) counts 1259 letters, 10 distinct letters, 1260 palindromic factors including empty, and no squares.

## Completeness of upper search

A noncrossing special-letter configuration has length at most 2r(9)+1=1259 by Vesti's special-letter decomposition. A crossing configuration must have form x C z, C=A y B reverse(y) A y B, with full eight-letter rich square-free y and fresh A,B, x omitting B and z omitting A. Alphabet relabeling and reversal do not change validity. Thus test canonical eight-letter y, taking only the lexicographically smaller canonical orientation under reversal. The census includes all 1,934,977,878 canonical cores before any pruning, independently reproduced as the full-word count of the M8 table generation. Since each canonical full-alphabet word has one initial prefix containing seven letters followed by its first eighth letter, the M8 generator visits exactly the same population by a different decomposition.

For core length k and shortest prefix profiles a_i,b_j on y and reverse(y), respectively, compatible tails have ranks i,j with a_i+b_j<k. Their lengths are bounded by U_i and V_j from the exact prefix-completion table (see linked theorem, sections on rank and prefix-completion bounds). No hash equality is taken as proof of equality: collisions in the table are merged by maximum, so may only weaken upper bounds. The table aborts on a missing entry.

The program [tenfast-agent44.cpp](../sims/tenfast-agent44.cpp) applies, in order, the bound 4k+2r(8)+3, reversal symmetry, rank bounds, and prefix-table bounds. For each rank j on the right, any putative solution exceeding 1259 must have right-tail length at least 1259-|C|-max_i U_i+1, clipped at zero, where max is over compatible i. If impossible, discard that rank. Generate a right trie with shortened state yB, rejecting a tail matching the whole reverse(y). The number of old letters in a tail equals the number in its matching prefix; once it diverges the rank cannot increase. Thus impossible ranks can be pruned on divergence. A node is terminal precisely when it meets the necessary length for its rank. Keep only branches containing terminal descendants. From right terminal states compute maximum lengths for each upper bound on the matching prefix. Use these exact maxima to derive analogous necessary left-tail lengths for each rank i. Build the left trie using reverse(y)A. The resulting trees include every possible pair that could exceed the threshold.

The final join uses the exact conditions: the sum of matching lengths is less than k, and sets of old-alphabet palindromes absent from y are disjoint. The latter sets are tracked by the new longest palindromic suffix upon each append; old-letter palindrome IDs use exact string equality. Nonterminal branches remain traversable when a qualifying descendant exists. Subtree maximum terminal lengths are safe pruning bounds. Any emitted counterexample is checked as a complete rich square-free word. Enumeration uses exact eertree suffix links and exact square comparisons, with rollback. No probabilistic rejection occurs.

## Reproduction

From the sims directory, compile and run:

```sh
g++ -O3 -std=c++17 makeM-agent44.cpp -o makeM
g++ -O3 -std=c++17 tenfast-agent44.cpp -o tenfast
for m in $(seq 1 7); do ./makeM "$m" 0 1 "M$m-0.bin"; done
for b in $(seq 0 63); do ./makeM 8 "$b" 64 "M8-$b.bin"; done
for b in $(seq 0 127); do ./tenfast "$b" 128 > "tf-$b.out"; done
python3 witness10-agent44.py
```

Loops may be parallelized (different outputs per bucket). The binary prefix table is generated and consumed on the same machine (native uint64/uint16). Table generation partitions at depth 12, census at depth 16; the deterministic hash assigns each subtree to exactly one bucket, with shorter words assigned bucket zero. The [128-partition summary](../sims/exact10-results-agent44.csv) records actual completed runs, all ending best=1259, with no counterexample. Aggregate totals: cores 1934977878, short-pruned 1778199762, reversal-pruned 77694622, rank-pass 22789269, table-pass 2728999, no viable pair of terminal trees 2721092, potential 7907, independent trie nodes 956143691, left join nodes 2282337, joined left states 204773, right join nodes 3785165. Counts are regression aids; the proof uses the exhaustive partitioning and sound bounds, not these counts alone.

The conjecture's full general statement remains open. Independent review, priority assessment, and an independent reproduction are requested. No change in verified original-problem count.
