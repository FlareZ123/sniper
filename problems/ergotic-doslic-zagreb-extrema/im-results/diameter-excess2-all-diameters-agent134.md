# Exact diameter-excess-two spectrum for every diameter

**Status:** author-level exact companion result; not a new original-problem solution. This closes the entire fixed-excess case r=n-D-1=2 for every diameter and every strictly increasing degree transform. The unrestricted r>=3 pointwise maximum remains open.

## Statement

Let G be a finite simple connected graph with n=D+3 vertices and diameter D>=2. For any strictly increasing f:{1,2,3,4}->R, put
A=f(2)-f(1), B=f(3)-f(2), C=f(4)-f(3), so A,B,C>0. Then I_f(G)=sum over edges uv of |f(d_u)-f(d_v)| has the following exact extrema.

| Diameter | Exact minimum | Exact maximum |
|---|---:|---:|
| D=2 | 0 | max{6B+6C, A+5B+4C, 4A+4B+4C} |
| D=3 | 0 | max{A+7B+4C, 2A+6B+6C, 3A+5B+4C, 4A+4B+4C} |
| D=4,5 | min{4B,A+B} | max{2A+8B+8C, 3A+7B+4C, 4A+4B+4C, 4A+6B} |
| D=6,7 | min{6B,A+B} | max{2A+8B+8C, 2A+10B+4C, 3A+7B+4C, 3A+9B, 4A+4B+4C, 4A+6B} |
| D>=8 | min{6B,A+B} | max{2A+8B+8C, 2A+10B+4C, 2A+12B, 3A+7B+4C, 3A+9B, 4A+4B+4C, 4A+6B} |

This applies simultaneously to every increasing transform on the full possible degree set {1,2,3,4}, not just powers. For f(j)=j^a with a>0, substitute A=2^a-1, B=3^a-2^a, C=4^a-3^a.

## Proof architecture and exactness boundary

Fix a diametral path p0 p1 ... pD, and call the other vertices x,y. Geodesicity forces each off-path vertex's path-neighborhood to have index span at most two: if it had neighbors p_i,p_j with j-i>=3, the route through that vertex would shorten the path. Thus each of N(x) intersect P and N(y) intersect P is one of exactly 4D possibilities: empty; a singleton; a two-set at gap one or two; or a three-consecutive set. The edge xy is the only remaining binary choice. Hence there are exactly 2(4D)^2 labelled path presentations to test.

For each presentation, the independent checker builds the simple graph, uses BFS from every vertex, and retains it exactly when it is connected, d(p0,pD)=D, and every eccentricity is at most D. It then computes the degree-cut vector
v(G)=(v2,v3,v4),
v_j = number of edges uv with min(d_u,d_v)<j<=max(d_u,d_v).
For every increasing f,
I_f(G)=A v2+B v3+C v4.
Thus componentwise Pareto maxima/minima of the finite vector spectrum give the exact extrema for all positive increments A,B,C, without sampling exponents or floating-point comparisons.

The independently implemented enumeration gives these exact spectrum sizes and admissible presentations:

| D | All presentations | Diameter-D graphs | Distinct vectors |
|---:|---:|---:|---:|
| 2 | 128 | 64 | 13 |
| 3 | 288 | 202 | 22 |
| 4 | 512 | 370 | 34 |
| 5 | 800 | 570 | 36 |
| 6 | 1152 | 802 | 39 |
| 7 | 1568 | 1066 | 40 |
| 8 | 2048 | 1362 | 41 |
| 9 | 2592 | 1690 | 41 |
| 10 | 3200 | 2050 | 41 |
| 11 | 3872 | 2442 | 41 |
| 12 | 4608 | 2866 | 41 |
| 13 | 5408 | 3322 | 41 |

The full vector spectra are identical for D=8,...,13. The existing central-bridge suppression/subdivision theorem in im-results/diameter-kernel-agent114.md proves spectrum invariance for all D>=6r+1=13 when r=2. Combining that theorem with explicit equality for D=8,...,13 proves the D>=8 line for every diameter, not just a finite range.

The Lean file formal/DiameterExcess2.lean kernel-checks, for each D=2,...,8, that every enumerated vector is componentwise dominated by one of the displayed Pareto vectors, and that every displayed vector itself occurs in the enumerated spectrum. Its generic score_mono lemma transfers these comparisons to every A,B,C>=0. The graph enumeration and its coverage reduction remain the stated Python/prose argument; Lean does not formalize graph generation or the central-bridge theorem.

## Attaining configurations

The path vertices are 0,...,D and the off-path vertices are x,y. The table gives N(x) intersect P and N(y) intersect P; a yes in the edge column means xy is an edge.

| Regime | Vector | xy? | N(x) intersect P | N(y) intersect P |
|---|---:|---:|---|---|
| D=2 | (0,6,6) | yes | {0,1,2} | {1} |
| D=2 | (1,5,4) | no | {0,1} | {0,1} |
| D=2 | (4,4,4) | no | {1} | {1} |
| D=3 | (1,7,4) | no | {0,2} | {0,2} |
| D=3 | (2,6,6) | no | {1,2} | {1,2} |
| D=3 | (3,5,4) | no | {1} | {1,2} |
| D=3 | (4,4,4) | no | {1} | {1} |
| D=4,5 | (2,8,8) | no | {1,3} | {1,3} |
| D=4,5 | (3,7,4) | no | {1} | {1,3} |
| D=4,5 | (4,4,4) | no | {1} | {1} |
| D=4,5 | (4,6,0) | no | {1} | {3} |
| D=6,7 | (2,10,4) | no | {1,3} | {3,5} |
| D=6,7 | (3,9,0) | no | {1} | {3,5} |
| D>=8 | (2,12,0) | no | {1,3} | {5,7} |

For the minima, D=2,3 are the regular cycles C5,C6, giving the zero vector. For D=4,5, vector (0,4,0) is attained by xy absent with attachment sets ({0,1},{2,3,4}) at D=4, and ({0,1,2},{3,4,5}) at D=5; vector (1,1,0) is attained by xy present with sets ({0,1},{0,2}). For D>=6, vector (0,6,0) is attained by xy absent with sets ({0,1},{D-2,D-1,D}); vector (1,1,0) uses the same fixed pattern ({0,1},{0,2}) and xy present.

## Reproducibility

- Independent standard-library enumerator: sims/diameter_excess2_all_diameters134.py.
- Lean coefficient-dominance certificate: formal/DiameterExcess2.lean, Lean 4.36.0-rc2, import Std, no sorry and no nonstandard axioms.
- Existing general finite-kernel proof and enumerator: im-results/diameter-kernel-agent114.md and sims/diameter_core114.py.

This is a fixed-excess exact companion result only. It does not settle the pointwise maximum for arbitrary r>=3, and it does not change the count of complete original problems.
