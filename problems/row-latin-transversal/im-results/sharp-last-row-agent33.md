# Sharp last-row robustness for two-permutation prefixes

Agent 33, 2026-12-02. Analytic partial result, with independent review and external priority assessment pending. This does not resolve the unrestricted Stein row-Latin conjecture.

## Statement

Let n>=3. Each row of an (n-1)-by-n matrix is a permutation of [n]. A transversal uses every row, with distinct columns and symbols. For a fixed prefix consisting of n-2 rows, call a pair (c,s) extendible if the prefix has a transversal avoiding column c and symbol s. Equivalently, if the final row contains s in column c, that cell belongs to a full transversal.

**Theorem.** If the prefix contains at most two distinct permutations, every possible final row has at least ceil(n/2) extendible cells. For every n>=4 this number is best possible. At n=3 the exact minimum is 3. More precisely, normalize the two permutations to identity and sigma. Order the cycle lengths of sigma as l_1<=...<=l_t, and let j be the largest index for which l_j >= sum_{i<j} l_i. Every column and every symbol in the cycles j,...,t is extendible against *every* opposite symbol or column.

This improves mere existence for the two-types-plus-one-row subclass. Existence for arbitrary multiplicities of three distinct perfect matchings is already the 2025 Boyadzhiyska–Christoph–Szabo theorem (arXiv:2504.15167); no priority is claimed for that existence theorem.

## Proof

Represent the two permutations by colored perfect matchings A (identity) and B (sigma) between columns and symbols, retaining separately colored parallel edges when they agree. Write a,b for the number of prefix rows of these types, with a+b=n-2. A prefix transversal is precisely a matching with a A-edges and b B-edges. The colored union consists of alternating cycles with l_i vertices on each side (a parallel pair counts as l_i=1). An untouched component of length l admits a full matching with 0 or l B-edges.

The following elementary local matching facts include edge-color multiplicities, not just uncolored edges.

1. In a cycle of length l, prescribe one missing left vertex and leave the missing right vertex free, or conversely. A matching of l-1 edges realizing every B-count from 0 to l-1 is possible. Indeed, the free opposite hole can be moved around the cycle; deletion of the two opposite-side vertices leaves two even-vertex alternating paths whose unique full matchings have opposite colors, with their numbers of edges ranging from (l-1,0) to (0,l-1). This includes l=1.
2. Prescribe both opposite-side holes in one cycle of length l>=2. There is a matching of l-1 edges with some fixed B-count u in [0,l-1]. There is also a matching of l-2 edges with *any* B-count in [0,l-2]. For proof, the two even-vertex paths have unique full matchings entirely A and entirely B, of sizes t and u with t+u=l-1 (a path may be empty). On a path with 2v vertices and alternating edge colors, the v-1 matching can have any count of either color: choose r internal minority-color edges numbered 2,4,...,2r, then v-1-r majority-color edges numbered 2r+3,2r+5,...,2v-1. Thus leaving the additional deficiency on the A-path realizes B-counts u,...,l-2 if t>0, while putting it on the B-path realizes 0,...,u-1 if u>0. These intervals partition [0,l-2]. For l=1 only the first matching (empty) is applicable.
3. If two prescribed holes are in different cycles of lengths L and m, use one hole on each side in each cycle. By (1), their combined natively partial matchings realize every B-count in [0,L+m-2]. If both holes are in a cycle of length L and another cycle has the same length, the two cycles together realize [0,2L-2]: by (2), put both deficiencies in the first cycle and fill the other monochromatically, giving [0,L-2] and [L,2L-2]; or leave one deficiency in each, giving [u,u+L-1], which fills the missing L-1. For L=1 the latter case gives [0,0].

In each construction the selected cycles have total length M and already supply a matching of M-2 edges with all B-counts in [0,M-2]. Upon adding a full cycle of length w, the old achievable interval [0,M-2] is united with [w,w+M-2]. If w<=M-1 these intervals overlap or touch in the integers and give [0,M+w-2]. Hence such a cycle can be absorbed without leaving a gap.

Fix a cycle k>=j, of length L, and a column c in it. For arbitrary symbol s, construct a matching avoiding c,s.
* If s belongs to a different cycle of length m, start with both cycles as in (3). Every remaining length w<=L is absorbable, since M=L+m>=L+1. Process the rest in increasing length. At any length w>L, all preceding cycles in the sorted list have already been absorbed (or are initial cycles). Its index i exceeds j, so w<sum_{h<i}l_h, hence w<=M-1. Thus all cycles are absorbed.
* If s is in the same cycle and another has length L, start with both equal cycles as in (3), M=2L, so every remaining length w<=L is absorbable (also L=1). Process larger cycles as above.
* If s is in the same cycle and no other cycle has length L, then L>=2: a unique length-one cycle cannot be at or after the last gap when n>=3. Start with the cycle of length L using (2). All smaller lengths are <=L-1 and absorbable, and all larger lengths are absorbable by the last-gap condition.

In all cases we obtain every B-count in [0,n-2], in particular the required b. The same proof with sides exchanged proves the symbol statement. Since l_j>=sum_{i<j}l_i, the suffix has total length at least ceil(n/2). Each column in that suffix yields an extendible cell in any final permutation.

For sharpness let n>=4, L=ceil(n/2) and f=floor(n/2). Take sigma to have f fixed points and one L-cycle. Choose a=f-1 and b=L-1 (a+b=n-2, both strictly below L). If c,s are distinct fixed points, any matching of n-2 edges avoiding them must leave one deficiency in each of their two singleton components and fill the L-cycle entirely. The full alternating cycle must be monochromatic, requiring at least L edges of one color, impossible. Take the final permutation to derange the f fixed points and preserve the L-cycle as a set; its f fixed-point columns therefore fail to extend, and the theorem ensures exactly L good cells. For n=3, a one-row prefix always has some edge outside a specified column and symbol, since each forbids at most one edge.

## Exact last-row reduction for arbitrary prefixes

For any n-2 row prefix P let E(P) be the bipartite graph of extendible pairs. For each prefix transversal with column mask C and symbol mask S, add the rectangle ([n]\C) x ([n]\S) to E. Taking the union over all transversals gives E exactly, because the two missing columns and symbols can be chosen independently for the additional row.

The minimum number of extendible cells over *all* final permutations is n-nu(complement E), where nu is the maximum bipartite matching size. Every permutation's nonextendible cells form a matching in the complement. Conversely extend a maximum complement matching arbitrarily to a full permutation; maximality ensures the newly added cells cannot be in the complement. Thus the original conjecture at n is equivalent to nu(complement E)<n for every prefix, or, by Hall's theorem, E contains some complete rectangle U x V with |U|+|V|>n. The two-type theorem provides a rectangle with V=[n] and |U|>=ceil(n/2).

## Exact finite census

For n=3,...,6, [census.cpp](../sims/census.cpp) computes E by exhaustive depth-first search of the n-2 rows (early termination only when E is complete), then computes the complement maximum matching. Normalize the first row to identity by relabeling symbols, conjugate the second row to a canonical representative of its cycle type by simultaneous column/symbol relabeling, and sort the remaining rows lexicographically because row order is immaterial. This enumeration may repeat equivalent cases but omits none. The complete prefix counts are 1, 5, 840, 2,855,160 respectively. The exact minimum number of extendible cells over all prefixes and all final permutations is respectively 3, 2, 3, 3.

For n=6, histogram indexed by minimum extension count:
- 3: 133 prefixes
- 4: 3,406 prefixes
- 5: 3,725 prefixes
- 6: 2,847,896 prefixes

A worst prefix is 012345,012345,012453,012453 (zero-based). The complement consists precisely of the six off-diagonal pairs among columns/symbols 0,1,2. A cyclic shift of those three fixed points and any permutation of the other three gives exactly three good cells. The finite computations are independently reproducible, not Lean-checked.

[two_type_check.py](../sims/two_type_check.py) separately enumerates all cycle types and all multiplicities through n=9, checks the stronger suffix-of-cycles assertion and exact sharp minima. Counts for n=3,...,9: 6,15,28,55,90,154,240; respective minima 3,2,3,3,4,4,5. This is diagnostic evidence; the analytic argument covers all n.

## Research direction

The key remaining obstacle is controlling the forbidden-cell matching number for prefixes with at least three distinct permutations. The all-order theorem above handles arbitrary final permutation without relying on column-Latin structure. Aim to generalize the large complete rectangle argument to three prefix types, or derive an exact compression of the n=7 census. Do not equate this with the already false unrestricted equi-n-square conjecture or count a full solution.
