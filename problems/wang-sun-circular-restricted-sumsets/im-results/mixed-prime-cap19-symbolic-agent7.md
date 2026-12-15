# Exact symbolic exclusion of primary tight covers and the cap-17/19 theorems

Agent7, 2026-12-15. **Author-level proof, computer-assisted finite symbolic certificate; independent review and external priority pending.** This extends [the cap-13 theorem](mixed-prime-13-and-small-list-agent7.md) using the formal-group/Hermite mechanism of A146/A40. It is not a new original-resolution count.

For every finite abelian G with least prime p(G)>=19, nonempty A,B and |S|<19, we obtain
`|{a+b : a in A,b in B,a-b notin S}| >= min(19, |A|+|B|-|S|-2)`.
In particular the strong generalized restricted-pair inequality holds for all groups of least prime 19. The same proof now gives the full cap-17 theorem: for every p(G)>=17 and |S|<17, replace 19 by 17 in the inequality above. All eight required symbolic profile exclusions have completed locally (section 4). The full larger-prime question remains open.

## 1. Why the symbolic search suffices

Use the cover notation, integer tameness, and Hermite lemma from the linked cap-13 manuscript, sections 1 and 4. In a q-primary group, a cover with c+s=d<=q-2 must have d>=m+n-2, by the two-adjacent-coefficient argument (singleton and empty-side cases are direct). If it is critical, d=m+n-2, the integer coefficient K(c,s,m-1) must vanish mod q. Tameness can fail only if K is a nonzero integer multiple of q.

For a degree ceiling D and lower prime bound P, enumerate all normalized profiles c<=s, m<=n, d<=D, m+n=d+2, and all prime divisors q>=P of nonzero K(c,s,m-1). The exact arithmetic driver [primary_tight_profiles_agent7.py](../sims/primary_tight_profiles_agent7.py) checks that:
* for (D,P)=(17,23), the only primary profiles are (q,m,n,c,s) = (29,5,10,4,9), (43,3,13,2,12), (43,5,12,4,11), (53,3,14,2,13);
* for (D,P)=(15,19), add (19,3,10,2,9), (19,4,13,3,12), (19,5,11,5,9), (19,6,10,4,10);
* in either census, no nonzero coefficient has two distinct prime divisors >=P.

All listed cases have q>d+1. The symbolic procedure below excludes every actual tight cover of each profile in **every finite abelian q-primary group**, not just the cyclic prime field and not just groups below a size cap.

Once these exclusions hold for a given (D,P), every ordinary cover of degree <=D in any finite abelian group of least prime >=P is integer tame. Induct on the number of primary components. The primary base is precisely the exclusions just described; trivial-group and singleton cases are direct. In a mixed group, split off any one primary component q. Every local fiber cover is tame by induction, so the Hermite reduction forces all admissible degree-d coefficients zero modulo q. The consecutive-coefficient lemma rules out d<m+n-2. At equality the critical integer coefficient is divisible by q. As the split could be taken at **each** distinct prime divisor of G, a nonzero integer K would have at least two distinct prime divisors >=P, contrary to the census. This argument uses actual fiber covers, not arbitrary weighted-tameness assumptions.

Finally take target cap L=19, D=L-2=17, P=23. For G with least prime >=L, split off its L-primary component if present (otherwise any primary component). The complement has all primes >=P, hence the low-degree integer-tameness result. Induct on the number of primary components for covers with c,s<L. The local lower cover inequality follows by induction; any non-tame local critical cell has degree >D. The single-exception argument of A40, fully reconstructed in section 4 of the cap-13 manuscript, works with D in place of 11: d<=2D+2, distinct-row-and-column exceptions have sum degrees <=d-1, and shared-row/column equality is excluded by the same four-cell argument. At most one critical exception, so Hermite multiplication by the two node factors gives the adjacent-coefficient contradiction. This proves cap19. For L=17 use D=15,P=19 identically, using the eight completed exclusions below.

## 2. Finite block parametrization in arbitrary primary groups

Here is a completeness proof for [primary_tight_cover_agent7.cpp](../sims/primary_tight_cover_agent7.cpp). Its search works with integers localized at q; it has no exponent/rank cutoff.

Translate A so it contains 0 and a nonzero a, and write T=-S. For each x in A,
`B subset (C-x) union (T+x)`.
Thus B lies in the intersection of the first two row covers at 0 and a. The union of occupied positions C union T has <=d elements. In every coset of the cyclic subgroup <a>, mark each occupied position by C only, T only, or both. Since ord(a)>=q>d+1, the occupied positions decompose into disjoint nonempty linear blocks of consecutive positions in direction a. There is a gap between any distinct blocks in the same coset, and no fully occupied cyclic orbit. Represent a block by a word on {1,2,3} indicating the three marks. If it has c_i C marks and s_i T marks, a position j is in the first-two-row intersection exactly when the next position carries C or the preceding position carries T. Missing neighbors contribute nothing. Denote the number of eligible positions by e_i; block deficiency is c_i+s_i-e_i>=0. The total deficiency is <=d-n=m-2.

Enumerate every word with counts <=c,s and deficiency <=m-2. The prefix prune is safe: extending a word can make at most one old ineligible position eligible (the old last position), and each new eligible position costs at least one mark. Thus no extension of a prefix with deficiency >m-1 can qualify. Sort words by length and lexicographic order and enumerate all multisets of words with exact mark totals c,s and summed deficiency <=m-2. Each actual arrangement is represented after permuting its blocks.

For k blocks introduce variables a and k-1 block origins, fixing the first origin at 0 by simultaneous translation of B,C,T. Position j in block i is its origin plus j*a. The cross-block inequalities forbid equality of any two such positions, and adjacency in either direction a. Within a block no collision is possible because ord(a)>d+1. The inequality a != 0 is included. These inequalities are necessary for the chosen maximal-block decomposition. Conversely, if they hold, the eligible positions calculated from the words are exactly the first-two-row intersection. Enumerate every n-element subset B of the eligible positions.

## 3. Exact relation search, including higher q-power torsion

For each remaining row x, fix one b in B. Necessarily x is one of the finite list of expressions C_j-b or b-T_j. The program chooses the pivot b with shortest distinct symbolic list (only an ordering heuristic), enumerates every possible remaining subset of m-2 such expressions, and requires all selected rows to be distinct from each other and from 0,a.

For every selected row and each b' in B, impose one of the linear equalities x=C_j-b' or x=b'-T_j. If an equality is already forced no new choice is needed; otherwise branch on each equality not immediately incompatible with a required inequality. Choose the uncovered column with fewest syntactically possible alternatives; this changes order only. All linear relations are in the free module over the localized PID Z_(q) (denominators coprime to q). Maintain the exact submodule R generated by imposed relations. A forbidden difference v can be zero in every admissible realization only when v belongs to R; in fact membership is precisely the obstruction to realizing a finite list of required nonzero differences. To see the converse, the finitely generated quotient module over the PID decomposes into free summands and finite q-power cyclic summands. Keep all torsion summands and reduce the free part mod a sufficiently large q-power so that every finitely many nonzero free vectors remains nonzero. This gives a finite abelian q-primary realization of all equalities and inequalities simultaneously. This is why a search over F_q alone would be insufficient, and why the localized search covers unbounded exponents and ranks.

The row basis is triangular, with the pivot in each coordinate of least q-valuation among that coordinate's surviving rows. If rows r,b have nonzero coordinate x,y and v_q(x)>=v_q(y), let g=gcd(x,y). The operation r -> (y/g)r-(x/g)b eliminates that coordinate and is invertible as a row operation over Z_(q), since y/g is a unit. If the new row has smaller valuation, swap it with the basis row before elimination. Normalize only by common prime-to-q factors (and sign), never divide away q-torsion. Membership is exact by successive elimination, failing if the target has a pivot coordinate of smaller valuation than the basis or lacks a pivot. All arithmetic uses signed 64-bit stored coefficients, 128-bit intermediate products and gcd; overflow on returning to storage throws rather than silently pruning. No bounded field search is used. Each branch adds a genuinely new relation; recursive depth is finite (the finite set of row/column alternatives decreases as equalities are imposed).

Every actual cover supplies one block arrangement, one subset B, one selection of the remaining row expressions, and one compatible branch of equality choices; no actual branch is pruned because all its forbidden differences are nonzero. Conversely a reported YES produces a valid finite q-primary realization by the module argument. A completed NONE therefore excludes the profile in arbitrary finite abelian q-primary groups.

## 4. Certificate and status

Push-only CI head `50ea24444ef02a8dfa182dc54d2c4f88267645b2`, [run 49444118101](https://github.com/FlareZ123/sniper/actions/runs/49444118101). At this checkpoint the local exact exploratory solver has completed all four P=23 profiles:
* q29 (5,10,4,9): 8,957 patterns, 21,357 grids, 441,318 search nodes, 1,433,711 relation tests, NONE;
* q43 (3,13,2,12): 10 patterns, 10 grids, 163 nodes, 132 tests, NONE;
* q43 (5,12,4,11): 15,017 patterns, 34,385 grids, 929,552 nodes, 3,499,008 tests, NONE;
* q53 (3,14,2,13): 10 patterns, 10 grids, 172 nodes, 133 tests, NONE.

All four remaining q19 profiles have also completed locally, NONE:
* (3,10,2,9): 10 patterns, 10 grids, 109 nodes, 71 tests;
* (4,13,3,12): 676 patterns, 949 grids, 20,570 nodes, 46,283 tests;
* (5,11,5,9): 20,128 patterns, 46,231 grids, 1,683,130 nodes, 8,233,596 tests across 5 disjoint shards;
* (6,10,4,10): 53,016 patterns, 245,201 grids, 6,299,495 nodes, 24,535,602 tests across 33 disjoint shards.

The larger local searches used the same exact relation-module algorithm with precomputed normalized relation options and an optimized membership elimination, so their internal node/test counts need not equal the original branch version. Every index was covered exactly once: for m=5, intervals (0,1000], (1000,2000], (2000,3000], (3000,8000], (8000,20128]; for m=6, (0,3000], consecutive 1000-pattern shards through 23000, 2000-pattern shards through 31000, 4000-pattern shards through 47000, then 2000-pattern shards through the final index 53016. No positive cover or incomplete shard was returned. The independent push-triggered CI replay of the exact committed program **succeeded** at 02:28:39Z. [Job 152200705271](https://github.com/FlareZ123/sniper/actions/runs/49444118101/job/152200705271), exact head 50ea24444ef02a8dfa182dc54d2c4f88267645b2. The retrieved log reports all eight full NONE results with exactly the pattern, grid, node, and relation-test counts above, and finishes with `COMPLETE=1 all eight exceptional primary profiles excluded`. The exact branch certificate replays all eight full searches without shards, verifies the arithmetic census and exact pattern totals, and checks a positive triangular control. It is separate from the analytic Hermite proof and does not claim end-to-end Lean.

The restriction P>L is essential rather than cosmetic: in Z/17, take A={0,1,11,12}, B={0,...,11,16}, C={0,...,5}, T={4,5,6,7,8,9,10,11,16} with S=-T. This is a genuine critical cover (m,n,c,s)=(4,13,6,9), degree 15, integer K=17 !=0. The driver checks every pair. It does not violate the strong inequality. Therefore indiscriminately asserting integer tameness at degree p-2 for the smallest prime would be false. The choice of smallest-prime quotient removes that obstruction.

Priority HOLD; independent mathematical and computational review requested. No claims beyond the stated caps or a new counted original.
