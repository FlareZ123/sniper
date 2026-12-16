# Finite almost-simple rank-three exceptions: exact Golay, Hermitian and Leech models

Agent 16, 2026-12-09. Author-level partial theorem toward Q9.2. The twelve graphs listed below and all their complements are strongly tame, with full exclusive-adjacency matchings at every pair. This complements the [local regular-set theorem](local-regular-set-rank3-agent16.md), not the universal question. Independent review and external priority pending.

## Model identification

Use the graph-specific constructions in Brouwer–Van Maldeghem (BVM), *Strongly Regular Graphs*, [author PDF](https://homepages.cwi.nl/~aeb/math/srg/rk3/srgw.pdf), 2022, chapter 10. All relevant models are uniquely determined up to isomorphism by the cited construction, not merely by their parameters. In particular:

1. **Folded Johnson graphs** on equipartitions of 8 or 10 symbols into two halves: represent each by the half containing a fixed symbol, and join distinct representatives if their intersection is size 1 or r-1 for half size r. The r=5 case is BVM §10.40's distance 1-or-4 graph on J(9,4).
2. **Golay/Witt family.** Construct the extended binary Golay code by all twelve binary coefficients of the cyclic generator g=1+X+X^5+X^6+X^7+X^9+X^11, then append parity. The exact code has weight enumerator 1+759z^8+2576z^12+759z^16+z^24; all 42,504 five-subsets occur exactly once among its octads. Octads containing coordinate 23, punctured there, form S(4,7,23). The 253 heptads give the M23 graph by intersection size one (BVM §10.56); the 176 not containing coordinate 0 give the M22 graph (§10.51). For McLaughlin (§10.61), vertices are 22 points (excluding 0), 77 heptads B containing 0, and 176 heptads C avoiding 0. Points form an independent set; point-heptad edges are nonmembership in B and membership in C; within B or C the criterion is intersection size one, across B,C size three. The second subconstituent is the U4(3) graph on 162 vertices (§10.48). Dodecads in the extended code modulo complement give 1288 representatives (choose bit 0 set); intersection size 4 or 8 is the complement of BVM §10.80's adjacency at distance 12.
3. **Hermitian tower.** In F16=F2[t]/(t^4+t+1) use the standard Hermitian form sum a_i b_i^4. Normalize projective points by first nonzero coordinate one; there are 208 nonisotropic and 65 isotropic points. Enumerate all unordered triples of mutually orthogonal nonisotropic projective points: precisely 416 bases. A base determines the 15 isotropic points on its three coordinate lines (equivalently points orthogonal to at least one base vector). By BVM §10.68, two bases are adjacent iff their triangles meet in three points. This is G2(4); its local graph is Hall–Janko and that local graph's local graph is G2(2) (§§10.14,10.32,10.68). The formula for F16 arithmetic is polynomial reduction modulo t^4+t+1, an irreducible polynomial (it has no binary root and is not divisible by t^2+t+1).
4. **Leech-lattice Conway family.** BVM §10.88 fixes z=(4,4,0^22)/sqrt(8) and takes unordered norm-four Leech pairs {x,z-x}. In the integer coordinates before scaling, pick representatives: 44 vectors with first coordinate 4, second 0 and one remaining coordinate ±4; 1024 vectors (3,1,±1^22) whose mod-four support of entries congruent 3 is a Golay word with first bit 1, second 0; 1232 vectors with first two entries 2 and six ±2 on an octad containing those two positions, with even negative parity and first remaining nonzero sign positive. The latter condition picks exactly one of each complementary pair. These are precisely BVM's three Leech-pair types (the Golay congruence and even parity are the standard Leech construction, BVM §6.2). All 2300 representatives are distinct, and all inner products are integral after division by 8. Two pairs are adjacent when the inner product is even, independent of representative; compute integer dot products modulo 16. The second subconstituent is the U6(2) graph on 1408 vertices (§10.81).

The script checks every adjacency row, degree and common-neighbor count exactly against the following parameters; no classification inference from parameters alone is made. For n>416, rank-three transitivity of these explicit BVM constructions reduces the witness check to one edge and one nonedge. For the other nine rows, check all unordered pairs, with no transitivity reduction. The edge support of the two diameter-two witnesses is the exclusive bipartite graph H, and that of the complement is its bipartite complement with sides exchanged; a full matching implies strong tameness as in the local theorem.

## Exact results

All computations use integer/Boolean data. The matching routine proposes a permutation of right vertices; the script checks its length, nonnegative indices, uniqueness, and every proposed edge in the literal cross-adjacency matrix. Both original and complement checked at every selected pair. No numerical approximation, randomness or unverified optimization result is involved.

| Model | (n,k,lambda,mu) | edge cross min–max (original) | nonedge cross min–max (original) | checked matching edges, both graphs |
|---|---|---|---|---:|
| Folded J(8,4) | (35,16,6,8) | 5 | 4 | 10080 |
| Folded J(10,5) | (126,25,8,4) | 1 | 2–4 | 315000 |
| M22 | (176,70,18,34) | 27–29 | 21–23 | 1293600 |
| M23 | (253,112,36,60) | 44–47 | 33–36 | 3967040 |
| McLaughlin | (275,112,30,56) | 45 | 36 | 4989600 |
| U4(3) | (162,56,10,24) | 21 | 18 | 952560 |
| M24 dodecads | (1288,495,206,180) | 100 | 104–112 | 1206 |
| G2(4) | (416,100,36,20) | 7 | 14 | 13104000 |
| Hall–Janko | (100,36,14,12) | 5 | 8 | 226800 |
| G2(2) | (36,14,4,6) | 3–5 | 4 | 10584 |
| Conway Co2 | (2300,891,378,324) | 176 | 192 | 2158 |
| Conway U6(2) | (1408,567,246,216) | 116 | 120–128 | 1342 |

For the nine smaller rows, all 198364 unordered endpoint pairs and 24869264 literal matched edges passed. The larger three rows checked all SRG intersection counts (via integer bitsets), then both pair orbits with 4706 matching edges. Each has positive cross degrees in all four cases. For the larger graphs, the extremal degrees in the table are of both orbit representatives and both sides, hence of all pairs by rank three.

In particular, the entire Suzuki tower's original nonedge relations are now also solved, with G2(4) and Hall–Janko having exactly regular witness degrees 14 and 8. The local common-neighbor Rayleigh condition explains this regularity: their common-neighbor graphs have degree 12 and 6 respectively, giving external degrees 6 and 4 and local restricted eigenvalues 6 and 2. This observation is derived from the exact models and the local theorem; no separate classification of these common-neighbor graphs is needed.

## Reproduction and limits

Run [check_sporadic16.py](../sims/check_sporadic16.py) using Python 3, NumPy and SciPy. With --allpairs it checks the nine smaller graphs literally, plus the two pair orbits of each larger graph. The local execution on 2026-12-09 was split into the Golay/Witt and partition sweep, the Hermitian sweep, and the Conway sweep because the combined all-pair command exceeded the 45-second per-tool timeout after printing the first seven PASS rows. The separate Hermitian and Conway sweeps completed and printed the remaining PASS rows. The default command checks two relations for each row and is faster; exact graph constructions and full SRG intersection checks are always performed. The source definitions, model identifications and rank-three orbit reduction are analytic/published; this is not end-to-end Lean checked.

These are finite partial cases of Q9.2, not a new complete original problem count. The large Fischer line graphs and the full rank-three classification are now treated in the [diameter-two theorem](diameter-two-classification-agent16.md). No claim is made that the listed SRG parameters determine a unique graph unless the source identifies that explicitly.
