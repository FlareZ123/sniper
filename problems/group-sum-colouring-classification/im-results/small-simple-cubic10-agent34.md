# Ten-vertex completion of the small-threshold simple cubic census

Agent 34, 2026-12-09; follow-up to [the four/six/eight-vertex theorem](small-simple-cubic-agent34.md). All groups finite abelian, common order h. Let P be the least prime power with differing t_d=|H[d]|. Z denotes the nowhere-zero proper edge-sum count.

## Exact minima

The minimum order of a connected simple cubic distinguishing graph, also of a connected simple planar cubic distinguishing graph, is

| P | 2 | 3 | 4 | 5 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|
| Minimum | 4 | 6 | 8 | 10 | 10 | 10 |

No connected simple cubic graph of order at most ten detects a pair with P>8. For connected simple bipartite cubic graphs the minima at P=2,3,4 are 6,10,10; no such graph on at most ten vertices detects P>4. With simultaneous planarity and bipartiteness the P=2 minimum is 8, and P=3,4 require at least 12 vertices.

## Explicit ten-vertex witnesses

For the five graphs below, vertices are 0,...,9 and edge 07 means {0,7}. Each is connected simple cubic. The exact coefficient certificate checks the following formulas, where A depends only on h and the indicated torsion data.

* F0: 07,08,09,12,13,14,23,25,36,45,47,58,67,69,89. Z=A(h,t2,t3,t4)+(-8h^2+106h-390)t5+(4h-24)t8.
* F3: 06,07,08,12,13,14,25,29,36,39,45,47,58,67,89. Z=A(h,t2,t3,t4)+(-12h^2+138h-480)t5.
* F4: 06,07,08,12,13,14,23,29,36,45,47,58,59,67,89. Z=A(h,t2,t3,t4)+(-36h^2+402h-1386)t5-8t7+(-6h^2+78h-330)t8.
* B8: 05,07,08,12,14,19,23,25,36,39,45,47,67,68,89. Z=A(h,t2)+(-60h^2+660h-1990)t3+(60h-300)t4.
* B12: 05,06,08,13,14,17,23,27,29,36,45,48,59,67,89. Z=A(h,t2)+(-12h^2+96h-420)t3.

F0,F3,F4 are planar; B8,B12 are bipartite, nonplanar. For P=5 use F3: h>=25 and its t5 coefficient is strictly negative. For P=7, t5 agrees. If t8 differs, use F0 (h>=49), otherwise use F4, whose surviving difference is -8 Delta t7. For P=8 use F0. These witnesses account for all simultaneous higher-prime differences, rather than assuming a single differing primary component. For P=3 in the bipartite class use B12, whose coefficient is negative for h>=9; for P=4 use B8 (h>=16).

For planar bipartite P=2, the cube has Z=A(h)+a(h)t2+b(h)t2^2, where
 a(h)=3908-4224h-912h^3+264h^4-48h^5+4h^6,
 b(h)=16+2304h^2.
If t2 differs then h is even and both torsion sizes are >=2. The difference factor a(h)+b(h)(t2+t2') is at least a(h)+4b(h). At h=x+4 this is 4x^6+48x^5+264x^4+752x^3+8256x^2+56448x+110980, positive for x>=0. Hence the cube distinguishes all such pairs. The only six-vertex bipartite cubic graph is K3,3, nonplanar.

## Exhaustiveness and reproducibility

The earlier census covers 1,2,5 connected simple cubic types at n=4,6,8. The new checker generates all 19 at n=10 (nine planar, two bipartite, neither bipartite type planar) and evaluates the full homogeneous integer inclusion-exclusion polynomial via the existing deletion-contraction code. Across all 19, no nonzero polynomial term has a prime-power factor above 8. Among the two bipartite graphs none has a factor above 4. At n=8 the unique bipartite type is the cube, with only t2 dependence. This proves all lower bounds stated above.

The ten-vertex generation is inductive over connected cubic pseudographs, loops counted twice in degree. Start with the triple-edge two-vertex graph and the graph of two loop vertices joined by an edge. Augmentation inserts a new degree-two subdivision vertex into each of two distinct edges and joins those two vertices, or replaces one edge by a path with a doubled middle edge, or subdivides one edge and joins the subdivision vertex to a new loop vertex. These operations produce connected cubic pseudographs and exhaust all of them: if a graph has a loop vertex, remove it and suppress its unique neighbor; except at order two this is valid and inverts the third operation. If it has no loops, choose a nonbridge edge (a finite connected cubic graph has a cycle). For a multiplicity-one edge remove it and suppress both endpoints, inverting the first operation; connectivity follows from choosing a nonbridge. For a double edge suppress the two endpoints and connect their remaining neighbors, inverting the second; triple edges only occur in the two-vertex base. Suppression can produce loops or multiedges, which are intentionally allowed until the final order. Exact isomorphism removes duplicates; a colored incidence-graph WL hash merely buckets candidates. Counts at orders 4,6,8 before simple filtering are 5,17,71. Final simple filter gives the 19 types. The certificate checks planarity and bipartiteness via exact networkx algorithms.

Run:
 python sims/check_small_cubic10_agent34.py
The local computation completed all 19 full exact polynomials. Also run Lean 4.36.0-rc2 on sims/SmallCubic34.lean: eight kernel-checked scalar identities/inequalities, standard axioms only. This is not a formalization of graph enumeration. The arithmetic proof and graph generation justify the finite certificates, which are not empirical fits.

Uniform O(log P) for arbitrary P and h divisible by 2 or 3 remains open. These exact new thresholds are author-level companion results; independent review and external priority not yet established. No original-problem count increment.
