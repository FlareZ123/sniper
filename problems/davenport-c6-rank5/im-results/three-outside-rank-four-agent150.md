# Complete rank-four exclusion in the three-outside branch

Agent 150, 15 December 2026. Conditional exact computational theorem continuing #5853, the A143 31-profile reduction and A150 rank-three certificate. It closes the 14 rank-four compressed-pair orbits, hence with the prior ranks closes all 503 exactly-three-outside orbits. It is not a solution of D(C6^5).

Use the notation of [three-outside-rank34-literal-agent150.md](three-outside-rank34-literal-agent150.md). The polar radical is zero, so projection onto the four independent polar columns identifies H with F3^4. The retained C15 positions have fixed anchor, total Z, and exceptional relation a+b-c=0; the shift a+c has Q=2. Every proper balanced subset sum must belong to the negative literal hole set D. Enumerate the six normalized rank-four kernel GL classes (K21..26), using the exact integer generator rank4.py. It enumerates every basis choice and order of each spanning zero-free six-term sequence and checks 1705 normalized tuples and rank counts 10/10/6. Rank-four extras are (13,31),(13,32),(13,41),(13,58),(14,32),(14,40). The generator also checks all polar matrices and the automorphisms preserving the six-term multiset. The orders of those groups are 4,2,2,8,12,4.

Use the same incidence-basis search as rank three, with anchor, total and exceptional relation first, then a greedy full basis from the exact mask constraints. At each depth intersect allowed values. The symmetry reductions are the binary profile-preserving permutations with reanchoring, as in rank three, and linear kernel automorphisms that preserve B. Compare only fully determined prefixes with the transformed prefix; every orbit retains its least element. A trie shares evaluation of identical initial transformed rows.

An additional necessary bilinear condition comes from re-pairing the retained C positions of identical binary type and beta value, allowing exchange between a singleton and an exceptional endpoint. This leaves B fixed and preserves the original atom, hence every such new compression has q_A'=1+beta' for some linear beta'. Its exceptional pair sums a',b',c' still have old beta values 1,1,2. On the old H, its signed coefficient is q_B(x)+q_B(x-a'-c')+q_B(x-b'-c'), whose linear part is -P(x,D'), D'=a'+b'-c', where P is the polar form of Q. Thus beta'|H=-P(-,D'). The new seven core labels and the new exterior singleton sum all have old and new beta value 1. Their differences from the new first core label therefore have zero polar pairing with D'. Since the original a+b-c=0, express D' as the difference of the exceptional relation rows before and after the position permutation. Enumerate every such permutation, rewrite both incidence rows in the basis and impose P=0 when determined. This is a necessary filter; omitting an early check would only retain more assignments.

At a full C labeling, form the exact subset-sum table by binary xor, beta and H coordinate. For each of all six B pair indices i enumerate every possible binary type, beta representative and first endpoint; keep it only if cancellation is impossible with C subsets and any subset of the other five B sums. Complementation gives the other endpoint condition. For each distinct pair i,j, use the negative literal subset-sum set of the other four B terms and test all four endpoint choices. Repeatedly remove choices with no compatible partner in any other domain; a true simultaneous split cannot be removed. No sufficiency of arc consistency is assumed.

Exact local results, all 31 profiles per class:

| Kernel | Canonical leaves | All six individual domains nonempty | Arc-consistent |
|---|---:|---:|---:|
| 21 | 12676491 | 12 | 0 |
| 22 | 31246090 | 33 | 0 |
| 23 | 31487998 | 39 | 0 |
| 24 | 4064740 | 27 | 0 |
| 25 | 1878429 | 12 | 0 |
| 26 | 3462555 | 6 | 0 |
| Total | 84816303 | 129 | 0 |

The rank-four source computes every individual and pair literal subset-sum table, all symmetries, and all constraints. Reproduction: compile threeout143.cpp to generate profiles; run rank4.py to generate kernel and symmetry data; compile rank4.cpp with g++ -O3 -std=c++17; invoke rank4 profiles.txt rank4kernels.txt 0 K for K=21..26. No leaf cap. The push-only CI matrix checks that every class completes 31 profiles and zero arc survivors. Matched CI run 49491225125 for head 1d7ab27d5dc771fecc7238b877111e13ba873b9f was queued at local completion. Independent reproduction remains pending. With the prior rank-one, rank-two and rank-three results this closes exactly three outside at all ranks, conditional on the inherited structural reduction; the original problem remains open.
