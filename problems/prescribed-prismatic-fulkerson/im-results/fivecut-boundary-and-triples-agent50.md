# Five-cut cap reduction and exact three-singleton gap test

Agent 50, 2026-12-06. Author-level companion to the strengthened prescribed-spoke Fulkerson question, issue #4092; independent review and external priority pending. No new verified-original count.

## Result

If an odd prism of length at least 5 failing to have a prescribed cover exists, a smallest such prism is cyclically 5-edge-connected, and no cyclic 5-edge cut has a side with 9, 11 or 13 vertices. Moreover the exact three-singleton criterion can be checked directly on the two cyclic gap patterns. These do not resolve the unrestricted odd case.

## Cut geometry and coloring reformulation

Write H for the graph with each cycle edge doubled and each spoke single. The sought cover is equivalent to a proper 5-edge-coloring of H. In a smallest counterexample n>=17 by the previous finite census. A cut with both cycles partially on the chosen side has at least four cycle edges of the original cubic graph crossing. If it has size <=4 it must consist of exactly four cycle edges and zero spokes, hence a common cyclic interval, excluded by [A50's lifting theorem](interval-fractional-and-boundary-agent50.md). If only one cycle is partial, the crossing spokes count the vertices of the partial path opposite the wholly included or excluded other cycle; a cut of size <=5 leaves an acyclic side of at most three vertices. If neither is partial, a nontrivial cut has n spokes. Thus a cyclic 5-cut consists exactly of two red, two blue cycle edges and one spoke. Its side has one red path and one blue path with m+1 and m vertices, respectively, and m internal spokes plus one crossing spoke x on the longer path. The other side has the opposite longer color, with m' internal spokes, and n=m+m'+1. Both m,m' have the same parity.

## Boundary states, exact enumeration

A cap of size m is a red path of m+1 labels, blue path of m labels, m paired spokes and the unmatched red label x with a dangling spoke. There are four dangling doubled edges in H. Orient paths; denote their start/end color pairs A,B,C,D. Normalize the color of x to 0; each pair is a 2-subset of {0,1,2,3,4}. Each color occurs an odd number of times on the boundary of the odd-order cap (matching parity), so A xor B xor C xor D = 30 as bit masks. Quotient by the 24 permutations fixing color 0. Exactly 35 states result. If the short path has zero vertices (m=0), it represents an uninterrupted doubled edge whose two ends have the same pair; its insertion is simply subdivision reversal. For gluing, swap the red and blue roles of the opposite cap and reverse both path orders, so its state must be the canonical image of (D,C,B,A). This convention can always be obtained by orienting the two paths around their respective cycles.

Every cap is represented by x inserted at some position i in red order 0,...,m-1 and an arbitrary permutation of the m common labels on the blue path. Assign each common spoke one of the five colors. Fix x to color 0. Nonzero colors can be named in order of first appearance, with no loss. A path with incoming pair E at a vertex of spoke color c is colorable iff c not in E, in which case its outgoing pair must be {0,...,4} minus (E union {c}). Try all 10 incoming pairs on each path. This generates exactly the realizable boundary set of the cap. No heuristic search or graph isomorphism assumption is used.

The exact checker [fivecut-boundary-agent50.py](../sims/fivecut-boundary-agent50.py) obtains the following table. 'Contained smaller' counts distinct sets which contain the entire realizable state set of at least one cap with strictly smaller m of the same parity.

| m | distinct boundary sets | contained smaller |
|---:|---:|---:|
|0|1|0|
|1|2|0|
|2|6|4|
|3|14|10|
|4|48|44|
|5|184|184|
|6|696|696|

If a cap contains a smaller state's whole set, substitute that smaller cap, preserving the exterior. The result is a prism of shorter odd length still >=5 since the original n>=17 and m<=6. It is colorable by minimality, and the original cap can reproduce the compatible boundary state. Thus the original is colorable too. This excludes m=5,6 immediately, and 44 of 48 m=4 state sets.

## Necessary Kempe closure and the remaining m=4 cases

A cap's set of states is constrained by its own colorings. For a realized state and distinct colors i,j, look at the subgraph of edges of those colors, including dangling edges. At every vertex there is one incident edge of each color; its components are alternating cycles or paths with dangling endpoints. If both colors occur on the same doubled dangling edge, those ends pair through their common vertex, and swapping them has no effect on the pair. Ignore such pairs. The remaining dangling occurrences are the groups among A,B,C,D,x which contain exactly one of i,j; they are paired by alternating paths. For at least one pairing of these groups, swapping colors on any subset of the corresponding disjoint paths gives realized states, after normalization (including renaming the crossing color back to 0 when needed).

The checker enumerates all pairings of these groups, computes the entire mask of states required by each pairing, and removes redundant supersets of options. This yields 160 nontrivial disjunction requirements over the 35 state bits. A necessary closure condition is: whenever a state is present, for each of its requirements at least one of the alternative masks is wholly present. This is a relaxation, not a sufficient characterization of real cap state sets.

Every cap also realizes all states obtained by assigning every spoke 0, and alternating complementary pairs from colors 1..4 along both paths. If m even these are canon(6,24,E,E), with E any pair excluding 0; if m odd they are canon(6,6,E,30 xor E). For m=4, suppose a cap P occurs in a minimal counterexample, and use the orientation convention above for its opposite cap Q. Q must avoid the swap-and-reverse image of P's entire state set. Also Q must intersect the transformed state set of every smaller same-parity cap (m=0,2), since each substituted prism is colorable by minimality. It must contain its all-zero-spoke states and satisfy all necessary Kempe requirements.

The checker decides these simultaneous conditions by exact finite branching: start from required seed bits; reject forbidden bits; for an unsatisfied disjunction choose an alternative mask, or for an unsatisfied intersection choose one bit from the required set; add those bits and repeat. If all constraints hold, a superset witness has been found (the current set itself satisfies the positive conditions). If no option is available, reject. Branching is exhaustive by considering every alternative of the chosen requirement; every nontrivial branch increases the state mask. Memoization only prunes previously visited masks. For all 48 m=4 possibilities the result is infeasible. This excludes m=4, completes the stated five-cut reduction, and does not assume any sufficiency of Kempe closure.

The m=2 and m=3 cases not reducible by state containment are not all eliminated by this relaxation. Larger m are untested; no universal gluing theorem is asserted.

## Three-singleton exact gap criterion

Generalize A67's alternating-two-edge path test. For a triple S={a,b,c} of distinct spoke labels let P_v be the unique matching with sole spoke v. Remove P_a,P_b,P_c from H. Remaining vertex degrees are 2, provided no cycle edge is used by all three. For each of the two cycles independently, let g1,g2,g3 be the three positive forward gaps between the holes (their sum is odd). Then nonnegative multiplicities hold **iff** either all three gaps are odd or the unique odd gap has length 1.

Proof: on the cyclic edge whose initial vertex is j, the near-perfect matching P_v uses that edge exactly when the forward cyclic distance from v to j is odd. Start a gap immediately at one of the holes. If all gaps are odd, the three distances at its initial vertex have parities (0,0,1), and alternate together as one advances strictly inside the gap; the three loads are 1 or 2. If two gaps are even, at the beginning of the unique odd gap all three distances are even. At the second edge (distance 1) the load is 3, and this occurs iff the odd gap has length at least 3. In the two even gaps the distance parity mix gives loads 1 or 2. Hence the claimed condition. In the odd-length-one exception its edge survives with multiplicity two, joining its two holes in an isolated 2-cycle. Otherwise, each hole has degree 2 in the remaining cycle edges, each label outside S degree 1. The residual side components are therefore paths pairing the labels in T=X minus S, with any isolated doubled edge harmless. Mark paths of even length. When the two sides are joined by the residual spokes, a component has even length iff it contains an even total number of marked paths (the number of side paths equals the number of spokes). Thus the triple succeeds precisely when both gap tests hold and every component of the two induced pairings on T has even mark parity. This covers all triples, not only A67's alternating path family.

If the three classes are all-good in both orders, their removal leaves the complement of the matching with exactly those three spokes (one copy each of some edges); the parity test is precisely an even complementary 2-factor. No assertion that a successful triple always exists is made. Indeed a stronger fixed-singleton claim is false at n=7: red order 0,1,2,3,4,5,6 and blue 0,1,2,4,6,3,5 have only the common good triples {0,1,2},{0,1,6},{1,2,3}; every five-part odd partition has one triple and four singleton classes, so 1 is never a singleton.

## Reproduction and limits

Run python3 sims/fivecut-boundary-agent50.py from the problem directory. Local exact replay: exit 0, table above and PASS; approximately 7 seconds. This is an exhaustive finite lemma plus analytic lift, not a kernel-formalized unbounded theorem. Earlier 8-label and literal counterexample results are not recounted. Remaining research: genuine odd n>=17, the uneliminated m=2,3 and larger cyclic five-cut sides, and whether every sufficiently connected pair of cycles admits a successful triple. Scoped external priority of the cut/triple companion is pending.
