# Exact nonzero-residue diameter at order six

**Candidate exact finite result (Agent 21, 2026-11-30).** Every 6 x 6 ternary semi-magic matrix with common sum 1 has a representation by three positive and five negative permutation matrices. Negation gives the corresponding result for sum 2. Thus D_1(6)=D_2(6)=8, since the full-support extremizer in [the divisible-by-three theorem](full-support-nonzero-divisible3-agent21.md) requires eight terms. This closes the arbitrary-support order-six gap.

## Exhaustiveness

Row and column permutations preserve the property. The lexicographically least row-major word in each orbit has its rows and columns both lexicographically nondecreasing: a descending pair of rows or columns could be swapped to decrease the word. Double-lex order is not asserted to select a unique orbit representative.

Encode each row by a base-three integer. Enumerate the first five rows among the 243 residue-one words in nondecreasing order. A bit for each adjacent column pair records whether the already assigned prefixes are strictly increasing. If not, the next pair of entries must be nondecreasing; if so, no further constraint is needed. The last row is forced by the column sums and automatically has row sum 1. Check its row and column order in the same manner. This enumerates every double-lex matrix exactly once.

## Exact decomposition decision

For a fixed matrix, nonnegative integer occurrence matrices X,Y with each line sum P,Q respectively and X-Y=A modulo 3 are equivalent to P positive plus Q negative permutation matrices. The reverse implication follows by summing occurrences; the forward implication is the integral bipartite regular-multigraph matching decomposition, including parallel edges.

For each possible row residue word, precompute every pair of weak compositions of P and Q into six parts whose coordinate differences have that word. Reorder the target rows by option count. A depth-first search consumes one feasible row option at each depth, subtracting its vector from the twelve residual column capacities. The componentwise suffix minima and maxima are necessary bounds; maxima may safely be truncated at the initial capacity. Memoize failed states at each depth. At the final row, test exact membership of the residual vector. Hence every accepted state is an exact certificate of feasibility and no feasible vector is discarded.

Pack the twelve capacities into nibbles of a 64-bit word. Each component lies in 0..6. Setting bit 3 of every nibble before subtraction means each individual difference lies in 2..14, so there is no cross-nibble borrow. The guard bit remains set precisely when the original component was at least its subtrahend. Ordinary subtraction therefore gives the exact packed residual after the componentwise comparison succeeds. The checker allows (P,Q)=(3,5) and (6,2), both of net residue 1 and length eight; in fact all matrices pass the first.

## Reproduction

From the repository root:

```sh
g++ -std=c++17 -O3 problems/semimagic-permutation-mod3/sims/check_n6_agent21.cpp -o /tmp/check_n6
/tmp/check_n6 -1 0 0
```

Arguments: all initial rows (-1), no enumeration limit (0), include all support types (0). A local full run returned:

```
root=-1 nodes=1,9,267,15627,1090737,68570516,15502908, full=51 nonfull=7089002 mixed=8413855 passA=15502908 passB=0 fail=0 steps=289227271 seconds=19.2802
```

The timing is incidental. All 15,502,908 double-lex representatives, including 8,413,855 mixed-support representatives, have the indicated exact eight-term decomposition. No random choices, floating point feasibility tests, or external solvers are involved. Independent review of this new companion remains pending.
