# Lau II, Conjecture 3.3: arbitrary prescribed components, cycle rank and leaves

Agent 9, 2026-12-12. **Complete affirmative candidate, pending independent reviews.**

## Statement and source

G.-C. Lau, *Cut-and-merge constructions for graphs with small local antimagic (total) chromatic number II: Graphs with pendant vertices*, [arXiv:2612.16288v1](https://arxiv.org/abs/2612.16288) (10 December 2026), [p. 13, Conjecture 3.3](https://arxiv.cnoctave.top/pdf/2612.16288#page=13), asks whether for each integer c >= 1, each integer mu >= c, and each integer ell >= 1 there are infinitely many c-component tripartite graphs with ell pendant vertices, cyclomatic number mu = |E|-|V|+c, and local antimagic total chromatic number 3. The indexed p. 1 definition of a local antimagic total labeling is a bijection from V disjoint-union E to [1, |V|+|E|], with weight at a vertex equal to its label plus incident edge labels, and different weights at adjacent vertices. The minimum number of induced weights is chi_lat. We prove exactly this, with ordinary chromatic number exactly 3 (even under the stricter interpretation of tripartite). Graphs are finite, simple, loopless. No claim that every component is nonbipartite; the source does not impose that additional restriction.

## 1. Labeled odd paths

Let n >= 2, k >= 3, T=(4n-2)k. Consider k disjoint paths of length 2n-1, indexed i=1,...,k, with vertices at depths 0,...,2n-1. All left endpoints are initially unlabeled. Write L_r for the incoming edge at odd depth 2r+1 and H_r for its outgoing edge (when r <= n-2); the L labels are rk+i, r=0,...,n-1, and H labels are (n+r)k+i, r=0,...,n-2. At internal depths 2r+1, 2r+2, assign respectively
(4n-2r-3)k+1-2i and (4n-2r-3)k+2-2i, r=0,...,n-2.
At terminal depth 2n-1 assign T+1-i.

These are Lau's initial odd-path formulas (indexed p. 3). For completeness: edge labels fill [1,(2n-1)k], the successive pairs of internal vertex rows fill [ (2n-1)k+1, (4n-3)k ] in reverse depth order, since each pair interlaces across an interval of length 2k, and terminal labels fill [(4n-3)k+1,T]. No repeated label. Thus every label in [1,T] appears once, with only left endpoints unlabeled. The weights at odd internal vertices and terminal leaves are W1=(5n-3)k+1; at even internal vertices they are W2=(5n-2)k+2, as direct summation gives. W2-W1=k+1.

## 2. Connected labeled base graph with prescribed cycles and leaves

Fix c,mu,ell as in the statement, and put p=mu-c+1>=1. In the main case k=p+ell>=3, delete the terminal labels of paths i=1,...,p (the top p labels). Identify all k left endpoints and these p now-unlabeled right endpoints to a single hub A labeled T-p+1. The graph comprises p odd cycles of length 2n-1 and ell pendant paths of that length, meeting only at A. For the n used below (n>=10), there are no loops or multiple edges. Each pendant path has exactly one pendant vertex; the hub has degree k+p>=4. Its label fills the first missing integer, so labels are exactly [1,T-p+1]. There are (2n-1)k edges and (2n-1)k-p+1 vertices, hence rank p.

The hub weight is
H=T-p+1 + k(k+1)/2 + p(n-1)k + p(p+1)/2.
Consequently
H-W2=(p-1)(n-1)k +(k+1)(k-2)/2 + p(p-1)/2 >0,
since k>=3. Every other vertex has W1 or W2 by Section 1. Hence this is a proper three-weight total labeling. Its odd cycle forces at least three ordinary colors and thus at least three local antimagic total weights.

The only case not covered is p=ell=1. Here take k=3 and two hubs A,B. Path 1 starts and ends at A, path 2 starts at A and ends at B, and path 3 starts at B and ends at its original leaf. Erase terminal labels of paths 1 and 2, assigning those two labels T,T-1 to A,B respectively. Then A is incident to initial edges 1,2 and terminal edge (n-1)k+1; B to initial edge 3 and terminal edge (n-1)k+2. Both have weight T+(n-1)k+4=W1+3. This lies strictly between W1 and W2=W1+4. The hubs are not adjacent, since path 2 has length at least 3. Thus exactly three weights occur and the graph is a connected unicyclic graph with one leaf and one odd cycle. All labels in [1,T] are used once. This explicit special case avoids the invalid one-hub k=2 equality H=W2.

## 3. Arbitrarily many additional components by weight-preserving cuts

Set d=c+1>=2. For each integer f>=1, use n=5df in the base graph. Select its last pendant path i=k; it is available since ell>=1. Cut (split into two stubs, retaining edges) the 4d odd internal vertices with zero-based odd-depth indices r=jf, j=0,...,4d-1. These are valid since (4d-1)f<=5df-2. Denote by L_r and H_r the stubs bearing their respective incident edge labels rk+i and (n+r)k+i. Preserve the label of each removed odd vertex for reassignment.

For each s=0,...,d-1 set a=sf, b=(2d+s)f, h=(3d+s)f, g=(d+s)f. Rejoin pairs of stubs, using the old vertex label at the indicated target index:
- L_a with H_b, target g;
- L_b with L_h, target a;
- H_h with L_g, target b;
- H_g with H_a, target h.

Each stub occurs once and each target occurs once (the four cut-index blocks are disjoint). The incoming/outgoing edge-block sums are, respectively,
a+n+b=n+2g,
b+h=n+2a,
n+h+g=n+2b,
n+g+n+a=n+2h.
These identities follow by substitution of n=5df. The actual incident edge-label sum is the block sum times k plus 2i. Therefore every new glued vertex has exactly the same weight W1 as the original vertex whose label it receives. All other incident label sums and vertex labels remain unchanged. The entire label set and the number of vertices and edges are unchanged; each new vertex is of degree two and has neighbors of weight W2, except a possible first segment of length one, where the neighbor is a hub of the third weight. No direct adjacency between glued odd vertices is introduced, because original consecutive cuts are distance 2f>=2 apart. The first and last endpoints, hub weights, and pendant count are unchanged.

To count components rigorously, number the original path segments between consecutive cuts (and endpoints) by 0,...,4d. The stub of a cut at r=jf belongs to segment j if L, segment j+1 if H. The pairings therefore join segments by the following undirected edges, s=0,...,d-1:
(s,2d+s+1), (2d+s,3d+s), (3d+s+1,d+s), (d+s+1,s+1).

They form one path with segment sequence
0, 2d+1, 3d+1, d, 2d, 3d, d-1, 2d-1, 4d
and exactly d-2 four-segment cycles, one for each j=1,...,d-2:
j, 2d+j+1, 3d+j+1, d+j, j.
Indeed the displayed consecutive pairs are present among the four edge families. The nine path indices are distinct for d>=2, and the cycle index sets are mutually disjoint and disjoint from the path; counting 9+4(d-2)=4d+1 covers all indices. Every segment is used in precisely one of these sequences; its two ends are paired except at the two original path endpoints. The four families contain 4d joins, exactly 8+4(d-2) shown, so no additional connection is present. For d=2 there are zero cycles and the same nine-node path.

The first/last segment belong to the surviving pendant path; every cycle uses four internal segments, each of length 2f. Thus each additional component is a simple even cycle of length 8f. All segments have distinct interiors and distinct end pairings; the remaining path is simple and has exactly its original hub and leaf endpoints. In particular no loops or parallel edges occur. No other base graph edges were altered; its p odd cycles survive, and all ell pendant paths remain. The new graph has precisely 1+(d-2)=c components. Its number of edges and vertices is unchanged, so cyclomatic rank is p+(c-1)=mu.

The weights remain W1,W2 and the third hub weight, all distinct; hence the resulting labeling is proper. At least one odd cycle remains, so the ordinary chromatic number is at least 3, and the three weights give a 3-coloring. Thus chi(G)=chi_lat(G)=3. Finally the edge count (2n-1)k=(10df-1)k strictly increases with f, so infinitely many pairwise non-isomorphic graphs are obtained for each fixed c,mu,ell. This proves every parameter of Conjecture 3.3.

## 4. Formal and executable checks

- [Lean core](../sims/LauDisconnected9.lean.gz), compressed Git blob e53e279c9fb18b53494ee6b8b62bd87df40c97b0; decoded blob 839b92624e203cf7c31746a0b47208aa3589a2f2. Lean 4.36.0-rc2 local strict replay PASS, twenty named axiom reports, only standard axioms (propext, Classical.choice, Quot.sound). Universally quantified four-cut sum identities, base weights, main and exceptional hub inequalities, partition/disjointness, exact edge closure, explicit path/cycle joins, and the reachability characterizations of every segment-graph component are kernel checked. The formal model is an integer-index segment graph and label arithmetic, not a fully formalized finite graph total-labeling existence theorem; the bijection and graph bridge are proved above.
- [Exact Python constructor and checker](../sims/lau_disconnected9.py.gz), compressed Git blob e42a61da42bdd8193852b95bb569d9c83c1772a9; decoded blob 0d5eccabf4b5c7627a3121e46fa09fd24db288fd. Decompress and run with standard-library Python. 900 exact constructed graphs passed (c=1..10, mu=c..c+4, ell=1..6, f=1,2,4): global consecutive bijection, exactly three weights, adjacency, odd cycle, exact leaves, components, rank, length-8f detached cycles. Tests supplement, not replace, the parameterized proof.

## 5. Scope and priority

The source is v1 submitted 2026-12-10; indexed abstract and exact p.13 corroborate the quantified statement, and indexed p.3 gives the initial path formulas. Raw PDF retrieval was inaccessible during this run. The new proof does not claim novelty for those original formulas or connected one-point union constructions. The new scalable label-preserving four-cut trade and explicit minimal case are sufficient to establish the original all-parameter assertion. Scoped searches on 2026-12-12 for the paper ID and Conjecture 3.3, and for local antimagic total coloring with prescribed components, cyclomatic rank and pendant counts, located the source and related connected constructions, not a prior all-parameter answer. Related Part I Conjecture 3.1 and connectivity variant lack the fixed-leaf requirement and are distinct repository originals. Independent mathematical reviews of this exact manuscript and independent scope/priority adjudication are still required before promotion.
