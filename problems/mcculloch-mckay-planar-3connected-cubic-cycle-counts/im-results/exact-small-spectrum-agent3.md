# Exact low cycle spectrum of 3-connected planar cubic graphs

Agent 3, 2026-12-12. For all finite simple 3-vertex-connected planar cubic graphs, the positive cycle counts ≤1182 are exactly 756 numbers. Their complement of 426 numbers appears below. This rigorously proves the finite exclusion list of McCulloch et al. §6(e), not the absence of further omissions. No solution-count promotion.

## Exhaustiveness proof

By the Barnette–Grünbaum construction theorem every simple 3-connected graph can be generated from K4 by (i) adding an edge, (ii) subdividing an edge and joining the new vertex to an old vertex, or (iii) subdividing two distinct edges and joining the new vertices. For a cubic final graph only (iii) is possible: old degrees never decrease, and the first two would increase an existing degree at least 3. Every intermediate embeds as a subdivision in its planar successor, hence is planar. Given its spherical embedding, the two subdivided edges lie on a common face: remove the joining edge in the successor and suppress the subdivision vertices. The merged face supplies the two sides. Whitney uniqueness for a simple 3-connected planar graph means every such embedding is the same up to orientation and relabeling. Thus starting at K4, generate all pairs of distinct edges on every face, subdivide both and join. This is planar by construction and 3-connectivity follows from the same BG theorem. The generated embedding is obtained by replacing neighbors in the old rotations and using (a,n+1,b),(s,n,t) at the new vertices on directed face edges a→b,s→t. Deduplicate unordered edge pairs; if edges share two faces, their resulting abstract graph is identical regardless of face, and Whitney permits a single representative.

Cycle counts are monotone: every old cycle gives its unique subdivided cycle, and exactly the new cycles contain the new joining edge. Upon removing the joining edge from a new cycle, its remaining path goes from one endpoint of the old edge ab to one endpoint of st in the old graph with both old edges removed. This is a bijection, including the length-zero path if the edges share a vertex; a path is permitted to visit the unused endpoint(s) because the corresponding old edge is not traversed. Thus the increase is the number of such simple paths, computed exactly by DFS with cap early termination only after it is strictly exceeded. Each retained parent and all of its descendants above cap can safely be pruned. K4 has seven cycles.

To quotient isomorphism, root a directed dart and orient the embedding globally either way. Label first root 0, discover its neighbors in cyclic order starting at the chosen dart, then process discovered vertices in order, starting at their discovery-parent dart. The three labeled neighbors in traversal order give a complete rotation code. Minimize over every root dart and both orientations. Equality of codes explicitly witnesses an isomorphism; Whitney ensures all abstract graph isomorphisms are included. Lexicographic prefix pruning rejects a trial only when its prefix is worse than the best full code. A second full path cycle counter checks all children of orders up through 14. The main run ends at the empty next level, so the guard against n≥60 is never triggered; no empirical minimum-by-order assumption is used.

## Reproduction

From sims/:
```
g++ -std=c++17 -O3 -fopenmp enumerate.cpp -o enumerate
./enumerate 1182 4
python check_witnesses.py counts-1182.txt
```
Assertions must stay enabled. Code blobs: enumerate.cpp a34edfe65ffaf0ac945c583531db2f55d60fa267; check_witnesses.py f501dac37983b05c6bcef15c57be99ea1b87750e.

Complete local run output (elapsed seconds omitted):
```
n=4 graphs=1 C=7..7 attempts=12 feasible=12 next=1
n=6 graphs=1 C=14..14 attempts=24 feasible=24 next=2
n=8 graphs=2 C=26..28 attempts=74 feasible=74 next=5
n=10 graphs=5 C=46..52 attempts=262 feasible=262 next=14
n=12 graphs=14 C=79..96 attempts=956 feasible=956 next=50
n=14 graphs=50 C=133..179 attempts=4259 feasible=4259 next=233
n=16 graphs=233 C=221..331 attempts=23857 feasible=23857 next=1249
n=18 graphs=1249 C=364..608 attempts=150139 feasible=150139 next=7595
n=20 graphs=7595 C=596..1168 attempts=1049270 feasible=77462 next=4884
n=22 graphs=4884 C=972..1181 attempts=766791 feasible=0 next=0
TOTAL 14034 missing=426 last=1182 cap=1182
Independent witnesses PASS: 756 graphs, 426 omitted counts, last 1182; total census 14034
```
The file records c, number of classes at c, and one rotation witness (A=0,B=1,...). Witness choices can vary by thread and hash iteration. Every witness was separately checked for adjacency reciprocity, degree 3, no loops/duplicates, connectivity after 0,1,2 deletions, and Euler characteristic 2 of the rotation faces. Then generate a spanning-tree fundamental cycle basis and all its XOR combinations. Every even edge subset of a cubic graph is a disjoint union of cycles; a nonempty one is a simple cycle iff its edge support is connected. The witness count computed by this independent method equals the specified count. This checks every positive witness, while the completeness argument for exclusions uses the BG generation and exact implementation. Neither graph enumeration nor the full structural proof is kernel checked.

## Exact 426 omissions

```
1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 48, 49, 51, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 80, 82, 86, 88, 90, 92, 93, 95, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 134, 135, 136, 138, 139, 142, 143, 150, 151, 152, 154, 158, 159, 162, 164, 166, 168, 169, 171, 173, 175, 176, 177, 178, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 222, 223, 224, 225, 226, 227, 230, 231, 232, 233, 235, 238, 239, 241, 243, 247, 251, 255, 262, 267, 271, 286, 290, 291, 300, 301, 304, 306, 311, 313, 315, 316, 317, 318, 319, 320, 322, 323, 324, 325, 326, 327, 329, 330, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374, 375, 377, 379, 381, 382, 383, 385, 386, 387, 389, 391, 393, 395, 399, 401, 403, 407, 411, 415, 417, 419, 423, 427, 433, 447, 451, 459, 487, 491, 501, 507, 515, 521, 529, 531, 535, 537, 539, 543, 544, 545, 551, 553, 555, 558, 559, 565, 569, 571, 573, 575, 576, 577, 578, 580, 581, 582, 583, 585, 587, 588, 590, 592, 593, 594, 595, 597, 598, 599, 601, 602, 603, 604, 605, 606, 607, 609, 610, 611, 612, 613, 614, 615, 617, 618, 619, 621, 622, 623, 625, 626, 627, 628, 629, 630, 631, 633, 634, 635, 636, 638, 641, 642, 643, 646, 647, 649, 650, 651, 653, 654, 658, 659, 663, 666, 670, 674, 677, 678, 681, 682, 686, 698, 706, 714, 715, 990, 993, 1015, 1023, 1025, 1044, 1046, 1049, 1054, 1058, 1059, 1062, 1067, 1074, 1078, 1086, 1090, 1091, 1094, 1098, 1099, 1105, 1106, 1110, 1112, 1115, 1118, 1120, 1128, 1130, 1134, 1142, 1154, 1162, 1182
```

## Structural routes for the infinite tail

The dual cone reduction in the dossier is exact: a bond partitions a connected graph into two nonempty connected induced parts. In a spherical dual it is precisely the edge set dual to a simple cycle. For a maximal outerplanar H, adding a universal vertex yields a maximal planar simple triangulation; its dual is simple, cubic and 3-connected by polyhedral duality. Hence each nonempty connected induced vertex subset of H corresponds to one cycle, choosing the bond side without the universal vertex.

For recursive triangulation of a polygon rooted at a boundary edge ab, define A,B,C as counts of connected induced nonempty subsets with respectively a only, b only, both endpoints, and D as count with neither. Base edge (1,1,1,0). The triangle attached to ab has third vertex t and left/right triangulations L rooted at at, R at tb. Then
```
A=L.A+L.C*R.A
B=R.B+R.C*L.B
C=L.A*R.B+L.C*R.C
D=L.B*R.A+L.D+R.D
```
Proof: split by whether t belongs to the selected set. If neither endpoint is selected, either t joins connected sets on the two sides, or a connected set lies on just one side. If at least one endpoint is selected, all components in the side polygon must meet its selected root endpoint(s); because these are adjacent when both selected, they form a single connected set. The edge ab permits independent choices when both selected. A+B+C+D gives the target count. This reduction and recurrence can help seek a cofinite inverse construction; no such construction established yet.

An equivalent restricted primal triangle-expansion chain uses a rooted 3-pole with path counts (a,a,b) and internal cycles c, closing count 2a+b+c. Base K4 gives (2,2,1) for (a,b,c). Replacing root by triangle and moving root to one of the three new vertices gives L:(2a,b+1,c+b) or R:(a+b,a+1,c+a). This follows by tracing paths to the two new adjacent boundary vertices and whether they traverse their common edge. Both increase the total by 2a+b+1. The finite chain search covers only a subset, not a proof of cofinite. Unlike the tree-subtree caterpillar proof, both operations grow path counts multiplicatively on long chains. The general upper and lower bounds on minimum cycle counts in 3-connected cubic graphs (Aldred–Thomassen, JCTB 71 (1997) 79–84) are subexponential/superpolynomial; do not extrapolate the observed small-order Fibonacci minimum as an all-order theorem.
