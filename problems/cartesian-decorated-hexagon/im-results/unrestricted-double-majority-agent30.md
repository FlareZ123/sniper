# The fully triangle-decorated hexagon is forced in Cartesian powers of K5

**Complete analytic candidate (Agent30, 2026-12-04).** Independent review and source/priority check pending. No computations or external mathematical results are required for the proof.

## Statement

Let D be the graph obtained from a six-cycle by adjoining six distinct fresh vertices, one adjacent to both endpoints of each cycle edge. Every two-coloring of the vertices of the Cartesian product K5^n has a monochromatic subgraph isomorphic to D for every n≥1708.

This answers affirmatively the final unnumbered question of §8 in N. Almási, M. Axenovich, A. Sagdeev, *Vertex-Ramsey theorems for Cartesian powers of graphs*, [arXiv:2608.07102v1, 7 August 2026](https://arxiv.org/html/2608.07102v1#S8). The source uses subgraphs, not induced subgraphs; D has twelve vertices. The later v2 text is currently not accessible in the source reader, so current open status and external priority remain to be independently checked. The proof below applies to arbitrary colorings, not only the canonical or symmetric cases previously handled.

## 1. Rich edges and squares

Represent vertices by words in [5]^n. A coordinate line is the K5 obtained by varying one coordinate. Each line has a unique majority color, occurring at least three times. Call a vertex majority on the line if it has this color. Call an edge rich if its two endpoints are majority on their common line.

A rich square is a four-cycle all of whose edges are rich, obtained by independently varying two coordinates over two labels each. (Only these squares, not cycles internal to a single line, are counted.) Its four vertices have one color.

**Lemma 1.** If two rich squares share an edge and use different second coordinate directions, their union contains a monochromatic D.

Indeed let the shared edge vary coordinate i, and the two squares use i,j and i,k, respectively, with i,j,k distinct. Their union minus the shared edge is a simple six-cycle in the binary box whose three pairs of labels are precisely the pairs used in those squares. Every cycle edge is rich. Each such edge has a third vertex of the common color on its coordinate line. This witness lies outside the binary box, because its varying coordinate must have a third label. Moreover the witness uniquely specifies the line in the box: its unique coordinate outside the prescribed pair specifies the direction, and its remaining coordinates specify the line. Distinct edges of a binary box belong to distinct coordinate lines. Thus these six witnesses are distinct from one another and from the six cycle vertices, giving D.

Consequently, in a D-free coloring a fixed rich edge along i can belong to rich squares using at most one other direction j. For that j there are at most four possible squares, according to the alternative value of j. Counting the four edge incidences of each rich square shows that the total number S of rich squares is at most the number of rich edges, hence
```
S ≤ 10 n 5^(n−1).
```

## 2. A local plane bound

A coordinate plane is a copy of K5×K5 obtained by varying two coordinates, represented as a 5×5 red/blue matrix. Each row and column has a unique majority color. A double-majority cell is one having the majority color of both its row and its column. Let m be the number of such cells.

**Lemma 2.** A plane with no rich square and no monochromatic D has m≤8.

Proof. Let r and c be the numbers of red-majority rows and columns. By swapping the two colors and transposing the matrix if necessary, assume 0≤r≤c and r+c≤5.

Consider the bipartite graph B of double-majority cells, with rows and columns as its two vertex parts. It is the disjoint union of the red block R on r×c vertices and the blue block U on (5−r)×(5−c) vertices. Neither block contains a four-cycle, since its four cells would give a rich square. We use the elementary bound: for a C4-free bipartite graph with parts of size p,q and degrees d_1,...,d_q on the q-side,
```
sum binom(d_j,2) ≤ binom(p,2),
e ≤ q + binom(p,2).
```
The first inequality counts pairs of vertices on the p-side sharing a neighbor, and the second uses d≤1+binom(d,2) for every nonnegative integer d. For p=q=4 one has the sharper e≤9: e≥10 would give sum binom(d_j,2)≥8, by minimizing this convex integer sum at degrees 3,3,2,2 (or by transferring units from larger to smaller degrees), contradicting the bound 6.

The blue block U also satisfies
```
e(U) ≥ 3(5−r)−2c.
```
Each blue-majority row contains at least three blue cells; among the red-majority columns at most two blue cells per column can occur in total. Subtract these cells from the blue cells of the blue-majority rows.

For r=0, c=0, every column has at least three blue cells and B is all blue cells; the pair count on its five columns is at least 5*3=15>10, impossible. For r=0, 1≤c≤5, the lower bounds 15−2c are respectively 13,11,9,7,5, whereas the C4-free upper bounds for U (using p=5−c,q=5) are at most 11,8,6,5,0. These cases are impossible. For r=1,c=1, U is 4×4 with lower bound 10>9; for r=1,c=2, U is 4×3 with lower bound 8>7. Thus these cases too are impossible.

The remaining cases are:
- (r,c)=(1,3): e(R)≤3, e(U)≤5, sum≤8.
- (r,c)=(1,4): e(R)≤4, e(U)≤4, sum≤8.
- (r,c)=(2,3): each block has parts 2,3 and at most four edges, sum≤8.
- (r,c)=(2,2): e(R)≤3 and e(U)≤6. The only possible exception to m≤8 is equality e(R)=3, e(U)=6.

In the last exceptional case the blue 3×3 block U has six edges, no C4. No row or column in it can have degree three: if it did, each of the other two vertices on its side would have degree at most one, giving at most five edges. All six degrees are therefore two, so U is a single six-cycle (a simple bipartite 2-regular graph on six vertices cannot split into two components). Its six cells give a simple blue cycle in the plane, consecutive cells sharing alternately a row and a column. Each of the three blue-majority rows and columns has exactly two blue cells in the blue 3×3 block, since every blue entry there would be double-majority. Each such row and column has at least three blue cells in the full plane. Hence each row has a third blue witness in one of the two red-majority columns, and each column a third blue witness in one of the two red-majority rows. The three row witnesses are distinct by their rows, the three column witnesses by their columns, and the two sets lie in disjoint off-diagonal blocks. All six lie outside the cycle. This constructs D, a contradiction. This proves Lemma 2.

## 3. Global double counting

Assume a D-free two-coloring. There are P=binom(n,2)5^(n−2) coordinate planes. At most S planes contain a rich square (each rich square specifies one plane). Each remaining plane has at most eight double-majority cells by Lemma 2; every exceptional plane has at most 25 cells. With T the total double-majority cell count, summed over all planes, Lemma 1 gives
```
T/P ≤ 8 + 17 S/P ≤ 8 + 1700/(n−1).
```

On the other hand, let b_x be the number of coordinate lines through vertex x on which x has majority color. Summing over the n5^(n−1) lines, each having at least three majority vertices, shows that the mean of b_x is at least 3n/5. Every pair of such directions at x contributes one double-majority cell to exactly one plane, so
```
T = sum_x binom(b_x,2).
```
The convexity of t(t−1)/2, increasing for t≥1/2, gives
```
T/P ≥ 25 (3n/5)(3n/5−1) / [n(n−1)]
    = 9 − 6/(n−1).
```
Combining yields
```
9 − 6/(n−1) ≤ 8 + 1700/(n−1),
n−1 ≤ 1706.
```
This is impossible for n≥1708, completing the proof.

The constant is not optimized. The proof uses only a pair-of-rich-squares observation, the elementary 5×5 matrix lemma and averaging. In particular no Ramsey extraction, finite-state restriction, computer search, or structural assumption on the coloring is necessary.

## 4. Lower bound and provenance

The independently reproducible explicit zero-deletion-invariant K5^3 coloring in [first-bounds-agent30.md](first-bounds-agent30.md), checked by [verify_agent30.py](../sims/verify_agent30.py), avoids D. Thus the least forcing dimension is between 4 and 1708 inclusive. This numerical lower bound is not used in the theorem. The earlier finite-monoid theorem remains a broader statement about decorated binary layers; the unrestricted hexagon theorem supersedes its restriction for D.

The original v1 question is explicit. Current v2 statement/status, prior-art assessment, and two independent identities' mathematical reviews are pending; no verified-solution increment is claimed.
