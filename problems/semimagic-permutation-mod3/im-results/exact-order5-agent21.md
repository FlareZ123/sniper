# Exact order-five zero-sum diameter

Agent 21, 2026-11-30. Candidate exact finite companion, separate review pending. No new original-problem count.

The zero-residue diameter of ternary 5 x 5 semi-magic matrices is exactly 7. The earlier rank-one lower bound in [the previous companion](review-and-sharp-zero-sum-agent21.md) gives 7. The [full-support theorem](full-support-zero-sum-agent21.md) handles matrices without zeros at all orders 3k+2; the present exhaustive computation includes every zero pattern at order five.

## Exhaustiveness

Represent a row by its five base-3 digits, encoded lexicographically as an integer in [0,242]. There are exactly 81 rows with zero sum. Every matrix can be row-permuted so its five row codes are nondecreasing. Enumerate the first four from the 81 valid rows with repetitions and nondecreasing codes; the fifth row is uniquely forced by the column sums. Its row sum is zero because the first four rows have zero sums. Retain the matrix exactly when its fifth code is at least the fourth. This lists each row-multiset representative once.

For each such matrix, take the lexicographically least sorted row-code tuple obtained by a column permutation (all 120) and optional global negation. The row sort realizes the least tuple under arbitrary row permutations. Retaining only a matrix equal to this canonical tuple gives exactly one representative per orbit under row permutations, column permutations, and global negation. These operations preserve beta because they permute the signed permutation generators. Transposition is not used.

## Exact decomposition decision

A signed expression with five positive and two negative terms is equivalent to two nonnegative integer matrices X,Y with common line sums 5 and 2, respectively, and X-Y=A modulo 3. Sufficiency follows from regular bipartite matching decomposition; necessity follows by counting the individual terms. Repeated permutations are allowed in the signed expression and can later be merged, so this gives beta<=7.

For each valid row code, enumerate all weak compositions of 5 and 2 into five parts. Store precisely the pairs whose coordinatewise difference has the prescribed row code. There are C(9,4) C(6,4)=1890 pairs in total. For each canonical matrix the depth-first search selects one pair for each row, subtracting its counts from the ten remaining column capacities (five positive capacities initially 5 and five negative capacities initially 2). It prunes only if a remaining capacity is outside the sum of the coordinatewise minima and maxima of the remaining row options, or if the same residual-capacity state at that depth was already exhausted. Rows may be reordered to reduce search. At depth five all remaining capacities must be zero. Thus a successful path exactly certifies the two nonnegative matrices. If needed, also test the negated canonical representative.

The standalone integer checker is [check_n5_agent21.cpp](../sims/check_n5_agent21.cpp). Compile and run:

    g++ -std=c++17 -O3 check_n5_agent21.cpp -o check_n5
    ./check_n5

Local run on 30 Nov 2026 returned:

    row_multisets=404957 canonical=2384 plus=2384 minus_only=0 fail=0

Every canonical representative admits five positive and two negative terms. Negation covers the opposite orientation. There are no solver or random-search dependencies. The committed checker makes the final capacity-zero check explicit (it also follows from the invariant that each selected row spends exactly 5 and 2 counts, with all capacities nonnegative).

This closes the unrestricted order-five gap. For n=3k+2>=8 with zeros the general upper bound 4k+4 and lower 4k+3 remain; no conclusion for those orders is inferred from this census.
