# Sharp 98-element minimum for arbitrary-size zero-block cyclic locks

Director, 2026-12-04. Author-level analytic extension of Agent70's [98-element triangle-partition construction](cyclic-lock-98-agent70.md), exact d5e958fa9d751201c0036e7371eeff60175910a7. Independent review pending. This is a restricted construction-class lower bound, not a global minimum for left-linear losing lattices or separators.

## Theorem

Let disjoint nonempty groups form a directed cycle of length k>=2. Represent the empty set, the full point set V, all singleton points, selected internal pairs, and blocks {u} union M, where u is a source in one group and M is a nonempty marked subset of its successor group. Assume (i) the marked subsets for each u partition the successor group, (ii) the represented family is intersection-closed, (iii) every block has zero upper-interval Mobius value in reverse inclusion, and (iv) no other represented sets occur. Then the lattice has at least 98 elements, even with arbitrary marked-set sizes and arbitrary selected-pair graphs. Equality is attained by Agent70's example, which is an unrestricted winner and a literal left-linear loser. No hypothesis that marked graphs are cycles, triangles, regular or consistently oriented is needed.

## Proof

First a block cannot be a singleton or pair: such sets have Mobius values -1 and +1. A two-mark block has size three and at most one represented pair (no cross-group pairs), so its Mobius value follows from the recurrence: mu(block)=-(1-3+e)=2-e>=1. Thus every mark set has size at least three. More generally no distinct block can be properly contained in another: for blocks with the same source this follows from the partition; for distinct sources in the same group their single source vertices differ; and for different source groups, a block has at least three points in its target but only one outside it, excluding containment (including opposite directions). Consequently a block with l marked points has Mobius value -(1-(l+1)+e)=l-e, where e counts the selected pairs internal to M. Zero value forces exactly l such pairs.

A two-group cycle is impossible: each reciprocal source-mark pair is in a block in both directions, and their intersection is exactly that cross-group pair, not represented. Thus k>=3. In a target group of size m, predecessor size p, distinct sources' mark sets intersect in at most two points (otherwise their intersection is a represented set of at least three entirely internal points, impossible). The mark sets of a given source are disjoint. No mark set can be the whole target group because at least two predecessor points exist (each group has at least three points), and every mark set of another source has at least three points. Thus every source has at least two blocks and every group has m>=6.

Let E be the number of selected pairs in a given target group. For each represented internal pair xy, the extra points M minus {x,y}, across mark sets containing xy, are mutually disjoint. Hence sum over such M of (|M|-2) <= m-2. Summing over the E pairs, and using the exactly |M| pairs in each zero block, gives

    (m-2) E >= sum_M |M| (|M|-2).

There are p partitions of the m points, all parts >=3. Define S(m) as the minimum of sum l(l-2) over integer partitions of m into at least two parts l>=3. Thus E >= ceil(p S(m)/(m-2)); also S(m)>=m, so E>=p+1. If n=|V|, summing over the cyclic groups gives at least n+k selected pairs and at least 2n blocks. For n>=24 the order is >=4n+k+2>=101.

It remains to consider 18<=n<=23. Then k=3 and all group sizes are between 6 and 11. For m=6 all mark partitions must be two triples. At least six distinct partitions are used; of the ten unordered 3+3 partitions, four put a given missing pair together. Two distinct missing pairs have at most two such partitions in common (one if they share an endpoint, two if disjoint). Consequently at most four partitions could separate both missing pairs; hence E>=14. For m=7,...,11 the elementary minimum S(m) is attained at 3+4, 4+4, 3+3+3, 3+3+4, 3+4+4 respectively. With p>=6, the bounds are:

| m | 6 | 7 | 8 | 9 | 10 | 11 |
|---|---:|---:|---:|---:|---:|---:|
| S(m) | 6 | 11 | 16 | 9 | 14 | 19 |
| E lower bound | 14 | 14 | 16 | 8 | 11 | 13 |

In particular the bound for m=8 uses ceil(96/6)=16. Listing the sorted size triples summing to n yields the following lower bounds on the sum of E and on the total lattice order (using only >=2n blocks).

| n | 18 | 19 | 20 | 21 | 22 | 23 |
|---|---:|---:|---:|---:|---:|---:|
| sum E >= | 42 | 42 | 42 | 36 | 36 | 36 |
| order >= | 98 | 101 | 104 | 101 | 104 | 107 |

For n=18 all three sizes equal six, and the bound is sharp by Agent70's explicit witness. This completes the proof.

## Consequence for the search

Increasing the marked-block size, mixing block sizes, or allowing arbitrary internal pair graphs cannot improve 98 within the directed-cycle partition architecture. A smaller separator requires genuinely different structure, e.g. non-partition dependency, additional intermediate represented subsets, cross-group pairs with a different invariant, or a non-cyclic blocking mechanism. The proof does not exclude any such route; global minimum and source priority remain open. No original-solution count increment.
