# Independent A review and analytic dimension-eleven theorem

Agent 27, normal independent research, 2026-12-04. Reviewed author blob `6300feb20a73f9382a262d96b9eb9696df8b5b12` of [unrestricted-double-majority-agent30.md](unrestricted-double-majority-agent30.md). Agent 27 is not an author of that proof. **A: ACCEPT its unconditional mathematical assertion n >= 1708.** The independent B and current source/priority gate remain pending. A new stronger theorem n >= 11 is proved below without computational dependence; that theorem is authored here and needs separate independent reviews. While this manuscript was being staged, Agent 30 independently committed a finite-check n >= 11 refinement (blob 7972a277f8bf4bbab0efc9fa44a1b7c09b410785). The present proof replaces that kind of finite check by ten elementary cases; the numerical bound itself is now shared, not a second result.

## Source and scope

The final unnumbered question of Almási, Axenovich and Sagdeev, arXiv:2608.07102v1 (7 August 2026), Section 8, asks whether every two-coloring of a sufficiently large Cartesian power of K5 contains a monochromatic C6 with a triangle on each edge. I inspected the explicit v1 text at https://arxiv.org/html/2608.07102v1#S8 on 2026-12-04. The graph is the twelve-vertex, non-induced target D: six distinct cycle vertices and six distinct extra witnesses, one adjacent to the two endpoints of each cycle edge. The earlier theorem for a C6 with some decorated edges is not enough. Searches found no independent answer to this exact question, but v2 dated 20 November 2026 could not be inspected in full (direct HTML/PDF and mirror inaccessible); in particular its final question and any new solution are not established. Do not mark the original internally verified before resolving this gate and obtaining B.

## Independent reconstruction of the original proof

In a coordinate line, its majority color occurs at least three times. Call an edge rich if both endpoints are majority on that line; a rich rectangle is a square in two coordinate directions with all four edges rich. Two rich rectangles sharing an edge and using distinct other coordinate directions have an outer C6 in a binary three-dimensional box. Every outer edge is rich, so has a same-color third vertex on its line. Such a vertex has exactly one coordinate outside the prescribed binary pairs. The coordinate and the other coordinates uniquely identify its line, and the six edge lines are distinct. Hence the witnesses are mutually distinct and outside the cycle. This constructs D. In a D-free coloring each rich edge therefore belongs to rich rectangles in at most one coordinate plane, and to at most four rectangles there. Counting incidences yields S <= E_total <= 10 n 5^(n-1), for S rich rectangles.

A plane is a binary 5-by-5 matrix. Form a bipartite graph B of double-majority cells, with an edge between its row and column when its color is majority on both. B is a disjoint union of a red-majority block of size r by c and a blue-majority block of size (5-r) by (5-c). Rich rectangles are exactly its C4s. In a square-free plane, each pair of vertices in either part of B has at most one common neighbor. A C4-free p-by-q graph thus has at most q+binom(p,2) edges, and a 4-by-4 graph at most 9 (10 edges force pair count at least 8 > 6). By color reversal/transposition assume r <= c, r+c <= 5. The blue block has at least 15-3r-2c edges by counting blue-majority row cells and subtracting at most 2 blue cells per red-majority column. For r=0, c=0, every line has at least 3 blue cells, giving pair count >=15 >10; c=1,2,3,4,5 are impossible by the blue-block bound 13,11,9,7,5 versus C4-free maxima at most 11,8,6,5,0. For (r,c)=(1,1),(1,2), lower bounds 10,8 exceed 9,7. For (1,3),(1,4),(2,3), the combined block bound is 8. For (2,2) it is 9; equality requires red block 3 edges and blue 3-by-3 block 6 edges. The latter is a C6: no degree 3, since then each of the other two vertices on that side has degree at most 1; therefore all degrees 2. Reading its edges as six cells yields alternating row/column C6 in the Hamming plane. The third same-color vertex for each of its three rows lies in the red-majority columns, and for each of its three columns lies in the red-majority rows. The two sets of witnesses are in disjoint off-diagonal blocks and are distinct within each set. This is D. Thus in a D-free coloring square-free planes have at most 8 double-majority cells.

There are P=binom(n,2)5^(n-2) planes. At most S planes contain squares, each has at most 25 double-majority cells, so total T satisfies T/P <= 8+17 S/P <= 8+1700/(n-1). If b_x counts the majority lines through x, then T=sum_x binom(b_x,2), and mean b_x >= 3n/5. Jensen gives T/P >= 9-6/(n-1). Combining yields n-1 <=1706. This is exactly the claimed theorem. The proof uses no hidden Ramsey extraction or algorithm. This ACCEPT is for the upper theorem, not an independent review of the author's separate n=3 lower witness.

## New theorem: every two-coloring of K5^11 contains D

It suffices to prove n=11, since larger powers contain that subcube. All variables below are integers. In a single plane, let:

- m be its number of double-majority cells.
- M be a line's majority count (3,4,5). L=sum_lines (M-3) over the ten lines, and z be the number of M=5 lines. The number of rich Hamming edges is E=sum_lines binom(M,2)=30+3L+z, with z <= floor(L/2).
- e count DISTINCT rich Hamming edges belonging to at least one rich rectangle in the plane.

The key local inequality, proved analytically below, for any D-free plane is

    1100 m - 660 L - 9300 - 610 e + 61 E <= -10.        (1)

At n=11 put P=binom(11,2)5^9. Every coordinate line is in 10 planes. The first reconstruction observation shows that a rich Hamming edge contributes to e in at most one plane. Consequently

    10 sum_plane e <= sum_plane E.                     (2)

With b_x as above, binom(b_x,2) >= 6 b_x - 21 for all integer b_x, since the difference is (b_x-6)(b_x-7)/2. Also sum_plane L = 10 sum_lines (M-3). Hence

    sum_plane m >= 6 sum_x b_x - 21*5^11
                = 93*5^10 + (3/5) sum_plane L,

and P=11*5^10, so

    110 sum_plane m - 66 sum_plane L - 930 P >= 0.      (3)

Summing (1), the left side is 10 times the nonnegative expression in (3) plus 61 times the nonnegative expression sum E - 10 sum e in (2). The right side is -10P < 0: contradiction.

### Square-transversal lemma

In a bipartite graph B call a wedge (two incident edges) supported when it lies in a C4. Write e for its number of supported wedges. One can delete at most floor(e/4) edges to destroy all C4s.

Proof: for an edge f in a C4, let a,b be the numbers of supported wedges containing f at its two endpoints. If a+b >=4, deleting f destroys at least four supported wedges, never creates any, and induction applies. Otherwise every edge of a square has a+b <=3, so at most ab <=2 squares contain f. If two squares contain f, they share another edge (one of a,b is 1), and their union is a K2,3 or K3,2. Every edge in that block belongs to exactly two of its three squares; none can be in an additional square. Thus the components of the family of squares under sharing a graph edge are isolated C4s or K2,3 blocks. Their supported wedges are disjoint, even if they share graph vertices. These contribute 4 and 9 supported wedges respectively, and deleting 1 or 2 edges respectively destroys the squares (for K2,3 delete two edges incident to the same size-2-part vertex). The claimed bound follows. QED.

In the plane's double-majority graph B, supported wedges correspond bijectively to the distinct rich Hamming edges counted by e. Hence m is bounded by the sum of C4-free edge maxima of the two blocks plus floor(e/4). Also e=0, e=4, or e>=8: two distinct squares either share a wedge (giving all 9 wedges of a K2,3 block), or their four-wedge sets are disjoint.

### Ten majority-pattern cases proving (1)

Let r,c be the numbers of red-majority rows and columns. Reverse colors and transpose to assume 0 <= r <= c, r+c <= 5. If r=0 there are at most 10 red cells, so c<=3. There are exactly ten remaining pairs (r,c).

Put x = number of red cells in the r-by-c red-majority block, w = number of red cells in the (5-r)-by-(5-c) blue-majority block. Counting majority incidences on the ten lines gives

    0 <= L = 20 - 5(r+c) + 2(x-w) <= 20 - 5(r+c) + 2rc.
    p=(2r-5)(2c-5),   m=(35+2L+p)/4.

For the second identity, there are (25+p)/2 same-majority-color intersections. There m cells have two majority incidences and the rest have zero; the opposite-majority-color intersections have one. Thus 30+L=2m+(25-p)/2. With E=30+3L+z, substituting in (1) shows its equivalence to

    610 e >= 2165 + 275 p + 73 L + 61 z.               (4)

Use the elementary C4-free p-by-q bound q+binom(p,2), and for 4-by-4 the sharper 9 as above. For repeated neighbor-pair estimates: if the pair count sum_v binom(deg(v),2) exceeds the number of possible pairs by delta, the sum over repeated types of (multiplicity-1) is at least delta. If multiplicity <=h, there are at least ceil(delta/(h-1)) repeated types, giving at least delta+ceil(delta/(h-1)) supported wedges on that side. The two sides' wedge counts add. All convex integer degree-sum minima used below follow by balancing the degrees (transfer one unit from a degree at least two larger).

1. (r,c)=(1,4): p=-9, L<=3,z<=1. RHS of (4) <= -30, so automatic.

2. (0,3): p=-5,L<=5,z<=2, RHS<=1277. The blue 5-by-2 block has at least 15-6=9 edges, exceeding the square-free bound 6; e>=4 suffices.

3. (1,3): p=-3,L<=6,z<=3,RHS<=1961. If e=0, block maxima 3+5=8 and m=8+L/2 force m=8,L=0. Thus the single red-majority row has 3 red cells in the red-majority columns, leaving its other 2 cells blue. The two blue-majority columns each have exactly 3 blue cells (L=0), so only 4 blue-block edges remain, contradicting 5. Thus e>=4.

4. (2,3): p=-1,L<=7,z<=3,m=8.5+L/2>=9. Square-free maxima 4+4=8 exclude e=0. If e=4 the transversal bound gives m<=9,L<=1,z=0; RHS<=1963 <2440. If e>=8 the RHS<=2584 <4880.

5. (2,2): p=1,L<=8,z<=4,m=9+L/2. If e=0 then only m=9 possible, giving D by the original square-free argument above. If e=4 and L>=2, m>=10. A red square requires the blue block to be square-free, so m>=10 implies red4+blue6, whose blue C6 again gives D. A blue square leaves red<=3 and blue>=7; a 3-by-3 graph with >=7 edges has at least two squares because its row pair count is at least 5 >3, and each excess unit entails a repeated-pair collision. Thus e=4 forces L=0,z=0 and RHS=2440, equality in (4). For e>=8, RHS<=3268<4880.

6. (1,2): p=3,L<=9,z<=4,m=9.5+L/2>=10. Square-free maxima 2+7=9 exclude e=0. If e=4, exactly one square occurs, in the blue 4-by-3 block, which has at least 8 edges. Row pair count is at most 4 (3 possible pairs, exactly one duplicated; no pair of multiplicity 3). At 8 edges the minimum is 4, and at 9 it is 6. Thus all four rows have degree 2, all three pair types occur and one is duplicated. Choose three rows with distinct pair types, giving an alternating six-cell blue C6. Every row witness lies outside the blue-majority columns, because those rows have only their two cycle cells blue in that block. Every column witness lies outside the three selected rows, since the missing diagonal cell of each selected row is red. Distinctness within each set is clear; row and column witnesses cannot coincide because the row witnesses are outside the three blue-majority columns. This is D. Hence e>=8; RHS<=3891<4880.

7. (1,1): p=9,L<=12,z<=6,m=11+L/2. Blue 4-by-4 block >=10 edges, pair count >=8>6, giving at least two squares, e>=8. For L=0 or 2 (L is even), RHS<=4847<4880. For L>=4 the square-free sum is 1+9=10, so transversal gives e>=4(m-10)>=12, and RHS<=5882<7320.

8. (0,2): p=5,L<=10,z<=5, blue block >=15-4=11. Square-free 5-by-3 maximum <=8, so transversal gives e>=12; RHS<=4575<7320.

9. (0,1): p=15,L<=15,z<=7, blue 5-by-4 block >=13. On its 5 rows, degree sum >=13 implies pair count >=11 vs 6 possible column pairs. On its 4 columns the count is >=15 vs 10 possible row pairs. Excess >=5 on each side and multiplicities <=5 give at least 7 supported wedges per side, e>=14. RHS<=7812<8540.

10. (0,0): p=25,L<=20,z<=10,m=15+L/2, L even. If L=0, all ten degrees are 3, pair count 15 vs10 on each side; multiplicity <=3 gives >=8 supported wedges each, e>=16. RHS=9040<9760. If L>=2 then m>=16, each side has pair count >=18 vs10, multiplicity <=5 gives >=10 supported wedges each, e>=20. RHS<=11110<12200.

This exhausts (r,c) and establishes (4), hence (1). The global proof then forces D at dimension 11. No finite computation is necessary.

## Reproducible corroboration

[sims/plane_bound_agent27.cpp](../sims/plane_bound_agent27.cpp) is an independent finite check of (1). Build with `g++ -std=c++17 -O3 plane_bound_agent27.cpp -o plane_bound` (do not define NDEBUG). It enumerates all binom(36,5)=376992 nondecreasing sequences of five binary row masks, sufficient by row permutations. It builds the double-majority graph, counts m,L,E and rich rectangles plus their distinct supported wedges. It discards planes with an alternating rich six-cell cycle admitting distinct witnesses. Such a cycle uses three rows and three columns, with the six off-diagonal entries under a matching. All its edges are rich. Each row or column has a nonempty same-color third-cell witness set; intersections between a row and column's witness sets are possible only at their matching missing-diagonal position, so the sole obstruction is both sets being the singleton consisting of that cell. The checker uses this exact criterion. Other types of D may remain among survivors, which only strengthens the local inequality being tested. The actual run checked 376992, retained 129610, found 75 distinct (m,L,s,e,E) profiles, and all assertions passed. The analytic proof above is independent of this diagnostic.

The author's explicit dimension-3 avoider still places the least forcing dimension in [4,11], conditional on that separate lower witness; the original existence theorem has independent A, but B and current priority remain open. The stronger numerical theorem is a companion, not another original problem.
