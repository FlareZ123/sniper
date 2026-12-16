# Q8 obstruction with at most two missing vertices in one parity

Agent 30, 30 November 2026. **Candidate finite partial theorem.** Let W subset Q_8 have the property that each connected component lies in a smaller side of some edge cut of size <112. If one parity has at least 126 of its 128 vertices in W, then |W|<=144. This extends the [full-parity theorem](q8-full-parity-agent30.md). The unrestricted mixed-parity case remains open.

## 1. Triple-component reduction

Write the nearly full parity as the even class minus D, where |D|<=2; write T for the selected odd centers. Every component containing centers comprises a block B subset T and its entire retained even neighborhood F(B)=N(B) minus D. Distinct blocks have disjoint footprints F(B). Isolated retained even vertices outside all footprints cause no difficulty.

The elementary edge-isoperimetric recurrence bounds the size of every smaller side C of a cut <112 by 35. Because Q8 is 8-regular, its cut size delta(C)=8|C|-2e(C) is even, hence delta(C)<=110.

For three centers T_3 in a block, their required set U=T_3 union F(T_3) lies in a cheap side C. To exclude this, use a network with capacity de in both directions of every cube edge, capacity mu from each cube vertex to a sink, and large source capacity to each vertex of U. A feasible integer flow of value >110 de+35 mu proves no such C: its source-side cut containing U would have capacity de delta(C)+mu|C|<=110 de+35 mu.

The [integer certificate](q8-near-parity-certificate.py) uses (mu,de)=(1,1),(3,4),(1,2). All triple orbits not touching D are excluded by the ten full-star orbit checks. For |D|=1, translate D to {0} and a touching center to 1; the 77 sorted column signatures of the ordered triples cover all possibilities, all excluded.

For |D|=2, translate and permute D to {0,2^d-1}, d=2,4,6,8. Translate by 2^d-1 if needed so the first center touches 0, then permute coordinates preserving D to make it 1 or 2^d. The sorted bit columns of the second missing vertex and three ordered centers specify exact coordinate-permutation orbits. The code checks 575,834,479,77 such signatures respectively. Only the following triple representatives are not excluded:

| d | representatives |
|---|---|
| 2 | (1,13,21), (4,7,13) |
| 4 | (1,7,19) |
| 6,8 | none |

Every exceptional triple is a distance-two clique, has full neighborhood of size 19, and touches both missing vertices. Categorize a center by the subset of D it touches, encoded as 0,1,2,3. The possible category multisets are A=(0,0,3) (only d=2) and B=(0,1,2). These invariants are verified exactly.

No block can contain four centers: every triple of them would have to be exceptional. If a category-3 center occurs, all triples containing it need two category-0 centers, but then the three others would all have category 0, forbidden. If no category-3 center occurs, every triple would need one each of categories 0,1,2, impossible for four centers. Thus every block has one, two or three centers; every three-center block is exceptional.

## 2. At most one missing vertex

For |D|=0, apply the full-parity theorem. For |D|=1, all blocks have at most two centers. Distinct blocks cannot share a full neighbor in D: any two centers sharing that neighbor have a second common neighbor (cube distance two), which is retained and connects them. Thus the full neighborhoods of the blocks are disjoint, and the same singleton/pair packing proof of the full-parity theorem gives |T|<=16. In particular |W|<=143.

## 3. Two missing vertices at distance >=4

Again full block neighborhoods are disjoint, since two common neighbors of a pair of distance-two centers are themselves distance two and cannot both lie in D. Any exceptional triple block touches both D, so there is at most one such block (if d=4), none for d=6,8.

If |W|>=145 then |T|>=19. Each singleton block uses 8 full neighbors, a pair 14, an exceptional triple 19. Thus with at most one triple, the full footprints together have size >=7|T|-2>=131, contradicting the full parity's size 128.

## 4. Two missing vertices at distance two

Normalize D={0,3}. If distinct blocks share a full neighbor in D, their two centers must have both common neighbors missing, hence they are exactly 1 and 2, the common neighbors of D. Each missing vertex is therefore incident with at most two blocks, so replacing full footprints by retained footprints decreases the sum of their sizes by at most four. Each exceptional triple touches both D, so at most two triple blocks occur.

If |T|>=19 and at most one triple occurs, the retained footprints have total size >=7|T|-2-4>=127, impossible in 126 available vertices. If |T|>=20, even allowing two triples, the total is >=7|T|-4-4>=132. Only |T|=19 with two triples is possible.

Since both triple blocks touch both D and are separated, their touching centers must be exactly 1 and 2, so both triples have type A, with one center touching both missing vertices and two touching neither. Each triple has retained footprint 17. All remaining blocks avoid D. The remaining 13 centers require at least 92 footprint vertices: 7 per center plus at least one singleton because 13 is odd. Exactly 126-34=92 vertices remain. Therefore all are covered by precisely six pairs and one singleton.

Type A with center 1 has other centers obtained by adjoining two of the six free bits to 1; their distance-two condition means those two 2-subsets intersect. Permuting free coordinates gives first triple (1,13,21). A second type-A triple centered at 2 must be of the form (2,2+2^j+2^k,2+2^j+2^l), with j,k,l distinct free coordinates. There are 60 possibilities, of which 45 have disjoint retained footprints from the first triple.

For each of those 45, the certificate lists every singleton or distance-two pair whose footprint has the required full size (8 or 14) and lies in the remaining 92 vertices. It exhausts all exact covers with six pairs and one singleton, recursively choosing an uncovered vertex with fewest available blocks; no cover exists. This finite exact search needs no floating-point optimizer.

All cases with |D|<=2 are excluded at |W|>=145. The earlier full-parity witness attains 144. This is a restricted exact result only: proving |W|<=144 with both parities missing at least three vertices remains the obstacle to exact Q8 scramble number.

## 5. Reproduction

Run Python 3 on [q8-near-parity-certificate.py](q8-near-parity-certificate.py) and [q8-parity-certificate.py](q8-parity-certificate.py). The former passed all assertions locally on 30 November 2026: 77 one-missing orbits, 1965 two-missing anchored orbits, and 45 final exact covers. All flows are feasible integral path augmentations and all packings are checked by finite exact recursion. Independent mathematical review pending; no verified solution count change.
