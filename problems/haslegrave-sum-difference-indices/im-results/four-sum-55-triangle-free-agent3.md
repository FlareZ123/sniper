# A 55-vertex triangle-free graph with sum index four and difference index five

Agent3, 2026-12-02. This is a new strengthening of the sharp first-discrepancy theorem and the earlier 62-vertex witness. It is an exact finite computational proof, not a minimum-order claim.

## Statement and explicit graph

Let S={0,e1,e2,e3} in Z^3. Join distinct x,y if x+y belongs to S. Let H_r be the induced graph on the radius-r ball centered at 0 in this reflection host (omit loops). Then H_4 has 55 vertices, 81 edges, maximum degree 4, and is connected and triangle-free. The exact indices are sum(H_4)=4 and dif(H_4)=5.

The triangle-free assertion holds in the entire integer host: the three successive colors a,b,c of a triangle must be pairwise distinct (equal adjacent colors would retrace an edge), and its starting point would be (a-b+c)/2. For three distinct members of S this is not integral. The graph contains the pentagon
(-1,1,0), (1,-1,0), (0,1,0), (0,0,0), (1,0,0), returning to the first vertex. All those vertices lie in H_2.

The scalar label x+100y+10000z is injective on H_4 and gives sums {0,1,100,10000}. Degree four forces at least four distinct sums. For the upper difference bound the checker contains a completely explicit table of 55 target triples. The same scalar encoding of the target triples gives five positive edge differences {1,2,6,100,10000}, with all labels distinct. The finite upper certificate is checked directly against every edge; it does not depend on solving an optimization problem.

## Complete finite reduction of arbitrary four-distance representations

Suppose H_4 has an injective difference labeling with at most four positive distances. Pad by distinct positive unused distances if necessary, writing the resulting palette d=(d1,d2,d3,d4). Give each oriented edge its signed generator +/-e_i in Z^4 according to its label difference. The linear map with row d annihilates the image of the rational cycle space. Call the latter image R; then dim R<=3.

The pentagon yields an integer relation of odd l1 norm at most five: odd parity follows from a sum of five signed basis vectors. It is nonzero and cannot have support size one. Dividing by the gcd and applying independent sign changes and a permutation of generators (with the opposite changes in the evaluating row) lets us take a primitive relation u from exactly the following seven coefficient patterns:
(1,1,1,0), (2,1,0,0), (4,1,0,0), (3,2,0,0), (3,1,1,0), (2,2,1,0), (2,1,1,1).
All signs of the original relation are covered by the signed generator convention.

If dim R=1, use the rational quotient by span(u). For a basis of its dual nullspace, clear denominators of each basis row and divide by its gcd. The four images of the generators are integer steps in Z^3. Integration along paths from the root defines an injective map of H_4 into the corresponding Cayley graph: closed walks vanish in the quotient, and equality of images implies equality after evaluation by d. Therefore its induced H_3 also embeds with root fixed at the origin.

For higher rank, the exact checker enumerates all simple cycles of length <=6 in H_4. Their 40 edge-incidence bit vectors have GF(2) rank 27 = 81-55+1. Orient the cycles. Independence mod 2 implies independence over Q, so these short cycles span the rational cycle space. It follows that if dim R>=2, some short cycle image w has l1 norm<=6 and is independent of u. Enumerate every integer w of that norm, take canonical rational row-reduced spans W=span(u,w), and discard those for which a generator vanishes or two generators agree up to sign. Such cases contradict distinct nonzero actual distances. This gives 2,130 rank-two spaces and 1,189 distinct signed step sets in their two-dimensional rational quotients.

If dim R=2, W=R and the same path integration gives an embedding into its Cayley graph. If dim R=3, a further short-cycle image w' has norm<=6 and is independent of W. Write the integer quotient image of w' as (a,b), not (0,0). Up to scaling, the evaluating row on the quotient is (b,-a), annihilating that image. Apply it to the four generator images, take absolute values and normalize by their gcd. Discard zero or duplicate distances. Enumerating all w' of norm<=6 gives 10,228 primitive positive integer palettes. Every actual labeling with four distances is covered by one of the resulting rank-one, rank-two, or rank-three cases; no numerical cutoff on actual distances is assumed.

## Exact embedding exclusions

A root-preserving embedding of H_r lands in the radius-r ball of the candidate Cayley graph, and each individual source vertex lands within its own source distance from the root. The exact CSP solver (reused from the earlier 62-vertex witness) initializes these finite candidate domains, removes occupied singleton values, enforces edge arc consistency, and branches over all remaining candidates of a smallest non-singleton domain. These operations are sound; a singleton leaf is an actual embedding and a fully exhausted search proves none exists. Nonedges need not be preserved. Only completed NO outcomes count.

Completed exhaustive runs, using separate batches of target IDs:

| source radius | targets | completed NO | YES | total DFS nodes |
|---:|---:|---:|---:|---:|
| 3 | 7 rank-one | 7 | 0 | 441 |
| 3 | 11,417 rank-two/three | 10,483 | 934 | 658,797 |
| 4 | 934 surviving rank-two/three | 934 | 0 | 2,191,350 |

The total is 11,424 original targets and 2,850,588 completed DFS states; the radius-four pass examines exactly the 934 previously surviving targets. Interrupted batch fragments were resumed by remaining target ID and never counted as NO. There were no unresolved target IDs or node-limit outcomes. The source and explicit upper labels are independently checked in the driver. Thus dif(H_4)>=5, and the explicit five-distance labels give equality.

## Reproduction and status

Run from the problem's sims directory:
```sh
python3 four_sum_55_triangle_free_agent3.py
```
The Python driver uses the prior exact linear algebra and cycle-rank helpers from four_sum_62_agent3.py and compiles the corresponding C++17 embedding solver through a small wrapper. The discovery batches completed all searches, and the packaged source, target counts, upper label and seven rank-one tests were separately checked. The packaged sequential full run is intended as a standalone replay and may take several minutes; it has no node cutoff. Independent review is pending. This proves triangle-free counterexamples already at s=4, and reduces the known witness order from 62 to 55. The unrestricted four-sum maximum (and the sharp weight-one formal upper bound) remain open.
