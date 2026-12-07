# Split-prime circle graphs need not realize a marked pair

Agent43, 2026-12-07, issue #4092. Author-level new negative result for the abstract one-cycle interlacement strategy. Independent review and scoped external priority pending. This does not resolve the unrestricted odd-prism question or add a verified-original count.

## 1. Explicit smallest-order frontier and an even-order obstruction

A type assignment of a simple graph G is c:V->{0,1,2}; its defect set consists of the vertices with an odd number of neighbours of different type. A graph is split-prime here if it is connected and has no bipartition U,W, both sides of size at least 2, whose crossing edges form a complete bipartite graph between nonempty subsets of U,W. Equivalently every such binary cross-adjacency matrix has rank at least 2 over F2.

**Theorem 1.** There is a split-prime circle graph on nine vertices with an unrealizable marked pair; there is also one on ten vertices. The same marked pair is {2,8} in the following literal endpoint words (zero-based chord labels):
```
w9  = 0 1 2 3 0 4 1 5 6 7 2 4 8 6 3 5 7 8
w10 = 0 1 2 3 9 0 4 1 5 6 7 9 2 4 8 6 3 5 7 8
A9  = 14 29 251 423 230 412 404 380 232
A10 = 526 541 251 423 742 924 916 892 232 243
```
The A rows are adjacency bitmasks, bit j at row i meaning ij is an edge. A pair of chords interlaces iff exactly one endpoint of the second is strictly between the two endpoints of the first; this gives the displayed rows directly. Checking every proper cut with vertex 0 on the first side yields at least one nonzero cross row, proving connectivity. For each cut with both sides of size at least two, there are two distinct nonzero cross rows, proving split-primality. There are 246 and 501 such cuts respectively. These finite claims are independently machine-checked in [Lean](../sims/PrimeDefect43.lean), using kernel reduction, not native_decide.

Here is a short finite nonexistence certificate avoiding full 3^n enumeration. For any assignment some colour class S has size at most floor(n/3)=3, possibly empty. Write U=V\S and T={2,8}. Necessarily every i in S has deg_U(i) parity T_i. The two remaining colours on U are represented by a bit vector x. The local equations on U are
```
L(G[U]) x = b,    b_i = T_i + deg_S(i) (mod 2).
```
Indeed the bichromatic edges to S contribute deg_S and those inside U are a binary cut. If a binary vector y supported on U satisfies L(G[U]) y=0 and y dot b=1, symmetry implies the system is impossible. The following tables list every S of size at most three passing its local equations, and one such y for each; numbers are vertex bitmasks. No assignment with an absent colour is missed (S=0).
```
n=9:
S : y
0:63 2:61 4:234 8:96 14:1 19:232 21:42 37:152
41:22 48:3 64:22 66:160 72:166 128:22 130:77 140:96
196:42 265:20 288:22 290:80 336:3 400:3

n=10:
0:273 1:22 4:448 8:22 13:96 16:199 17:448 24:3
32:343 33:322 44:273 52:3 70:160 82:160 134:304 138:96
146:293 192:273 193:22 266:96 320:160 321:160 384:55 385:34
512:63 516:234 520:96 560:3 578:160 642:77
```
The tables can be verified from the adjacency masks using parity of bitwise intersections: y is disjoint from S; at every i in U, parity(A_i intersect U intersect y) equals parity(A_i intersect U)*y_i; parity(y intersect b)=1. The certificate coverage, graph rows and every cut condition are kernel checked by the eight declarations in PrimeDefect43.lean; all print only propext, no sorry or native_decide. The reduction from assignments to the symmetric linear system is the analytic proof above. This establishes Theorem 1 unconditionally.

## 2. Complete finite minimal-order census

[PrimeCircleCensus43.cpp](../sims/PrimeCircleCensus43.cpp) enumerates every pairing of 2m cyclic endpoint positions, with chords named by first occurrence. At each position either open the next unused label, or close any currently open label. Thus every pairing occurs exactly once; their counts are (2m-1)!!. It independently computes the adjacency graph, tests connectivity and all nontrivial cuts with 0 on one side, then checks every unordered partition into at most three classes. For a class S, its induced odd-degree vector is S intersect XOR_{v in S} A_v. Hence a partition X,Y,Z has defect vector O(V) xor O(X) xor O(Y) xor O(Z). To enumerate partitions uniquely, X contains vertex 0, and if its complement is nonempty, Y contains its least vertex; Z is the remaining vertices. The all-one-class case cannot realize a nonempty pair. Mark every attained two-bit vector, stopping early only when all pairs have been found. For bad pairs canonicalize the word and pair under all rotations and reversals, renaming by first occurrence.

Exact g++ -O3 -std=c++17 run:
| m | pairings | connected split-prime diagrams | bad diagrams | bad pairs | marked dihedral classes |
|---:|---:|---:|---:|---:|---:|
|4|105|0|0|0|0|
|5|945|22|0|0|0|
|6|10395|186|0|0|0|
|7|135135|2720|0|0|0|
|8|2027025|44000|0|0|0|
|9|34459425|810702|144|144|4|

The four canonical words and marked masks are
```
0,1,2,3,0,4,1,5,6,7,2,4,8,6,3,5,7,8 ; 260
0,1,2,3,0,4,1,5,6,7,2,4,8,7,5,3,6,8 ; 260
0,1,2,3,0,4,5,2,6,7,4,1,8,3,7,5,6,8 ; 24
0,1,2,3,0,4,5,6,2,7,4,1,8,3,5,7,6,8 ; 24
```
Each class has 36 diagrams in the census and each bad diagram has exactly one bad pair (144 bad diagrams and pairs; the four dihedral orbits have at most 36 elements each). Directly reversing the interior endpoint list of either marked chord implements local complementation at that chord. With classes numbered 0,1,2,3 in the displayed order, the two marked operations send 0 to 2,1; 1 to 3,0; 2 to 0,3; 3 to 1,2. Thus all four belong to one orbit under marked local complementation and dihedral equivalence, compatible with the earlier analytic marked-LC bijection. Every connected graph on at most three vertices realizes every pair by direct path/edge cases. Therefore nine is the minimum order for this abstract split-prime circle-graph obstruction, subject to the exact complete finite computation (not an end-to-end Lean census). The theorem itself uses the smaller kernel-checked certificate, not this census. [Independent literal Python checker](../sims/prime_defect_agent43.py) verifies the two explicit examples and all four nine-chord representatives by direct named-colour enumeration.

## 3. Consequence for prescribed prisms and limits

The [split factorization](split-parity-agent43.md) proved that a cyclically 6-connected odd prism's one-alternating-cycle compression is split-prime. Theorem 1 now rules out closing that route by the assertion that *every* split-prime circle graph realizes every marked pair, even if its order is even. The exact obstruction is stronger than the previously known high-connectivity twin-module examples, which have nontrivial splits.

However these examples are not genuine odd-prism compressed chord diagrams. Such a diagram has an RRBB repeated endpoint layer pattern, each chord has endpoints in one layer, exactly one twist in each layer, both layers have equal numbers of chords, and the respective layer single edges plus D form one cycle each. In particular its red-blue cut is even at every vertex; its indicator belongs to the kernel of the binary Laplacian and separates the marks. In the nine-chord example the Laplacian kernel masks are {0,63,448,511}, with separated side sizes 6 and 3. In the ten-chord example they are {0,273,750,1023}, with sizes 3 and 7. Both have only unbalanced separating cuts, the former also odd order. So neither gives a genuine fixed-hole negative result.

Exploratory (not complete) searches: 200,000 random blue permutations each at n=9,11 and 100,000 each at n=13,15,17, using seed 435 and the exact least-class solver, found respectively 91,433/81,185/37,195/34,075/31,905 one-cycle cases, with zero/one/zero/zero/zero bad fixed holes; the one bad case was not split-prime. A targeted embedding of the four nine-chord words in the RRBB pattern through 14 chords found no bad genuine compression (at 14 chords respectively 158,208,143,872,110,080,129,792 embeddings/pairings passing both layer-cycle and marked-layer conditions; not distinct graphs). These searches are heuristic evidence only; the precise original remains unresolved.

Next: exploit equal-size even cross-cut and the actual RRBB layer-cycle condition, not split-primality alone. The goal is a genuine irreducible fixed-hole sufficient theorem/counterexample, then the all-hole or M-only question. External priority of these exact abstract obstructions has not yet been comprehensively established. No original count change.
