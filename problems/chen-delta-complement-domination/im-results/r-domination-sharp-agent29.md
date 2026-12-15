# A sharp parity refinement of the Nordhaus–Gaddum r-domination inequality

**Author candidate, 2026-12-15.** This is a self-contained improvement and equality classification for the ordinary bound attributed to Prince (2008), with a degree-class transfer answering part of Chen's 2026 §8 direction. Independent proof and priority review pending; no additional original-solution count is asserted here.

## Theorems

Let r≥2 be an integer. The r-domination number d_r(F) of a finite simple graph is the minimum size of a set S such that every vertex outside S has at least r neighbors in S. Write F^c for the ordinary complement and m=|V(F)|.

**Theorem 1.** For all F,

    d_r(F)+d_r(F^c) ≤ m+2r-1,

with equality **if and only if** m=2r-1 and F is (r-1)-regular. In particular, unless r is odd and m=2r-1,

    d_r(F)+d_r(F^c) ≤ m+2r-2.

For even r the coefficient 2r-2 is optimal uniformly in the order: take F=K_{r-1,r-1}, of order 2r-2. Both graphs have maximum degree less than r, so both r-domination numbers equal the order. The exceptional equality for odd r is realizable by an (r-1)-regular circulant of order 2r-1. Thus the dependence on parity is genuine.

**Theorem 2.** For any fixed partition P of a graph G of order n into nonempty blocks V_i, set H=G^P (flip adjacency within each block, keep all cross edges). For even r,

    d_r(G)+d_r(H) ≤ n + Σ_i min(|V_i|, 2r-2).

For odd r the same inequality holds after adding the number of blocks of order 2r-1 whose G-induced graph is (r-1)-regular. This is stronger than the immediate n+(2r-1)k transfer and applies in particular to the degree-class complement. The ordinary equality exception in Theorem 1 cannot occur on other orders.

## Proof of Theorem 1

Call a set X **r-removable** in F if each vertex in X has at least r neighbors in V(F)\X. Let a be the maximum size of such a set in F, and b the maximum size in F^c. Then a=m-d_r(F) and b=m-d_r(F^c).

If m<2r-1, the all-vertices choice for domination gives a strictly smaller sum than m+2r-1. Otherwise fix any seed S of size q=2r-1. Every outside vertex has at least r neighbors in S in exactly one of F and F^c. Split the outside vertices into A (those with at least r neighbors in F into S) and B (those with at least r neighbors in F^c into S). They are r-removable in the respective graphs since S is disjoint from both. Thus a+b≥m-q, proving the classical upper bound.

Assume now equality, so

    a+b=m-q,   q=2r-1.

Define d=a+r-1, and partition the vertices according to their F-degrees:

    U={v: deg_F(v)>d},  M={v: deg_F(v)=d},  L={v: deg_F(v)<d}.
    h=|U|, l=|L|, z=|M|.

Every set of a+1 vertices of U would be r-removable in F (each has degree at least a+r and loses at most a neighbors inside the set), so h≤a. By symmetry l≤b: the degree of every vertex of M in F^c is m-1-d=b+r-1 and vertices of L have larger complement degree.

Put p=a-h+1 and t=b-l+1. Both are positive, and

    z=q+p+t-2 ≥ p+t+1.

We will use two simple forbidden configurations:

- If X⊆M has size p and every x∈X has a nonneighbor in U∪X other than itself, then U∪X has size a+1 and is r-removable in F. Each U-vertex has degree at least a+r, and each M-vertex of degree a+r-1 loses at most a-1 internal neighbors because of the specified nonneighbor. Contradiction.
- Symmetrically, if Y⊆M has size t and every y∈Y has an F-neighbor in L∪Y, then L∪Y is r-removable in F^c, of size b+1. Contradiction.

### Claim 1: p=1 or t=1

At least one of F[M] and F^c[M] is connected: the complement of a disconnected graph is connected. A connected graph has a connected induced subgraph of each size from 1 to its order, obtained by growing a connected vertex set along edges. If p,t≥2 and F[M] is connected, choose a connected t-vertex induced subgraph Y; each vertex has an F-neighbor in Y, violating the second forbidden configuration. If F^c[M] is connected, choose a connected p-vertex induced subgraph X there, violating the first. Since z≥p+t+1, the requested sizes are available. This proves Claim 1.

### Claim 2: p=t=1

By symmetry assume p=1. The first forbidden configuration now implies that every vertex of M is adjacent to every vertex of U. Indeed, otherwise take that single vertex as X. Since h=a and every M-vertex has degree a+r-1, each has exactly r-1 neighbors in M∪L.

Suppose t≥2. Call a component of F[M] anchored if it contains a vertex with a neighbor in L. From an anchored component of order c we can choose any number s in {0,1,...,c} of vertices with the property that each chosen vertex has an F-neighbor in the chosen set or L: for s≥1 grow a connected induced subgraph from an anchored vertex. From a nonanchored component of order c we can choose any size s in {0,2,3,...,c} by growing connected sets. Such a component has minimum degree r-1≥1, so c≥2.

If there is any anchored component, start with it; adding the other components one at a time gives every total size from 0 to z. Formally, an existing interval [0,u] of attainable sizes with u≥1, plus {0}∪[2,c], gives [0,u]∪[2,u+c]=[0,u+c]; anchored components are even easier.

If there are no anchors but some component has order at least 3, start with it; the same addition argument gives the attainable sizes {0}∪[2,z], because for u≥3,c≥2 the intervals [2,max(u,c)] and [4,u+c] are contiguous. If neither condition holds, all components are K2. In that case r-1=1 (there are no neighbors in L), so r=2, z=3+p+t-2=t+2, and z is even; hence t is even. A union of t/2 edges then gives size t.

In every case, because 2≤t≤z, we have found a t-element set Y such that each y has an F-neighbor in L∪Y. This is the second forbidden configuration. Therefore t=1, proving Claim 2.

### Claim 3: a=b=0

Claims 1 and 2 imply h=a, l=b, z=q. Every M-vertex is adjacent to all of U (as above) and to none of L (the complement-symmetric argument for t=1). Consequently F[M] is (r-1)-regular on q vertices.

If a≥1, take a-1 vertices of U and two nonadjacent vertices of M. Such a pair exists since r-1<q-1. This set of a+1 vertices is r-removable in F: each high-degree vertex has at least r external neighbors by degree at least a+r, and each M-vertex has a nonneighbor within the set, so loses at most a-1 neighbors to the set from its degree a+r-1. Contradiction. Thus a=0. The complement-symmetric argument gives b=0 (F^c[M] also has degree r-1 and a nonedge). It follows that m=q, M=V(F), and F is (r-1)-regular.

Conversely, if m=q and F is (r-1)-regular, its complement is likewise (r-1)-regular. Neither graph has an r-removable singleton, so both r-domination numbers equal m. Their sum is 2m=m+2r-1. The handshake lemma rules out an odd regular degree r-1 on the odd order q if r is even. Since all numbers are integral, the one-unit refinement follows outside the equality case.

This proves Theorem 1.

## Proof of Theorem 2

Take locally minimum r-dominating sets in each block on each side and union them. Every outside vertex already has r neighbors in the chosen set from its own block, so unchanged cross edges cannot violate the condition. Therefore the global two-graph sum is at most the sum of the local ordinary-complement sums.

Use Theorem 1 on each block and also the trivial bound 2|V_i|. For even r this gives local |V_i|+min(|V_i|,2r-2). For odd r it gives the same except for the exactly classified exceptional blocks, on which the local sum is one larger. Summing proves the theorem.

## Context and scope

The classical general bound n+2r-1 is attributed to Prince (2008), and the r=2 bound n+2 to Volkmann (2008), in the survey by Aouchiche and Hansen, *A survey of Nordhaus–Gaddum type relations*, Discrete Applied Mathematics 161 (2013), §2.1.27, and in *Nordhaus–Gaddum type inequalities for multiple domination*, Canadian Journal of Mathematics/related combinatorial journal literature (2019), Theorem 2.2 discussion. We give an independent proof of the classical upper bound and a structural refinement, not a claim of novelty for the classical inequality. The new assertion for priority review is the full equality characterization for r≥2, the consequent even-r and nonexceptional-order improvement, and its partition transfer.

The motivating source is Pinhe Chen, *Refined Nordhaus–Gaddum-Type Bounds for Roman and Total Domination on δ-Complement Graphs*, Mathematics 14 (2026), 1797, https://doi.org/10.3390/math14111797, §8. An exhaustive small-graph test is planned as independent error detection, not a substitute for the proof.
