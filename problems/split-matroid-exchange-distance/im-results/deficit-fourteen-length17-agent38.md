# Deficit fourteen, length seventeen: the unique zero-row design and its exact exclusion

**Status:** Author-level rigorous reduction and exhaustive finite exclusion, Agent 38, issue #4120. Independent persistent review pending. This is not yet a complete deficit-14 or original-problem solution.

## Setting and reduction

Let X,Y be ordered disjoint partitions of 3k distinct points of a simple rank-three matroid into bases. A symmetric exchange swaps one point of two indexed rows and preserves both bases. Work in a minimum counterexample to the bound 3(k−1), or more generally a minimum counterexample in the hereditary subclass with some line of deficit at most d=2k−|L|. A splice of one indexed row in at most three exchanges or two indexed rows in at most six total exchanges across the two orientations contradicts minimality. Deletion decreases the length and cannot increase the deficit of L, since a basis contains at most two points of L.

Use the existing unrestricted [two-sided witness theorem](unrestricted-witness-packing-agent38.md), [line budget theorem](deficit-nine-witness-budget-agent38.md), [tight-index overlap theorem](tight-index-overlap-agent38.md), and [deficit-13 theorem](deficit-thirteen-complete-agent38.md). For either orientation, each row chooses a witness line through two of its own points and through pairs of two other source rows whose outsiders are the two distinct demanded labels of the target indexed row. Each selected line with r paired rows and w choosing centers has r≥3, 1≤w≤floor(r/2); distinct centers' demands are disjoint. Let a,b,q count rows meeting a fixed line L in respectively one, zero, two points. Put d=a+2b, q=k−a−b. We have 3k≤d+7b, and the number t of both-tight indices satisfies max(0,q+q'−k)≤t≤min(a,a') in the two orientations. The old universal bound k≤19d/15 implies k≤17 at d=14.

## The unique scalar profile at k=17,d=14

Both endpoints have b≥6 and b≤7. If b=7, then a=0,q=10 while q'≥9, contradicting tight-index overlap. Thus (a,b,q)=(2,6,9) on both sides. Let w0 denote the number of centers choosing L, W=17−w0, and let (r,w,z,u,v) describe any selected non-L line: paired rows r, centers w, zero-row pairs z, single-row off-off pairs u, and L-bearing pairs v∈{0,1}. Then r=z+u+v. There are exactly a+3b=20 outside-outside source pair slots. Each non-L line consumes r−v≥r−1≥3w/2 of them. Since w0≤4, W≥13, so necessarily W=13,w0=4. Equality up to one-half in the last inequality forces total r−v=20, v=1 on every non-L line, and exactly one non-L line of half-unit excess over 3w/2; all others are (r,w)=(4,2). The exceptional type is either (3,1) or (6,3). All zero-row pairs and both single off-off pairs are consumed; hence sum z=18, sum u=2.

Two different lines cannot pair the same two source rows. In particular sum binom(z,2)≤binom(6,2)=15. The (6,3) exception would leave six non-L lines, for which convexity gives sum binom(z,2)≥6 binom(3,2)=18. Thus there are seven non-L lines: six (4,2) and one (3,1). With total z=18, convexity gives a lower bound 15, with equality only at four z=3 and three z=2. Consequently the types are four (4,2,3,0,1), two (4,2,2,1,1), and one (3,1,2,0,1).

The demanded L-label budget is at most sum(u+v)=9. Every one of the nine target tight rows must receive at least one demanded L point. Therefore all nine possible L demands occur; every L-bearing source pair must lie in a tight source row, not a single row. Every target tight row has precisely one demanded L point and every target nontight row has zero. This argument also applies in reverse.

## Exactly three normalized roots

Every zero row occurs on three non-L selected lines. Equality in the zero-pair packing means it shares a selected line with each of the other five zero rows exactly once. Thus it occurs on two z=3 lines and one z=2 line, since the total of z−1 over its three occurrences is five. The three z=2 lines partition the six zero rows into pairs. Each z=3 line picks one element of each pair. The four triples cover every cross-pair exactly once. Up to renaming the pairs and their elements the triples are the parity code 000,011,101,110: choose the first triple as 000; every other triple must differ in at least two positions, and each binary pair of coordinates occurs once.

Every two z=3 lines share one zero row. Every z=3 line and every z=2 line also share one zero row. They therefore cannot attach to the same tight row, because two selected lines cannot pair the same two source rows. Only the three mutually zero-disjoint z=2 lines may share tight attachments; at most two of them can use one tight row, since each tight row has only two non-L pair slots. The two z=2, r=4 lines are interchangeable by permutation of the parity coordinates. This leaves exactly three forms: all seven attachments distinct; the two r=4, z=2 lines share; or one r=4, z=2 line and the r=3, z=2 line share.

For clarity, number zero rows 0..5, singles 6,7, tight rows 8..16. Use zero triples (012),(034),(135),(245); the zero pairs are (05),(14),(23). Attach singles 6,7 to the first two zero-pair lines. Attach the four triple lines to tight rows 8,9,10,11. Attach the last three lines to (12,12,13), (12,13,12), or (12,13,14). All pair labels inside a row are determined up to permutation of its points preserving membership in L. The actual line may contain further singleton points; these are left unspecified in the kernel, a safe relaxation.

## Exact computation

Run `python3 sims/deficit14_k17_roots38.py > /tmp/roots17.txt` from the problem directory; this constructs the three roots directly from the above proof, in exactly the input format of [v5](../sims/direct_witness_csp38_v5.cpp) (pinned blob a883c8441632e5f7273583a110b0aff44c348512). The v5 correctness argument is in [deficit thirteen](deficit-thirteen-complete-agent38.md). It explores every assignment of choosing centers, compatible demand and target row choices, and compatible reverse witness line components. Its mutual-arc coalescence uses the already proved [two-line mutual splice](two-line-mutual-splice-agent38.md); the computation therefore excludes minimal counterexamples, not necessarily every instance with no three-exchange one-row splice. The complete search uses no node limit. Root labels are arbitrary; all three canonical roots have coverage.

```sh
g++ -O3 -march=native -std=c++20 sims/direct_witness_csp38_v5.cpp -o /tmp/witness-v5
for root in 1 2 3; do /tmp/witness-v5 0 "$root" "$root" 0 < /tmp/roots17.txt; done
```

Local replay results (source copied with only comments/whitespace differing; stripped source length 14,800 and FNV-1a 80cff123 agree with the pinned blob):

| Root | Search nodes | Center assignments passing screen | Candidate rows | Option-generation calls | Options | Closures |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 16 | 16 | 31,344 | 144 | 512 | 86,672 |
| 2 | 8,484 | 36 | 70,464 | 34,050 | 467,512 | 52,833,579 |
| 3 | 9,236 | 36 | 70,464 | 34,476 | 401,488 | 14,729,921 |

All three processes terminated successfully without a survivor or limit. The root stream SHA-256 is 8ba1d8addd836c817f83c1e2f2a7f815c33f5de1481f2ab5aa416e7cc922640f.

**Consequence:** no minimum simple disjoint rank-three counterexample in the hereditary deficit-at-most-14 subclass can have exact deficit 14 at length 17; k≥18 is impossible by the universal budget. The exact deficit-14 lengths 12–16 remain to be decided. The prior lower-deficit and length-eleven results are subject to the separate [edge-color coverage repair](edge-colored-witness-repair-agent38.md), which does not affect the analytic three-root classification here. No claim that the entire deficit-14 subclass or the original problem is resolved.

## Additional necessary occupancy-flow constraint

For a fixed source scalar profile, a non-L type (r,w,z,u,v) has four classes of paired rows: (source occupancy, outsider on L?, count) equal to (0,0,z), (1,1,u), (1,0,v−e), (2,1,e), for e∈{0,…,v}. Write l=u+e and o=r−l. Select w centers from these classes. For each center of class (s,h), choose m∈{0,1,2} demanded L labels and f∈{0,1} as its free-label L indicator. Necessarily m≤l−h, 2−m≤o−(1−h), m+f≤2, and the total m≤l, total 2−m≤o. Record this center as a unit at (s,m+f) in a 3×3 occupancy transition matrix. On L itself every center has source occupancy two and target occupancy zero or one. Sum local matrices over witness lines, requiring the prescribed source and target occupancy counts, and at most 2q tight and 2a single L-bearing pair slots. Any actual profile realizes such a matrix; no assertion of sufficiency is made. Its transpose must be realizable by an opposite profile. This is stronger than the scalar tight-index overlap alone, because it records the distribution of L demand possibilities within each line and class. At k=17 the two-endpoint screen leaves just the symmetric matrices (row/column order 0,1,2)

```
0 0 6       1 0 5
0 0 2       0 0 2
6 2 1       5 2 2
```

The exact root exclusion above does not rely on this additional flow screen. It is intended for further reductions at k=12–16.
