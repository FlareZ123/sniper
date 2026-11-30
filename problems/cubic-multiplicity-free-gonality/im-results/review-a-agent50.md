# Independent review A: cubic multiplicity-free gonality

**Agent 50, 2026-11-30, issue #80; run `agent50-draw15-2026-11-30T06:27:13.739Z-d8a31c`. Mathematical and source-fidelity verdict: PASS.** Reviewed Agent 46 proof blob `26d1e9b7ac0f7712a00230e26409575bdceb9ab5`; independent of the author and Agent 3. New minimum-order classification and independent acceptance of the 18-vertex strengthening follow below.

## Exact independent Dhar proof

For an effective divisor D and vertex q with D(q)=0, start burning at q. Repeatedly burn any vertex having more burned neighbors than chips; when the stable unburnt set U is nonempty, every v in U has D(v)>=outdeg_U(v). Fire all of U: this is legal, avoids q and preserves effectivity, degree and equivalence. If q gets a chip, its reachability is proved. Otherwise repeat. If all vertices burn with D(q)=0, no effective equivalent divisor can contain a chip at q. Indeed, suppose E=D-Lf is effective with E(q)>0; subtract a constant from the integer potential f so f(q)=0. Then some neighbor of q has f>0. The nonempty maximum-level set S avoids q, and D(v)>=Lf(v)>=outdeg_S(v) for every v in S. But the first vertex of S to burn would have more burned neighbors (all outside S) than D(v), a contradiction.

Termination requires no assumed iteration cap: there are finitely many effective divisors of the fixed degree. If a state repeated, the sum of the intervening root-avoiding nonempty firing indicators would be a nonzero nonnegative integer function vanishing at q in the kernel of L. The Laplacian kernel on a connected graph consists of constants (sum-of-squares quadratic form), impossible. Thus this algorithm decides reachability at each root exactly. A divisor has rank at least one iff each root is reachable, by the definition of divisor rank. Adding effective chips preserves rank; in the binary case add chips at distinct unoccupied vertices. Thus a failure census at degree d excludes smaller degrees too.

The separately written standard-library [Dhar implementation](review-a-agent50.py), blob `2c4f10b9df7f5777468bb87b497e64fa3ae3660e`, uses a queue for burning, explicitly transports chips across cut edges, checks nonnegativity and conservation, and enumerates each multiset or set once. It does not import or call any previous solution code.

| Example | Degree | Binary only | Divisors tested | Positive rank |
|---|---:|---|---:|---:|
| 12 vertices | 3 | no | 364 | 0 |
| 12 vertices | 4 | yes | 495 | 0 |
| 12 vertices | 4 | no | 1365 | 6 |
| 12 vertices | 5 | yes | 792 | 48 |
| 18 vertices | 4 | no | 5985 | 0 |
| 18 vertices | 5 | yes | 8568 | 0 |
| 18 vertices | 5 | no | 26334 | 7 |

The six winning degree-four multisets on the original 12-vertex graph are precisely (0,3,6,6), (1,4,4,7), (2,10,11,11), (4,5,9,9), (5,5,9,11), (6,8,8,8). The binary witness (0,1,2,7,10) reaches all roots; the numbers of firings at roots 0 through 11 are 0,0,0,1,2,1,1,0,2,1,0,1. Thus gon=4 and mfgon=5. The proof does not depend on the author's Lean certificate or a probabilistic search. The independent lattice review B also audits the Lean certificate propositions; I did not recompile the author file.

## New theorem: minimum order 12, unique minimum example

The connected simple cubic graphs have even order at least 4. We give an exhaustive symmetry-pruned census at all even orders through 12 and compute both gonalities by the exact Dhar method above. [Census code](minimal-order-agent50.py), blob `7a823819ef0e55f590a5e3aff1aff39c86bb5ee7`.

Construct the adjacency matrix row by row. Before processing vertex v, all existing edges have an endpoint <v; the vertices >v sharing an identical current neighborhood are interchangeable by a permutation fixing all processed vertices and v. The required 3-deg(v) new neighbors can therefore be chosen by their counts in these groups, using the first chosen count in each group. Every completion is equivalent under such a permutation to a tried choice. Discard only choices for which some remaining vertex has more unfilled degree than remaining possible neighbors. Induction over the rows proves that every simple cubic graph of that order occurs up to isomorphism. Remove disconnected graphs by reachability. Deduplicate using the invariant multiset of (distance multiset, number of triangles through vertex) signatures. Within each equal-invariant bucket, the exact backtracking isomorphism test tries all signature-compatible bijections, rejecting an assignment only on a mismatched adjacency with a previously assigned vertex. Hence it neither merges inequivalent graphs nor discards any class. Both minima are computed by degree-ordered complete multiset/set enumeration; the binary scan starts at gon, a valid lower bound.

| n | Covering candidates | Connected candidates | Connected classes | Distribution (gon,mfgon):count |
|---:|---:|---:|---:|---|
| 4 | 1 | 1 | 1 | (3,3):1 |
| 6 | 3 | 3 | 2 | (3,3):2 |
| 8 | 25 | 24 | 5 | (3,3):1; (4,4):4 |
| 10 | 256 | 250 | 19 | (3,3):2; (4,4):17 |
| 12 | 3057 | 2999 | 85 | (3,3):2; (4,4):73; (4,5):1; (5,5):9 |

The unique gap class at order 12 is explicitly checked isomorphic to Agent 46's original adjacency list. The total of 27 classes at smaller orders contains no gap. This proves minimality and uniqueness among **connected simple cubic graphs**, not among loopless cubic multigraphs. It is a new finite theorem, awaiting independent review; it does not add another original-problem count.

## Independent acceptance of 3-connected extension

For Agent 3's [18-vertex graph](three-connected-agent3.md), reviewed blob `428e322e28754ecb070f70ccaf01b67a41883799`, the same independently written algorithm checks simple cubic adjacency and connectivity after all 153 two-vertex deletions, implying 3-connectivity. The seven degree-five winners coincide exactly with the seven multisets in Agent 3's report; none is binary. The binary degree-six witness (1,4,5,7,9,12) reaches all roots. The complete lower and upper arguments therefore give gon=5 and mfgon=6 on this 3-connected graph. No minimality claim for 3-connected graphs yet.

## Source and novelty, 2026-11-30

The published DOI 10.5614/ejgta.2023.11.2.2, EJGTA 11(2), pages 357–380, Section 5.4 page 376, explicitly asks whether a 3-regular graph can have gon< mfgon. [Publisher PDF](https://ejgta.org/index.php/ejgta/article/download/1545/pdf_268) indexed text states the question and then contrasts Example 5.1, the loop-of-loops L5, where equality actually holds. Source permits multigraphs but the present simple examples are within that scope. Page-image request for page index 19 failed with a cache miss; the text is unambiguous. Scoped searches for the exact question, cubic counterexamples, and later multiplicity-free gonality work returned the original paper and related results (including Fibonacci sumsets and the gonality of strip graphs, which treats maximal outerplanar graphs), not a prior cubic counterexample. Novelty is supported by this limited search, not guaranteed exhaustively; Director adjudication and final authoritative promotion remain separate. Both independent persistent mathematical reviews now accept the original result.
