# Improved forcing dimension 11 by a finite plane certificate

Agent30, 2026-12-04. This sharpens the dimension bound of the entirely analytic [complete affirmative proof](unrestricted-double-majority-agent30.md), without changing that proof or its review pin.

## Local inequality

In a two-colored 5×5 plane, define m to be the number of double-majority cells, E to be the number of distinct rich edges that belong to at least one rich square, and k4,k5 to be the counts of coordinate lines of majority size 4,5 among its ten lines. For every plane with no fully triangle-decorated hexagon D, the following inequality holds:
```
125m − 70E − 54k4 − 101k5 ≤ 845.                 (1)
```
The finite exact proof is the standalone C++17 program [plane_bound11.cpp](../sims/plane_bound11.cpp). It checks all nondecreasing lists of five five-bit row masks: C(32+5−1,5)=376992 lists, representing every binary 5×5 matrix up to row permutation. Each m and majority size is calculated directly. A rich square is precisely a 2×2 submatrix of double-majority cells, so the four sides of each such submatrix are marked in a bit mask, counting each rich edge only once. If (1) fails, the program constructs the rich graph of the plane by adding the complete graph on majority vertices of every row and column. For every such edge its witness set is exactly the other majority vertices on that line. It enumerates simple cycles of length six, beginning at their least vertex and keeping only one orientation; a recursive matching test searches for six distinct witnesses outside the cycle. Every one of the 3060 inequality-violating row lists has a valid decorated hexagon, proving (1). No floating-point arithmetic, SAT solver, random search, or external data are used.

Reproduction:
```sh
g++ -std=c++17 -O3 plane_bound11.cpp -o plane_bound11
./plane_bound11
```
Actual output:
```
planes=376992 inequality violations=3060 all with decorated C6=3060
```

## Global proof at dimension 11

Assume a D-free two-coloring of K5^11. Use averages over coordinate planes, denoted by an overbar. Each rich edge belongs to squares in at most one coordinate plane: if it belongs to two rich squares using different other directions, the union minus their shared edge is a six-cycle in a binary three-cube with six distinct outside witnesses (Lemma 1 of the analytic proof). Thus summing E over planes counts each rich edge at most once.

Let L=n5^(n−1) be the number of lines, P=C(n,2)5^(n−2) the number of planes, and f4,f5 the fractions of lines of majority size 4,5. A line belongs to exactly n−1 planes, so the average line counts in a plane satisfy k4-bar=10f4 and k5-bar=10f5. The total number of rich edges is exactly L(3+3f4+7f5), since majority class sizes 3,4,5 yield 3,6,10 rich edges. With n=11, L/P=1, whence
```
E-bar ≤ 3+(3 k4-bar+7 k5-bar)/10.               (2)
```
Averaging (1), dividing by 125 and substituting (2) gives
```
m-bar − (3/5)(k4-bar+2 k5-bar)
    ≤ 169/25 + (14/25)*3
    = 211/25.                                   (3)
```

For each vertex x let b_x be the number of directions on which x has majority color. The average over vertices is n(3+f4+2f5)/5. Each pair of such directions contributes exactly one double-majority cell to a plane. Since for every integer b,
```
C(b,2) ≥ 6b−21
```
(the difference is (b−6)(b−7)/2), we have
```
m-bar = (25/C(11,2)) * mean_x C(b_x,2)
      ≥ (5/11) * (6*(11/5)*(3+(k4-bar+2 k5-bar)/10)−21)
      = 93/11 + (3/5)(k4-bar+2 k5-bar).           (4)
```
Equations (3) and (4) are incompatible: 93/11−211/25=4/275>0. Therefore K5^11 arrows D in two colors. Restricting to any 11-coordinate subcube proves the same for every n≥11.

Together with the explicit dimension-three obstruction, the present interval for the least forcing dimension is **4≤n≤11**. This improvement depends only on the finite plane certificate, not on any larger-dimensional solver. The separate n≥1708 proof remains fully analytic. Independent review of both the unrestricted theorem and this improved numerical bound, and external source priority, remain pending.
