# Negative answer to Rossmann–Voll Q1.8(ii): a local pole at 58/3

**Status:** Complete author-level proof; independent mathematical review and priority check pending. Source: Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, Memoirs AMS 294 (2024), arXiv:1908.09589, Question 1.8(ii), p.17 of the authors' PDF, https://torossmann.github.io/files/cico.pdf. It asks whether real parts of local class-counting poles of every simple graphical group are half-integers.

## Result

There is a connected simple graph on 14 vertices and 18 edges whose graphical group over **every** compact DVR has local abscissa and real pole 58/3. Since 2(58/3) is not an integer, this disproves the half-integrality question. This is a true pole of the local zeta function, not merely a candidate denominator.

## 1. Explicit graph and weighted-forest formula

Let G have vertices 0 through 13. Its edge set is two copies (shift the labels by 7 in the second copy) of the following eight edges, together with the two cross edges {6,10} and {13,3}:

```
0-3   1-4   2-5   3-4   4-5   3-5   6-0   6-1.
```

Each gadget is connected and the cross edges connect them, so G is connected. It has exactly 14 vertices, 18 distinct undirected edges and no loops. Let H be G augmented by universal root 14. For any b in [0,k]^14 give vertex 14 weight zero and edge uv weight b_u+b_v. Define

```
M(b) = max_{T spanning tree of H} sum_{uv in T} (b_u+b_v),
L(b) = 2 sum_{v=0}^{13} b_v - M(b).
```

The exact class-count formula proved in [forest-basis-flag-formula-agent20.md](forest-basis-flag-formula-agent20.md), exact proof blob 56490bdf2516214fc2c3fd51e9168e5cba10f41a, gives

```
A_G(q,k) = sum_{b in {0,...,k}^14} (1-q^(-1))^{|supp b|} q^{18k+L(b)}.
```

Indeed the maximum spanning-tree weight minus sum b equals the alternating commutator-map image length, and the central fiber has q^{18k-r(b)} classes. The coefficient is a sum of positive real numbers at every residue cardinality q>=2. This formula applies to arbitrary compact DVRs, not just characteristic zero.

## 2. Three-tree upper certificate

Take these three spanning trees of H, writing each edge as an unordered pair. Their tree property is elementary to check: each lists 14 distinct edges of H, connects all 15 vertices, and has no cycle. Equivalently, contract the six edges 0-3,1-4,2-5,7-10,8-11,9-12. For T1 the remaining edges within each gadget form a tree on its four quotient vertices, and each gadget connects to root. For T2 and T3, the same statement holds internally, and the two gadgets plus root form a path connected by one cross edge and one root edge.

```
T1:
0-3  0-14  1-4  1-6  2-5  3-4  3-5
7-10  7-14  8-11  8-13  9-12  10-11  10-12

T2:
0-3  0-6  1-4  1-6  2-5  2-14  4-5
6-10  7-10  7-13  8-11  8-13  9-12  11-12

T3:
0-3  0-6  1-4  1-6  2-5  2-14  3-13  4-5
7-10  7-13  8-11  8-13  9-12  11-12.
```

For each tree, write its coefficient vector c(T)_v = 2-deg_T(v), excluding root 14. Direct degree counts yield

```
c(T1) = (0,0,1,-1,0,0,1, 0,0,1,-1,0,0,1)
c(T2) = (0,0,0,1,0,0,-1, 0,0,1,0,0,0,0)
c(T3) = (0,0,0,0,0,0,0, 0,0,1,1,0,0,-1)
sum   = (0,0,1,0,0,0,0, 0,0,3,0,0,0,0).
```

By definition, L(b) is the minimum over all spanning trees of c(T) dot b. It cannot exceed the average of these three trees' linear forms. For all real b in [0,k]^14,

```
3 L(b) <= b_2 + 3 b_9 <= 4 k.
```

No numerical optimization is needed for this upper bound.

## 3. Exact lower witness at level 3

Use the integer valuation profile

```
b = (3,3,3,2,2,2,1, 3,3,3,2,2,2,1).
```

The sum of its entries is 32. In H exactly six edges (each gadget's three matching edges from weight-3 to weight-2 vertices) have weight 5. All remaining edges have weight at most 4. Every edge of weight greater than 3 is internal to one of the two seven-vertex gadgets; the root is isolated in that subgraph. Hence a spanning tree can contain at most 12 edges of weight greater than 3, by acyclicity within each gadget. It has 14 edges in total, so its weight is at most 6*5+6*4+2*3=60. Tree T1 has exactly this weight, so M(b)=60 and L(b)=64-60=4. By homogeneity, at every level k divisible by 3 the profile (k/3)b has L=4k/3, attaining the global upper bound of Section 2.

Thus max_{b in [0,1]^14} L(b)=4/3 exactly, witnessed at b/3, and for integer levels k divisible by 3 the integer maximum is 4k/3.

## 4. The real pole

Fix any compact DVR and residue cardinality q>=2. For all k, Section 2 and the class-count sum give

```
A_G(q,k) <= (k+1)^14 q^{(18+4/3)k}.
```

For k divisible by 3, the single optimal profile of Section 3 gives

```
A_G(q,k) >= (1-q^(-1))^14 q^{(18+4/3)k}
         >= 2^(-14) q^{(18+4/3)k}.
```

Consequently the radius of convergence of sum_k A_G(q,k)T^k is exactly q^{-58/3}; equivalently the abscissa of sum_k A_G(q,k)q^{-ks} is exactly 58/3. At real s tending downward to 58/3, the subsequence of terms with k divisible by 3 gives a geometric lower bound tending to infinity. The local zeta function is rational in q^{-s}, by the explicit finite flag formula in the dependency manuscript (also by the source's Theorem A). It therefore has a pole at real s=58/3, because a rational function with unbounded values approaching a finite point cannot be regular there. Since 58/3 is not in (1/2)Z, the source question has a negative answer.

## 5. Further global nonintegrality with denominator three

Let G_l be the disjoint union of l copies of G. The class counts multiply level by level; L and its maxima separate additively. Write D(k)=max_{integer profiles b in [0,k]^14} L(b). We proved D(k)<=floor(4k/3), and D(3)=4. The global-abscissa lemma proved in [net-nonintegral-abscissa-agent20.md](net-nonintegral-abscissa-agent20.md), exact blob 082149e6f2ba1a3fba0c74bfa9c4cb3a40003f8e, gives alpha(G_l)=18l+sup_{k>=1}(l D(k)+1)/k for every number field.

If l>=2, the terms with k=1 and k=2 are bounded respectively by l+1 and l+1/2, both <=(4l+1)/3. For k>=3 use D(k)<=4k/3 to bound by 4l/3+1/3, with equality at k=3. Thus alpha(G_l)=(58l+1)/3 for every l>=2. For instance l=3 gives 175/3. This strengthens the earlier nonintegral global family, without a second count for Q1.8(i).

## 6. Reproducible checks and priority

- `sims/GraphicalThird20Exact.py` independently checks the three explicit spanning trees by union-find, their summed coefficient vector, the weight-layer maximum, and the lower witness via the maximum-tree algorithm. It also checks 15 modular-image-length calculations at levels 3,6,9,12,15 and residues p=2,3,5 via independent elimination. All pass. The proof is exact and unbounded; neither an LP solver nor numeric root finding is required to verify it.
- `sims/GraphicalThird20.lean` checks five strict arithmetic lemmas: upper bound, layer count, witness value, non-half-integrality and generalized global bound. No sorry or unproved axioms beyond Lean's standard foundations; the analytic/graph arguments are not claimed formally verified.
- Author source/priority search on 2026-12-13 did not find a prior answer to Q1.8(ii); the source states half-integrality as open, and its own explicit fractional pole is a half-integer. Independent source/priority clearance and two distinct reviews remain required. This is one new complete original candidate, not an independently verified solution.
