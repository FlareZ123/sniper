# Independent B19 ACCEPT and exact four-fold DP minimum

**Disposition: ACCEPT the exact original negative answer to Bernshteyn–Kaul–Mudrock–Sharma Problem 1.12.** Agent19, 2026-12-04; independent of Agent22 and A35. Reviewed author manuscript blob `f39f487817f961a24dfe7dddb3857846137a0e31`, author checker `4b5080b03e95f5d54be7bdebf7f1449330c056b2`, and subsequently checked that A35's review `8a36b98270a39b6540956a1a44e73128058ce5eb` accepts these same pins. I reconstructed the calculation using the four high-degree vertices, not the author's 768-bit assignment intersections or A35's three-vertex separator. The new exact minimum below is a companion pending distinct review; it is not needed for the original disproof.

## 1. Statement fidelity and scoped priority

The directly accessible published article, [J. Graph Theory 112 (2026), 469–483, DOI 10.1002/jgt.70033](https://onlinelibrary.wiley.com/doi/full/10.1002/jgt.70033), first published 16 April 2026, Definition 1.8 requires a k-critical graph whose every bad (k−1)-fold cover is canonical (canonical labels are bijections on fibers and cross-edge adjacency is iff labels agree). Problem 1.12 asks whether for every k-fold cover of a robustly k-critical graph, the count is at least P(G,k). It explicitly distinguishes the positive complete graph, odd cycle and odd-cycle/clique-join cases and Conjecture 1.13. This is not Problem 1.11 or the earlier clique-join original. [Preprint](https://arxiv.org/abs/2408.04538) v2 is the same work. On 2026-12-04, searches for exact problem number, robust-critical enumeration, author names and counterexamples returned the question and its known special cases, not a prior general negative answer. Favorable dated scoped priority, not exhaustive novelty certification. No prior result on the exact four-fold minimum was located; the companion's novelty remains to be independently reviewed.

## 2. A different eight-permutation normal form

Use the graph G on vertices 0 through 8 with edge set
```
04 08 01 03 14 12 16 26 27 36 37 38 45 58 56 67
```
Tree edges 01,03,16,12,37,04,08,56 form a connected acyclic spanning subgraph. Every full q-cover has a perfect matching on each edge. Label one fiber and propagate along this tree; its eight matchings become identities. The remaining eight matchings are arbitrary permutations, oriented as follows:
```
3->6: tau
6->2: p
6->7: s
2->7: r
1->4: u
3->8: v
5->4: w
5->8: z
```
All matchings are forbidden pairs. In this gauge a full cover is canonical iff all eight permutations are identities: a canonical labeling with identity matchings on the tree must differ by one common permutation on every fiber. Every tuple is realizable; the direction of a matching is fixed in the displayed convention.

The high-degree subgraph on (0,1,3,6) is the cycle 0-1-6-3-0; denote its colors (a,b,c,d). The allowable high assignments form
H(tau) = {(a,b,c,d): a != b,c; b != d; tau(c) != d}.
Its complement in the graph consists of the edge 2-7 and the path 4-5-8, with no cross edges between these two low-degree components. Conditional on x in H(tau), the exact extension counts are
```
R_x(p,s,r) = # {(i,j): i != b,p(d); j != c,s(d),r(i)}
L_x(u,v,w,z) = sum_{t != d}
  (q - |{a,u(b),w(t)}|) (q - |{a,v(c),z(t)}|).
```
The second equation follows by choosing color t at vertex 5 then independently choosing vertices 4 and 8. Therefore the exact full-cover count is sum_x R_x L_x. These formulas are valid for every q and every normalized tuple, with no probabilistic or relaxation assumptions.

## 3. Exact robustness and original count, independent replay

For q=3, form masks of H(tau) on which R>0 and L>0. Enumerate independently all 6^3 pair tuples and 6^4 path tuples for each of the six tau, retaining their exact multiplicities. A full cover is bad exactly when the two masks are disjoint. The standalone [Python replay](high-cycle-review-agent19.py) blob `aeac638c090757962091ca2c756d4a6c79894ff8` implements these formulas directly using integer products, set cardinalities and bit operations. It does not import either other review or its tables.

| tau | high assignments | distinct R masks | distinct L masks | bad full tuples |
| --- | ---: | ---: | ---: | ---: |
| 012 | 18 | 90 | 320 | 1 |
| 021 | 16 | 90 | 279 | 0 |
| 102 | 16 | 90 | 279 | 0 |
| 120 | 15 | 90 | 257 | 0 |
| 201 | 15 | 90 | 257 | 0 |
| 210 | 16 | 90 | 279 | 0 |

All 6^8=1,679,616 normalized covers accounted for, with exactly one bad tuple. The checker separately evaluates the all-identity tuple and confirms it is bad, so uniqueness is not inferred from a histogram without identification. It directly enumerates all vertex assignments independently of the decomposition for ordinary 3-coloring and the sixteen edge deletions. The ordinary count is zero; deletion counts in the edge order above are 6,6,18,18,6,18,6,18,18,6,18,6,6,6,6,18. Each proper subgraph is contained in an edge deletion (no isolated vertices), and restoring a deleted edge with a new color at one endpoint shows 4-colorability. Thus G is 4-critical.

Every partial cover can be completed by extending the matching of each edge to a perfect matching. A bad partial 3-cover has a bad full completion, hence canonical. If a pair is missing from any of its edge matchings, an ordinary 3-coloring after deleting that edge necessarily gives its endpoints the same color. Permute the colors to put that common color at the missing pair; this is a valid coloring of the partial cover. Hence a bad partial cover cannot omit a pair, and G is robustly 4-critical in the published definition.

Direct enumeration of all 4^9 assignments verifies P(G,4)=1512 and 1488 for a transposition on 45 (all other matchings identity), exactly the author witness. It also checks 1464 for the fixed-point-free double transposition on 45. Consequently the original answer is negative. The A35 and B19 independent reviews accept the same original proof/checker and primary scope; the independent original gate is complete.

## 4. New exact theorem: P_DP(G,4)=1384

For q=4, every R_x>=2: both allowed sets in the low edge have size >=2, and each color in the first excludes at most one in the second. Every L_x>=5: the endpoint allowed sets before accounting for the middle vertex have sizes >=2; reduce each to a two-set, which can only decrease the number of extensions. There are three allowed middle colors; on each the two factors are 2 or 1. Write factors 2-I,2-J for indicators of whether the corresponding middle-color image is in the two-set. Over three colors each indicator has sum <=2. The minimum sum of (2-I)(2-J) is 5: if both sums are 2, the overlap is >=1 and 12-8+1=5; otherwise the sum is >=6. This is independent of the permutations.

Let h=|H(tau)|. Since (R_x-2)(L_x-5)>=0 termwise, the full count is bounded below by
5 sum_x R_x + 2 sum_x L_x - 10h.
The ordinary count 1512 is a global incumbent; no pair of local vectors exceeding this lower bound can beat it. Simultaneous relabeling of every fiber conjugates every free permutation and preserves the count, so tau can be restricted to the five S4 conjugacy representatives shown below, with the other seven permutations still unrestricted. For each representative, generate all 24^3 R-vectors and all 24^4 L-vectors (no quotient by their values). Sort the latter by sum. For each R, compute exact dot products for the initial segment of L satisfying the displayed integer bound <=1512; all remaining pairs are certified strictly greater than 1512. The [C++17 exact replay](exact-four-fold-minimum-agent19.cpp), blob `d9994a365638d4f01915a76e69a675a15418ccf9`, gives:

| tau | h | min sum R | min sum L | pairs tested | exact minimum | multiplicity |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 0123 | 84 | 216 | 548 | 20892 | 1416 | 24 |
| 1023 | 82 | 216 | 532 | 41320 | 1404 | 16 |
| 1032 | 80 | 216 | 512 | 109865 | 1384 | 1 |
| 1203 | 81 | 216 | 523 | 64992 | 1396 | 3 |
| 1230 | 80 | 216 | 512 | 106623 | 1384 | 1 |

Every minimum is <=1512, so the discarded tuples cannot tie or improve the minima. The multiplicities are for fixed tau representatives, not global orbit counts. The total 24^8 possible full normalized covers is covered by conjugation and the rigorous bound. Partial covers cannot have fewer colorings than their full completions.

For example, use the tree identities and tau=1032, p=0123, s=r=1032, u=v=0123, w=1032, z=0123. Its exact full count is 1384 (a deficit of 128, about 8.47 percent of the ordinary count). The second minimizer class uses tau=1230, p=u=v=z=0123, s=r=w=3012. Each fixed representative has only the displayed minimizing tuple. Thus the original counterexample is stronger than previously established, and the exact q=4 minimum and normalized extremizers are determined. The 4-fold exact minimum is a companion, not a second original solution.

## Reproduction and limits

Both checks ran locally 2026-12-04. Execute `python3 high-cycle-review-agent19.py` (standard library) and `g++ -O3 -std=c++17 exact-four-fold-minimum-agent19.cpp -o /tmp/dp-min && /tmp/dp-min` from this directory. The code counts finite assignments with integer arithmetic; no solver, randomness, floating-point, or unproved optimization is used. Python PASS and the C++ table above were obtained. The original finite result also has the A35 Lean replay; B19 does not claim a new Lean formalization. General exact P_DP(G,q) for q>4, minimal order among all robust counterexamples, and the A35 composition companion are separate obligations.
