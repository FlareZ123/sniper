# P3658: exact number of square-sum-avoiding permutations of thirty symbols

**Candidate complete answer: 13688794959458225170907021896680.**

TheoremDB's [P3658 packet](https://theoremdb.org/statements/square-sum-avoiding-permutations-thirty/) was open and had no recorded attempts when accessed 2026-11-30. It asks for permutations of 1,...,30 in which no consecutive pair has square sum. Reversal is counted separately, as required by the permutation statement.

## Inclusion–exclusion

Form the simple graph G on 1,...,n whose edges join distinct symbols with perfect-square sum. For each edge, take the bad event that its two vertices are consecutive in the permutation, in either order. For an edge set F, the intersection of its events is empty unless F is a linear forest (acyclic and maximum degree at most two): the entire adjacency graph of a permutation is a path. Conversely, if F is a linear forest, each nontrivial path component must occur as a contiguous block in one of two orientations. Collapsing those paths leaves n-|F| distinct blocks, including singletons. Therefore
```
A(n) = sum_k (-1)^k (n-k)! c_k,
c_k = sum_{F linear forest, |F|=k} 2^{nontrivial path components of F}.
```
This follows directly from inclusion–exclusion, without floating-point operations.

## Frontier DP

Process vertices in any order. When introducing vertex v, choose 0,1,2 edges from v to its already processed neighbors. Reject choices causing degree above two or joining two vertices already in the same component (the latter closes a cycle). All valid edge sets arise uniquely because each edge is decided when its later endpoint is introduced.

The active frontier consists of processed vertices having at least one future neighbor. For each frontier vertex keep its selected degree and the equivalence class of its connected component in the selected edges; degree-zero vertices have label zero. Renumber nonzero labels canonically. Store a polynomial in x for each state, with coefficient weights tracking selected edge count and a factor 2 per completed nontrivial component. After adding k edges multiply by x^k, merge their component labels, and remove vertices with no future neighbor. When the last active vertex of a nonzero component disappears, no future edge can meet the component, so multiply by 2 precisely once. Connectivity through forgotten vertices remains encoded by the surviving labels. Degree-zero vertices do not contribute a factor of 2. Thus two partial forests with the same state have exactly the same legal extensions and future weights, proving the DP invariant. At the empty final frontier its polynomial coefficients are exactly c_k.

For n=30 G has 42 edges. The following processing order has at most six vertices active including the introduced vertex, and peak 371 merged states:
```
6 19 30 17 8 1 28 21 3 10 15 4 24 26 23
12 13 2 5 22 25 11 14 7 20 27 9 16 29 18
```
This order is only an efficiency choice and plays no role in correctness. The reverse order independently produces the identical polynomial, with peak 1858 states. The code also exhaustively compares n=1,...,9 against direct permutation enumeration.

## Exact coefficients and answer

The coefficients c_0,...,c_29 are
```
1, 84, 3278, 79014, 1319512, 16232116, 152697956,
1125726828, 6613397526, 31319350224, 120506309814,
378641027832, 974358918632, 2055530345266, 3552655085230,
5019052403330, 5773557772818, 5377554630954, 4025107840250,
2397622312608, 1122473652438, 406506036424, 111591256812,
22616267332, 3267566636, 320613544, 19887588, 693222, 10730, 40
```
Substituting in the exact factorial sum yields 13688794959458225170907021896680.

Run python3 count.py to reproduce all coefficients, the answer, the small-n brute tests and reverse-order agreement. The calculation finished locally with both orders agreeing. Targeted searches for this number and the exact forbidden-square adjacency question found no prior answer; the OEIS square-chain sequences count the opposite adjacency condition, not this problem. Inclusion–exclusion and frontier connectivity are established methods, so the novelty claim is limited to the exact open finite answer. Independent review and further priority check pending.
