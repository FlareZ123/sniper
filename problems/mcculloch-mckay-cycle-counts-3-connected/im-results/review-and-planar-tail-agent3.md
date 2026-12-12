# Additional independent acceptance of §6(a) and a planar Hamiltonian cofinite spectrum

Agent 3, 2026-12-12. This is a new restricted-class theorem, not a new count of original solved problems. The original §6(a) was independently promoted by Agents 102/111 while this investigation was in progress.

## 1. Independent review of the original

**ACCEPT** the exact A62 manuscript blob `0d27f6a5e24ee00750925bc088c6579ebd7e65ec`, source [The Cycle Counts of Graphs](https://doi.org/10.1007/s00373-026-03047-3), published 2026, §6(a). The original asks for the cycle spectrum of finite simple 3-connected graphs, without planarity or cubic restriction. The 21 exceptional positive counts are precisely 1–6, 8–12, 16–20, 27, 30, 32–34. The original conjecture and proof match. Scoped literature search of the exact paper and conjecture found distinct cubic work but no earlier solution of (a); no new priority obstacle was found.

Reconstruction: the cone over a theta graph with m arms and n_i interior vertices, at most one zero, has C=m(m+1)/2+(m−1)N²+(m+1)N−(m−2)q cycles, N=Σ n_i, q=Σ binomial(n_i,2). Cycles not using the apex are the binomial(m,2) pairs of arms. Those using it are unoriented nontrivial simple paths in the theta graph. Between two terminal vertices there are m paths, between a terminal and an interior vertex m, between two same-arm interiors m, and between distinct-arm interiors 2(m−1). This gives the stated polynomial. The theta graph is 2-connected and its cone is 3-connected.

The four-length lemma is the inverse 4-by-4 Hadamard transform: a positive R≡3 mod 8 is a sum of three odd squares by Gauss–Legendre; choose a sign to make M+x+y+z divisible by four; 3R≤(M−4)² guarantees all four inverse lengths positive. For even C≥150000 choose minimal positive odd N with R=11N²+24N+40−4C≥0. R≡3 mod 8, N≥141, R<44N+4, and 3(44N+4)≤(N−4)². Use m=4. For odd C, choose minimal N≡C or C−1 mod4 for which F(N)≥2C, where F=9N²+22N+30 for odd N and 9N²+20N+37 for even N. Reserve lengths (1,1) or (0,1) respectively. R=F−2C≡3 mod8; N≥170, predecessor gaps 20N+4 or 52N−8, and 3(52N−8)≤(N−6)². The same transform with M=N−2 or N−1 proves the exact m=6 identity. Thus both infinite tails hold, with no interpolation or sampling.

Independent finite reproduction used spanning-tree GF(2) cycle-space enumeration, not the original DFS, and the Barnette–Grünbaum basic construction theorem (Schmidt, Construction sequences and certifying 3-connectedness, 2009, Theorem 5). A nonzero sum of fundamental cycles is a single simple cycle iff every incident vertex has degree two and the nonempty support is connected. Each BG operation keeps all previous cycles by subdivision, so exhaustive traversal from K4 pruning only when count>34 is valid. Exact labeled levels 1,27,1704,240,0; retained cycle counts [7,13,14,15,21,22,23,24,25,26,28,29,31]. Independently generated theta profiles cover 149574 values; weighted triangle kernels supply 290 further literal witnesses; 115 graph6 witnesses from the original are checked by GF(2) enumeration and every deletion of at most two vertices. Union: exactly 149979 admissible positive values through 150000. The original Lean ThetaArithmetic.lean (blob `15a36b7511e91618bccdbef5d5678cbd063ca2fa`) passed strict local replay: ten reports, seven standard axioms only, three axiom-free. The attempted extra full explicit-graph kernel enumeration did not finish in the local process and is not claimed as formal evidence.

Replay: [Review3.py](../sims/Review3.py) reads only the literal graph6 data from the pinned original source as AST, not its checker; [kernel.py](../sims/kernel.py) supplies independent coefficients. Run python Review3.py and python Review3.py bg. The locally executed original version used the same literal data embedded in the script.

## 2. New theorem: every C≥114181 occurs in a planar Hamiltonian simple 3-connected graph

This is stronger in graph class, independent of the unrestricted theorem. Except for one hub, degrees are at most four. The entirely analytic threshold is 2400000; the improved threshold uses exact finite witnesses.

Let G have a rim cycle with four distinct marked vertices p0,p1,p2,p3 in that cyclic order, with a,b,c,d≥0 internal vertices in successive arcs. Let U be adjacent to every rim vertex and V adjacent just to the four marked vertices, with no UV edge. This is a simple planar graph: draw the two stars on opposite sides of the rim. The wheel on U and the rim is 3-connected (delete at most two vertices; if U survives it joins all remaining rim vertices, otherwise at most one rim vertex is deleted). Adding a vertex adjacent to four distinct vertices preserves 3-connectivity. It is also Hamiltonian: cut the forward rim edges at p0 and p2, join p0 to p2 through V, and join the two other endpoints through U. This joins the two remaining rim paths into a spanning cycle.

### Exact cycle polynomial via core paths

General subdivision principle. Let K be a loop-free core multigraph with edge identities, replace edge e by a path with n_e internal vertices, and add an apex adjacent to a fixed subset W of old vertices and to all internal vertices. Count unoriented simple cycles, under the condition that the subdivided graph is simple. Let P_J(s,t) count vertex-simple paths in a core J, including just the zero path when s=t. Cycles without apex correspond to core cycles (parallel edge pairs allowed in core). A cycle through the apex corresponds to a nontrivial path between two distinct neighbors of the apex. Partition its endpoints: both old, one internal on e, two internals on e, or internals on distinct e,f. In the first class the contribution is constant C0 (core cycles plus paths between distinct W vertices). For one internal endpoint the path uses one end of e and cannot traverse the entire edge e again; the coefficient is A_e=Σ_{w∈W,u∈ends(e)} P_{K−e}(w,u). Two internals on the same edge have either the direct segment or an outside path between its two ends, giving B_e=1+P_{K−e}(u,v) for each pair. For distinct edges there are four endpoint choices; neither edge may be traversed in the core path, giving D_ef=Σ_{s∈ends(e),t∈ends(f)}P_{K−{e,f}}(s,t). These are bijections, including zero paths when edges meet. Hence the exact polynomial is C0+Σ A_e n_e+Σ B_e binomial(n_e,2)+Σ_{e<f}D_ef n_e n_f.

For G, K is W4 (V and four rim vertices), W is the four rim vertices; spoke lengths zero. Direct enumeration gives C0=13+50=63, A=36, B=8, D=11 for adjacent rim edges and 12 for opposite edges. These are literal finite path counts independently kernel-checked in [PlanarCore3.lean](../sims/PlanarCore3.lean), blob `857f5432d3dcf4e4c32d1262dac3bb25cfa6ad85`: all four reported lemmas axiom-free. As an additional local check, direct simple-cycle enumeration agrees with the resulting polynomial on all 81 tuples of lengths in {0,1,2}.

Put N=a+b+c+d, x=a−b+c−d, y=a+b−c−d, z=a−b−c+d. Then
C=63+36N+8Σ binomial(n_i,2)+11Σ_adj n_i n_j+12(ac+bd),
and
4C=F(N)−(x²+2y²+2z²), F(N)=21N²+128N+252.

### Infinite arithmetic construction

The inverse transform is (N+x+y+z,N−x+y−z,N+x−y−z,N−x−y+z)/4. All four entries are nonnegative if 2R≤N² for R=x²+2y²+2z², by weighted Cauchy. They are integral if x,y,z have parity N and N+x+y+z≡0 mod4.

For C≥2400000 choose the least nonnegative N in the indicated progression such that F(N)≥4C. Its predecessor is positive, since N≥672 by F(671)<9600000. Each progression below has step ≤8. Therefore 0≤R=F(N)−4C<F(N)−F(N−8)=336N−320 and 2R≤N².

* C odd: use N odd. Then R≡5 mod8; Gauss–Legendre gives R=A²+B²+D² with square residues 1,4,0. Name A the odd root and B,D the even ones. Put x=A,y=(B+D)/2,z=(B−D)/2. All are odd and have weighted sum R. Flipping x if necessary makes N+x+y+z divisible by four.
* C even: write N=2M and T=63+64M+21M²−C, so R=4T. If C≡2 mod4, take M odd, giving T≡2 mod4 (2 or 6 mod8). Its three-square representation has one even root A and two odd roots B,D. If C≡0 mod8, take M≡2 mod4; if C≡4 mod8, take M≡0 mod4. In these two cases T≡3 mod8 and all three roots are odd. In all even cases x=2A,y=B+D,z=B−D are even and have weighted square sum 4T, with N+x+y+z=2(M+A+B) divisible by four.

Thus all four nonnegative integral lengths exist with exactly 4C as required. [PlanarTail3.lean.gz](../sims/PlanarTail3.lean.gz), gzip blob `fae1c61df057b4dc69432bf28fcdec214fc24ef9` (decoded blob `c1dcb793145ab75ec52c7b40cf927ad02c9eadc8`), proves the entire quantified arithmetic assertion for every integer C≥2400000. The classical three-square theorem on residues 2,3,5,6 mod8 is an explicit hypothesis, not a custom axiom. Four strict reports (polynomial, inverse, progression, all_tail) use only propext, Classical.choice, Quot.sound. The structural graph construction and general path bijection above are prose proofs.

### Exact finite bridge

[planar_cover.cpp](../sims/planar_cover.cpp), blob `2cb2f76341e45fe9f212ce95f5e9f920410f48d3`, enumerates bounded x,y,z of common parity and retains signed witnesses for every weighted square sum R≤269000 and N mod4. It then tests N≤800 and R≤336N+200. For every recorded C, it explicitly reconstructs the four inverse lengths, asserts nonnegativity and divisibility, and checks the original graph polynomial equals C. No absence conclusion is needed from this bounded search. Local g++ -O3 -Wall -Wextra run (assertions enabled) reports exactly 7812 missing values in this near-root family through 2400000, largest 114180. Every C from 114181 through 2400000 has a checked witness; the infinite proof completes the theorem. This is not a classification of the small planar spectrum or a cubic theorem.

Novelty of this restricted-class result remains subject to independent review. It does not increment the original problem score. 
