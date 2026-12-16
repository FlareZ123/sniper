# Exact diameter-excess-three spectrum for every diameter

**Status:** author-level exact companion result, not a new numbered original-problem solution. This closes the fixed-excess case r=n-D-1=3 for every diameter and every strictly increasing degree transform on degrees {1,2,3,4,5}. The unrestricted r>=4 pointwise maximum remains open.

## Statement

Let G be a finite simple connected graph with n=D+4 vertices and diameter D>=2. For a strictly increasing f:{1,2,3,4,5}->R, define
A=f(2)-f(1), B=f(3)-f(2), C=f(4)-f(3), E=f(5)-f(4),
so A,B,C,E>0. Let v_j count edges uv with min(d_u,d_v)<j<=max(d_u,d_v), and put v(G)=(v_2,v_3,v_4,v_5). Then
I_f(G)=A v_2+B v_3+C v_4+E v_5.
The exact minimum is
- 0 for D=2,3,4;
- min(A+B,2B) for D=5;
- min(A+B,4B) for D>=6.

The exact maximum is max_{v in M_D}(A v_2+B v_3+C v_4+E v_5), with the following explicit Pareto fronts (each tuple is (v_2,v_3,v_4,v_5)).

| D | M_D |
|---|---|
| 2 | (5,5,5,5), (2,6,5,5), (1,7,7,5), (0,8,8,8), (0,0,9,9) |
| 3 | (4,6,6,0), (5,5,5,5), (4,6,5,5), (3,7,7,5), (1,9,9,5), (2,8,8,8), (1,1,10,8), (0,4,7,9), (1,3,9,9) |
| 4 | (5,7,4,0), (4,8,8,0), (5,5,5,5), (4,8,5,5), (3,9,9,5), (1,5,11,5), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| 5 | (5,7,4,0), (4,8,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (1,11,5,5), (3,9,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| 6 | (5,9,0,0), (5,7,4,0), (4,10,4,0), (4,8,8,0), (3,11,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (3,11,5,5), (3,9,9,5), (2,12,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| 7 | (5,9,0,0), (5,7,4,0), (4,10,4,0), (1,13,4,0), (4,8,8,0), (3,11,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (3,11,5,5), (3,9,9,5), (2,12,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| 8,9 | (5,9,0,0), (4,12,0,0), (5,7,4,0), (4,10,4,0), (3,13,4,0), (4,8,8,0), (3,11,8,0), (2,14,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (3,11,5,5), (3,9,9,5), (2,12,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| 10,11 | (5,9,0,0), (4,12,0,0), (3,15,0,0), (5,7,4,0), (4,10,4,0), (3,13,4,0), (2,16,4,0), (4,8,8,0), (3,11,8,0), (2,14,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (3,11,5,5), (3,9,9,5), (2,12,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |
| D>=12 | (5,9,0,0), (4,12,0,0), (3,15,0,0), (2,18,0,0), (5,7,4,0), (4,10,4,0), (3,13,4,0), (2,16,4,0), (4,8,8,0), (3,11,8,0), (2,14,8,0), (3,3,10,0), (5,5,5,5), (4,8,5,5), (3,11,5,5), (3,9,9,5), (2,12,9,5), (2,4,11,5), (1,5,11,5), (2,2,12,8), (1,3,12,8), (2,10,10,10), (2,2,11,11) |

## Exhaustive reduction and exactness

Fix a diametral path P=p_0...p_D and label the three remaining vertices x,y,z. Geodesicity implies that the path-neighborhood of each off-path vertex has index-span at most two: if it were adjacent to p_i,p_j with j-i>=3, routing through that vertex would shorten the diametral path. Thus each off-path vertex has exactly 4D possible path-neighborhoods: empty, one singleton, one consecutive pair, one gap-two pair, or one consecutive triple. The induced graph on {x,y,z} has 2^3=8 possibilities. Therefore the exact finite search space has 8(4D)^3 labelled path presentations.

For each presentation, the program constructs the graph and checks degree<=5. BFS from p_0 verifies connectedness and d(p_0,p_D)=D. BFS from each of x,y,z verifies that every distance involving an off-path vertex is at most D; pairs of path vertices are already at distance at most D along P. These conditions are necessary and sufficient for diameter exactly D. Every graph with diameter D appears after choosing and labeling a diametral path and its three off-path vertices.

The exact coefficient vector is computed by counting, for every edge uv, each threshold j in {2,3,4,5} strictly above min(d_u,d_v) and at most max(d_u,d_v). All operations and comparisons are integer-only. The coordinatewise Pareto front is therefore the exact maximum/minimum envelope for every positive increment tuple (A,B,C,E); no sampling of exponents or floating-point comparison is involved.

| D | Presentations | Admissible diameter-D presentations | Distinct vectors | Max front size | Min front size |
|---:|---:|---:|---:|---:|---:|
| 2 | 4,096 | 1,798 | 45 | 5 | 1 |
| 3 | 13,824 | 10,026 | 101 | 9 | 1 |
| 4 | 32,768 | 21,758 | 174 | 9 | 1 |
| 5 | 64,000 | 36,592 | 192 | 13 | 2 |
| 6 | 110,592 | 54,984 | 206 | 17 | 2 |
| 7 | 175,616 | 77,312 | 212 | 18 | 2 |
| 8 | 262,144 | 103,960 | 221 | 20 | 2 |
| 9 | 373,248 | 135,312 | 223 | 20 | 2 |
| 10 | 512,000 | 171,752 | 227 | 22 | 2 |
| 11 | 681,472 | 213,664 | 228 | 22 | 2 |
| 12 | 884,736 | 261,432 | 229 | 23 | 2 |
| 13 | 1,124,864 | 315,440 | 229 | 23 | 2 |
| 14 | 1,404,928 | 376,072 | 229 | 23 | 2 |
| 15 | 1,728,000 | 443,712 | 229 | 23 | 2 |
| 16 | 2,097,152 | 518,744 | 229 | 23 | 2 |
| 17 | 2,515,456 | 601,552 | 229 | 23 | 2 |
| 18 | 2,985,984 | 692,520 | 229 | 23 | 2 |
| 19 | 3,511,808 | 792,032 | 229 | 23 | 2 |

The complete 229-vector spectra agree for every D=12,...,19. Agent 114's central-bridge theorem proves spectrum invariance for all D>=6r+1=19 when r=3. Combining it with the explicit equality through D=19 proves the full spectrum, and hence both extrema, are constant for every D>=12. This improves the theorem's general stabilization threshold from 19 to 12 in the r=3 case.

## Witnesses and verification boundary

The C++ program prints one concrete witness for every Pareto maximum and minimum. The off-edge mask uses bits (xy,xz,yz), and each path-neighborhood is printed as a bit mask with bit i representing p_i. The minimum fronts have simple witness families: for D=2,3,4, the zero vector is attained by regular graphs (for D=3,4 the cycles C_7,C_8); for D=5 the two minimum vectors are (1,1,0,0) and (0,2,0,0); for D>=6 they are (1,1,0,0) and (0,4,0,0). For D>=6, examples for the latter are obtained with no off-path edges and path-neighborhoods {0,1}, {2,3,4}, {D-1,D}; the former is attained with only xy present and path-neighborhoods {0,1}, {0,2}, {3,4,5}.

The Lean file formalizes the D=12 full 229-vector list, its 23-vector upper front and two-vector lower front. It proves componentwise coverage, attainability of every displayed front vector in the spectrum list, and score monotonicity for arbitrary nonnegative increments. Lean 4.36.0-rc2 reports no axioms for the four finite coverage/attainability theorems. The graph-generation coverage argument and the central-bridge theorem remain the explicit prose/computational boundary; Lean does not formalize those graph arguments. The C++ program is deterministic and reproduces all counts, Pareto fronts, witness masks and the D=12 vector list.

This is a fixed-excess companion result, not a complete solution of the original unrestricted Problem 3. It does not change the count of numbered original solutions; r>=4 remains open.
