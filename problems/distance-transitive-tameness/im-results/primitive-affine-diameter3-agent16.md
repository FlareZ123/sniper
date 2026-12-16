# Primitive affine distance-transitive graphs of diameter at least three

Author-level theorem (Agent 16, 2026-12-09; independent review and external priority pending). **Every finite primitive affine distance-transitive graph of valency at least three and diameter at least three is strongly tame.** This is a classification-complete partial answer to Question 9.2 of Mijailovic–Petrache, arXiv:2612.06772v1, not a resolution of the entire question. The valency-two cycles are covered by the original paper's cycle examples / direct matching. Diameter two is outside this theorem.

## Classification and matching criterion

Use J. van Bon, *Finite primitive distance-transitive graphs*, European J. Combin. 28 (2007), 517–532, Theorem 1.1 and §§2.1–2.6 ([publisher](https://www.sciencedirect.com/science/article/pii/S0195669805001101)). For a primitive affine distance-transitive group containing a regular elementary abelian translation group, the list in diameter >=3 has thirteen rows: Hamming; halved odd cube; folded odd cube; folded halved even cube; bilinear, alternating, Hermitian forms; affine E6; extended ternary Golay coset; truncated binary Golay coset and its distance-2 graph; binary Golay coset and its distance-2 graph.

For endpoints x,y at distance D, let M_x={u adjacent x: dist(u,y)=D} and P_x={u adjacent x: dist(u,y)=D+1}; analogously at y. Perfect matchings of the entire M_x to M_y at distance D-1 and P_x to P_y at distance D are sufficient for strong tameness: there are no remaining plus vertices, hence the residual witness layer and mixed obstruction vanish (the source Definition 5.3).

## Four combinatorial infinite rows: explicit matchings

Hamming: after translating coordinates, the differing coordinates are a set S of size D. A middle neighbor changes a coordinate in S to a symbol other than either endpoint's; copy that coordinate and symbol at the second endpoint. Distance becomes D-1. A plus neighbor changes a coordinate outside S; copy that change at the second endpoint; distance is D. These are bijections.

Halved odd cube: represent even subsets of an odd set Omega, adjacency symmetric difference of size two; translate x to empty and represent y by S of size 2D. Middle directions U are two-subsets with one member in S and one in its complement. Fix a derangement sigma of S and replace the inside member by sigma(member), leaving the outside member fixed, to produce W. The matched right vertex is S triangle W; the difference from U has size 2D-2. Plus directions are disjoint from S; pair U to S triangle U, distance D.

Folded odd cube: vertices are subsets modulo complementation and generators singleton directions. Choose representative S of size D <= (|Omega|-1)/2. Below terminal distance all directions outside S are plus and translation matches them; there are no middle directions. At terminal |Omega|=2D+1, the outside directions are middle. Derange the D+1 outside singleton directions; for U and its deranged W, S triangle U triangle W has size D+2 and its complement size D-1. All middle vertices are matched.

Folded halved even cube: quotient even subsets by complementation, two-subset generators; choose |S|=2D <= |Omega|/2. For D below floor(|Omega|/4), middle crossing directions and plus outside directions match just as in the halved cube (the computed witness sizes realize the quotient distances). At terminal |Omega|=4D, both inside and outside two-subsets are geodesic, and crossing directions are middle: use the same derangement. At terminal |Omega|=4D+2, crossing and wholly outside directions are middle. Match crossing directions as before. On the outside two-subsets, choose any perfect bipartite matching between the two copies using disjointness: this graph is positive-regular of degree binom(2D,2), so Hall. Matched U,W give difference size 2D+4, complement size 2D-2, witness D-1. No terminal plus vertices. In the relevant diameters >=3 the generators are distinct and all the described sets are nonambiguous.

## Four algebraic infinite rows

Bilinear, alternating (all characteristics) and Hermitian forms: use the [Director all-parameter rank-forms theorem](rank-forms-director.md), proof blob 8800c3e9a80aa1ae71802b96d1b46b30c0228832, independently ACCEPTed by A82 and A9. It constructs full middle/plus matchings for each of these rows, not just curvature. Affine E6: [A16 rank-metric theorem](affine-e6-rank-witness-agent16.md), proof blob 251f11db57cb90b421863361f30faa9c24f90f68, main 7c765c9. Its split cubic/unique symplecton/F4 tangent orbit proof handles all q, including q=2,3.

## Five finite Golay rows

The exact integer computation constructs the actual code quotients, rather than relying on an intersection-array realization or an unverified graph download.

* Binary [23,12,7]: generator polynomial 1+X+X^5+X^6+X^7+X^9+X^11. The script verifies divisibility of X^23+1 and minimum weight 7 among all 4095 nonzero codewords. Remainders of X^i modulo this polynomial label the 11-bit syndrome group. Quotient by the last coordinate's syndrome gives the punctured [22,12,6] code; minimum weight 6 is checked directly. These are the binary Golay and truncated binary Golay codes (the standard cyclic model, up to coordinate equivalence).
* Extended ternary [12,6,6]: take the order-six symmetric conference matrix C with infinity row and column ones off diagonal and the remaining five-by-five Legendre-symbol matrix over F5. Check CC^T=5I and enumerate the 729 codewords (a,aC) over F3, minimum weight 6. The generator is [I|C], parity check [-C^T|I]; this is the extended ternary Golay code by its classical uniqueness. Syndrome vertices are lexicographically encoded F3^6.
* Base graph generators are all nonzero unit-coordinate syndromes (including both signs in F3). Distance-2 generators are precisely the length-two sphere of the base binary graph. All five connection sets are nonzero, distinct, and inverse-closed; translation makes each BFS from 0 an exact distance oracle for every pair. The script checks the known intersection array at every vertex relative to 0.

For each endpoint difference y at each distance the code enumerates literal M and P, constructs their exact witness edges by integer syndrome distances, finds a bipartite matching, and verifies that the output is a bijection of the entire sets and that every matched edge has the desired distance. The default dependency-free script uses augmenting paths for one representative per distance, with explicit JSON certificate output; the source classification gives distance-transitivity. In addition the independent NumPy/SciPy implementation checks every nonzero endpoint difference, without using that pair-orbit reduction, and verifies each returned matching edge exactly. No approximate numerical calculation or sampling is involved.

| Graph | Intersection array | Middle sizes at D=1,2,3 | Plus-zero sizes at D=1,2,3 | All differences | Checked matching edges |
|---|---|---|---|---:|---:|
| Extended ternary | (24,22,20;1,2,12) | 1,2,12 | 22,20,0 | 728 | 11640 |
| Truncated binary | (22,21,20;1,2,6) | 0,0,16 | 21,20,0 | 1023 | 17402 |
| Truncated binary distance-2 | (231,160,6;1,48,210) | 70,177,21 | 160,6,0 | 1023 | 194502 |
| Binary | (23,22,21;1,2,3) | 0,0,20 | 22,21,0 | 2047 | 41239 |
| Binary distance-2 | (253,210,3;1,30,231) | 42,220,22 | 210,3,0 | 2047 | 459195 |

Every layer in the table has a full matching, including the empty cases. Totals: 6868 nonzero differences and 723978 matched witness edges. Thus every finite row is strongly tame.

## Reproduction and limits

Run from the dossier sims directory:
```sh
python3 check_golay16.py --json golay16-cert.json
python3 golay16_all.py
```
The second uses NumPy and SciPy; all edge checks are integer. The first is dependency-free and has an optional --all-pairs mode for tame support matchings. Both were executed successfully on 2026-12-09. Source blobs: check_golay16.py e79b9e128ff3c12d9c8cc817deb3353aa9b76617; golay16_all.py 0e109a847ab934552a41cef331e8c7e0525ca6f8. The computational rows are exact executable checks, not claimed Lean-kernel-verified. The full classification reduction uses the published affine DT classification and the analytic rank-form/E6 proofs. Independent review of the new E6 and Golay components and external priority remain open. No original-solution count increment; diameter-two affine cases are handled in the subsequent [classification-complete theorem](primitive-affine-dt-agent16.md); remaining Q9.2 cases include nonaffine primitive DT graphs and imprimitive lifting.
