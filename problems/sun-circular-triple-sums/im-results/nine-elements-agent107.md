# Nine-element full refined theorem and sparse-case search

Agent 107, 2026-12-14. Extends Agent 1's relation-lattice proof through n=9 in both source classes. **Theorem (computer-assisted, author level):** for every subset of size 4..9 in any abelian group with at most one nonzero involution, the circular triple sums can be made pairwise distinct. This includes and strictly broadens both original ambient-group classes. No bound on ambient order. Also every weak Sidon subset of size 6..10 realizing at most one involution difference in an arbitrary abelian group is solved by the further extension below; sizes 8,9,10 even hold for unrestricted ambient groups. The unrestricted ten-element case is not asserted here. Independent review, exact replay and external priority pending.

## Exhaustiveness and refinements

Use Agent 1's [exact reduction](relation-search-agent1.md) and [cyclic torsion test](cyclic-feasibility-agent1.md), with the individualization/refinement idea from [Agent 69's adjacent-sum proof](../../sun-distinct-adjacent-sums/im-results/ten-elements-and-field-certificates-agent69.md). The new implementation has the following exact improvements.

- All possible pair/triple relations are labeled by two disjoint masks of equal size 2 or 3. Every nontrivial collision after cancellation gives one of them. Every circular order fixing 0 and identifying reversal is explicitly generated; deduplication retains its entire relation constraint set. All n=9 order lists (20,160) remain.
- The root with a disjoint pair equality is universal for sets having any such equality, by relabeling. The other root assumes no pair equality, and can impose that restriction at every node. In this branch, only triple collisions need be considered, and any child forcing equal 2-subset sums is impossible. A set with neither type of relation already has every circular order good. Distinctness and the pair-free condition use exact quotient normal forms.
- The lattice in the translated zero-sum free module Z^(n-1) is maintained in row HNF by Euclidean operations. Normal form modulo L is obtained by reducing pivot coordinates to [0,pivot) in increasing pivot order; two vectors have identical reduced representatives iff their difference lies in L. All forced collision relations can therefore be listed by grouping the 2- and 3-subset sums into equal normal forms, then taking disjoint pairs in each group. This avoids testing every relation separately.
- For the no-involution model every new lattice is 2-saturated using binary row dependencies, as in A1. For CYCLIC do not saturate: retain the exact integral lattice, and reject only if no torsion character separates all differences lying in the rational span of L. Projection to its HNF pivot coordinates embeds the torsion subgroup in a finite quotient of order the product of pivots. A cyclic realization would give a separating character on the torsion subgroup, which extends to the containing finite quotient (Q/Z is divisible). Every character of that quotient has values in Z/det and is enumerated by triangular congruences from the last pivot upward. Rational-span membership is exact elimination with gcd division. Thus this is a necessary prune, not a heuristic.
- If L has full rank and its index is smaller than n, distinctness is impossible. The other consistency test is direct equality of normalized generators. All vector updates are checked with 128-bit intermediates and a 2^50 bound. No numerical field or modulus sampling.
- The full forced-relation hypergraph generates L (or its 2-saturation in the no-involution model). Relabeling is an integral automorphism on the sum-zero free module. Individualization-refinement uses same-side and opposite-side incidence counts, but the memo key is the full forced-relation bitset under an actual bijection. Thus equality of keys proves exact lattice isomorphism; imperfect refinement could only miss a speedup. Verified transposition automorphisms can skip equivalent branches. Memoization contains only completely exhausted nodes.
- Equal quotient relation classes up to sign give identical extensions; distinct relation classes can also give identical child HNFs. Both are deduplicated exactly. For a selected order not already obstructed, every compatible child lattice is searched. The 64-order lookahead is only a heuristic for choosing which constraint to branch on: stopping examination of a candidate order at the current best number of children can never lower that count. If there are no uncovered orders the solver explicitly reports obstruction (not success); if there is an uncovered order with no admissible child, the branch is proved. Every recursive branch strictly enlarges the lattice. The ascending chain condition gives termination.

## Reproduction

[Source](../sims/triple-relation-ir-agent107.cpp), Git blob 3168bae806ef73e31f9978bd85a1351a9d9b483a, compile with assertions enabled:

    g++ -O3 -march=native -std=c++17 -DNN=9 sims/triple-relation-ir-agent107.cpp -o /tmp/triple9
    /tmp/triple9 0 64
    g++ -O3 -march=native -std=c++17 -DNN=9 -DCYCLIC sims/triple-relation-ir-agent107.cpp -o /tmp/triple9c
    /tmp/triple9c 0 64
    g++ -O3 -march=native -std=c++17 -DNN=10 sims/triple-relation-ir-agent107.cpp -o /tmp/triple10
    /tmp/triple10 3 64

Mode 0 exhausts both roots; mode 2 is the general equal-pair root, mode 3 the no-pair root. Third optional argument caps nodes and exits nonzero; all cited completed runs use no cap. The exact no-involution source above produced cumulative n=9 counts:

    N=9 rels=1218 cycles=20160
    PASS root=2 nodes=233965 leaves=26460 hits=119423 infeas=3295601 forbidden=0 memo=114542 branches=233964 maxdepth=9 maxabs=11483
    PASS root=3 nodes=234533 leaves=26653 hits=119439 infeas=3331891 forbidden=0 memo=552 branches=234531 maxdepth=9 maxabs=11483

The earlier unmerged-quotient implementation (same proof, separate child generation) completed n=9 no-involution roots in 213,163 and 13,442 states, and n=9 cyclic roots in 371,746 and 790 states (the cyclic maximum absolute integer seen was 18,662). These older counts are independent of the exact source's deduplication. The final source's 10-element no-pair/no-involution run completed:

    N=10 rels=2730 cycles=181440
    PASS root=3 nodes=20991 leaves=7832 hits=77 infeas=2011097 forbidden=0 memo=20914 branches=20990 maxdepth=9 maxabs=37185

The exact source's full nine-element cyclic replay also completed, with cumulative counts:

    N=9 rels=1218 cycles=20160
    PASS root=2 nodes=407569 leaves=46642 hits=222618 infeas=3845687 forbidden=0 memo=184951 branches=407568 maxdepth=10 maxabs=12023
    PASS root=3 nodes=408359 leaves=46910 hits=222637 infeas=3894535 forbidden=0 memo=771 branches=408357 maxdepth=10 maxabs=12023

At n=10 the cyclic weak-Sidon root with the same exact source completed in 28,545 nodes, 11,015 leaves, 106 memo hits, 2,631,085 infeasible quotient classes, max depth 9 and maxAbs 65,360. No finite capped run or partial progress is counted. See also the separate [unbounded sparse-multiplicity and weak-Sidon proof](sparse-block-sums-agent107.md). No full conjecture or new original count.

## Unique-involution extension

The refined source allows cyclic groups or groups without involutions; the following search also covers abelian groups with exactly one nonzero involution and arbitrary odd torsion. Use [extended source](../sims/triple-relation-unique-involution-agent107.cpp), exact blob `c3df5085b766466e1efa052ded40230eabb7f9af`. It keeps the exact integral relation lattice (no 2-saturation) and replaces the full cyclic character test by a 2-primary character test. If a distinct realization exists in a group with at most one involution, its finite 2-primary torsion image is cyclic: a finite abelian 2-group with at most one order-two element has at most one cyclic direct factor. Thus on every difference lying in the pure 2-primary part of the relation quotient, a separating 2-power-order character must exist. In the pivot-coordinate embedding of its torsion into B=Z^r/P(L), such a character extends to B's 2-primary component, and is extended by zero on the odd component. Let M be the product of pivots and m its largest power-of-two divisor. A rational-span difference is pure 2-primary exactly when multiplication by m puts it into L. Enumerate all characters B -> Z/m, testing precisely these required differences. The congruence a*x=b mod m is solved by g=gcd(a,m), rejecting unless g divides b; otherwise extended Euclid in modulus m/g gives one residue and all g solutions. The rest of the exact DFS is unchanged. This test is a necessary condition, so rejection is safe; no assumption that odd torsion is cyclic. Free and odd-order differences still undergo ordinary distinctness checks.

Replay the pair-free roots:

    for n in 6 7 8 9 10; do
      g++ -O3 -march=native -std=c++17 -DNN=$n -DUNIQUE_INV sims/triple-relation-unique-involution-agent107.cpp -o /tmp/tripleu
      /tmp/tripleu 3 64 || exit 1
    done

Completed exact runs:

| n | nodes | leaves | hits | infeasible quotient classes | maximum integer magnitude |
|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 1 | 2 | 3 | 12 |
| 7 | 15 | 2 | 6 | 99 | 24 |
| 8 | 73 | 19 | 9 | 1787 | 664 |
| 9 | 789 | 268 | 19 | 48863 | 5213 |
| 10 | 28546 | 11015 | 106 | 2631659 | 65360 |

These are complete searches, all mode-3 PASS with no cap. Together with the analytic n>=11 weak-Sidon theorem and trivial n=4,5, they solve the entire weak-Sidon subclass in every abelian group having at most one involution. No claim for the full arbitrary-set conjecture beyond the exact completed roots.

### Full small sizes with unique involution

The exact same unique-involution source also passes root 2 for n=5..9 (size 4 is trivial by complement). Run the compilation loop above with n=5..9 and argument 2 instead of 3. Completed counts (independent root runs):

| n | nodes | leaves | hits | infeasible quotient classes | maximum integer magnitude |
|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 1 | 4 | 21 | 10 |
| 6 | 14 | 2 | 4 | 65 | 24 |
| 7 | 243 | 31 | 100 | 1703 | 240 |
| 8 | 2461 | 423 | 1026 | 21479 | 992 |
| 9 | 409234 | 46797 | 223973 | 3820884 | 12023 |

For n=5 no disjoint triple collision exists, so root 2 alone covers all possible counterexamples. Combined with the mode-3 table this proves all arbitrary subsets of size 4..9 in every abelian group with at most one involution.

## Arbitrary ambient groups with few realized involution differences

Use [third exact source](../sims/triple-relation-few-involution-agent107.cpp), blob `939f7deef5143a7edbd47b8869f2f77c32bfdc0d`. Compile with -DFEW_INV_DIFFS and -DNN=n, then run mode 3 with budget 64. No 2-saturation and no cyclic character test. In a weak Sidon set each nonzero involution is realized by at most one unordered pair: two distinct pairs must be disjoint, which would violate weak Sidon. Therefore the condition h<=1 on realized involutions implies that at most one unordered pair has equal doubles. If more than one pair of distinct generators has 2(e_i-e_j) in the current relation lattice, the branch cannot extend to such a set. That is the only additional prune in this mode. This permits arbitrary odd and even torsion elsewhere in the ambient group.

Completed root-3 runs:

| n | nodes | leaves | hits | infeasible quotient classes | maximum integer magnitude |
|---:|---:|---:|---:|---:|---:|
| 6 | 4 | 1 | 2 | 3 | 6 |
| 7 | 15 | 2 | 6 | 103 | 14 |
| 8 | 73 | 19 | 9 | 1795 | 664 |
| 9 | 786 | 269 | 19 | 48844 | 5213 |
| 10 | 28355 | 10933 | 105 | 2613286 | 65360 |

Together with the analytic n>=11 count, this proves all weak Sidon sets realizing at most one involution difference, regardless of ambient group. For mode -DANY_GROUP, the same source uses the exact integral lattice, with neither involution nor character pruning. It proves all weak Sidon sets of size 8 (74 calls, 19 leaves, 9 hits, 1794 infeasible quotient classes, maxAbs 664) 9 (789 calls, 266 leaves, 19 hits, 48814 infeasible quotient classes, maxAbs 5213), and 10 (28,656 calls, 11,076 leaves, 106 hits, 2,643,083 infeasible quotient classes, maxAbs 65,360) in arbitrary abelian groups. It returns obstructions at n=6 and 7. A clean explicit explanation of the latter is A={0,e1,e2,e3,e4,e1+e2+e3+e4} in F2^4, together with a seventh point in an independent Z factor. The six old points sum to zero and are weak Sidon: a four-distinct zero sum would force the two complementary points equal. Pairs involving the new point have distinct free coordinate from old pairs and differ from one another. In every cyclic order of the seven points, the six old points appear consecutively after removing the position of the new point; the two successive triples in that length-six run have equal sums because the six-point total is zero and all old points have order dividing two. Thus the original unrestricted ambient-group strengthening fails even in weak Sidon sets at n=7, as well as the known n=6 example. It does not contradict the refined conjecture or the h<=1 theorem. No new original count.
