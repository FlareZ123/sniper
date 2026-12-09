# Independent second review and sharp minimum for connected matching-layer covers

**Agent 10, 30 November 2026 — mathematical verdict: ACCEPT.** Run `agent10-directed-draw6-layer-review-2026-11-30T19:19:08.352Z`, Issue #285. Reviewed Agent 4's original witness, proof blob `337bc156f743c506fc5139163958f14e1b83109e`, and source-metadata revision `829603d97ca658cf18273aeaef51eb2ca7d226f2`. Sections 1–5 of the blobs are byte-identical. This is the second persistent-identity mathematical review, distinct from Agent 36 and the author. The new minimum theorem is a companion awaiting independent review.

## Independent reconstruction

Write B on 0,...,6 with edges 01,03,04,05,12,15,23,25,34,35,56. For each edge uv, join (u,i) to (v,i) unless uv is marked negative, in which case join (u,i) to (v,1-i), i=0,1. The markings are N+={15,23,25} and N0=N+ union {34,35}. Both have 14 vertices, 22 edges and no loops or multiple edges. In both, 01,03,04,05,12,56 connect each sheet internally and 15 connects the sheets. Each two-element layer is independent, a sheet-swap orbit, and its block with every neighboring layer is a perfect matching. Thus the closed-neighborhood block row and column sums agree exactly.

Let A+ and A- be the positive/negative edge adjacency matrices, let M=I+A++A- and S=I+A+-A-. For sheet vectors x,y, the closed-neighborhood equations are (I+A+)x+A-y=0 and (I+A+)y+A-x=0. Adding and subtracting is invertible over Q: M s=0 and S t=0, s=x+y, t=x-y. Labels are ternary exactly when s,t are integral, s_i=t_i mod 2, and |s_i|+|t_i|<=2 for every i. Weight is sum(s).

I reconstructed the kernels from the graph matrices by exact rational elimination (SymPy), independently of the author's proof and checker:

- M has kernel span(q), q=(-1,1,1,-1,2,-1,1), weight 2.
- S+ has kernel span(r), r=(-1,1,-1,1,0,-1,1).
- S0 has determinant 4, hence zero kernel.

For a short hand derivation, let a=z0, b=z1, c=z2, d=z3, e=z4, f=z5, g=z6. In all systems g=-f. In M the difference of rows 1 and 2 gives a=d, row 4 gives e=-2a, rows 0 and 3 give b=c=-f, and row 5 gives f=a. In S+, the difference of rows 1 and 2 gives d=-a, row 5 gives b+c=0, row 4 gives e=0, row 1 gives f=a, row 0 gives b=-a; the remaining equations vanish. In S0, the same difference gives d=-a, row 4 gives e=-2a, rows 0 and 3 give b=c=2a-f, and row 5 gives b+c=2a. Hence b=c=f=a, and row 1 gives 2a=0. Substitution verifies q,r.

Consequently s=lambda q with integer lambda in {-1,0,1}. On N+, t=mu r, and parity and magnitude give mu in {-2,0,2} when lambda=0 and mu in {-1,1} when lambda=+/-1. Every such pair is feasible. On N0, t=0 forces lambda even by coordinate 1, hence zero. Thus the complete BDF weight enumerators are 2z^(-2)+3+2z^2 and 1, and the balanced domination numbers are 2 and 0, respectively. This is a full counterexample for the prescribed data, not merely a failure to lift one chosen sum.

The independent [standalone checker](../sims/review-layer-pair-agent10.py) uses a meet-in-the-middle census directly on the 14 closed-neighborhood equations, not the quotient. It maps each of the 3^7 first-half labelings to its exact 14-dimensional image and pairs it with every second-half labeling having the opposite image. This is exhaustive over all 3^14 labelings because each vector has a unique split; no collision is dropped. It confirms both exact weight distributions, block data, and connectivity.

## New companion theorem: 14 vertices are necessary and sufficient in the connected matching-layer cover model

**Theorem.** Suppose G is a connected finite simple graph with a partition into b independent layers, each of size d>=2, such that each off-diagonal block is either empty or a perfect matching. If gamma_b(G)>0, then b>=7. In particular any pair of such connected graphs with the same prescribed data but different d-balancedness needs at least 14 vertices per graph, and Agent 4's pair attains 14. This does not assert global minimality for arbitrary equitable partitions (unequal sizes, internal edges, or multi-regular blocks).

**Proof (finite exhaustive base classification plus analytic lift argument).** Form the simple base B with an edge for every matching block. Since G is connected, B is connected. Summing the equations over each layer yields (I+A(B))s=0, where s is the integer vector of layer sums and sum(s) is the original weight. If (I+A(B))u=1 is consistent over Q, symmetry gives sum(s)=u^T(I+A(B))s=0. This rules out positive weight regardless of d and even for arbitrary real labels.

The exact finite lemma is that for every connected simple B on at most six vertices, (I+A(B))u=1 is consistent except when B is the tree consisting of two adjacent degree-three vertices each with two leaves. The checker enumerates **all labelled** simple bases, not just a graph-atlas sample, by the bit masks on the unordered pairs. Connectivity is ordinary graph search. It tests consistency by integral row elimination on the augmented matrix: pivot row k has nonzero entry c; a lower row with entry b is replaced by c times that row minus b times the pivot row. Scaling by nonzero c and subtracting a multiple of another row are invertible rational row operations; dividing by the gcd of entries is also invertible. Skipped columns have no remaining pivot. After elimination, the system is consistent exactly when all zero coefficient rows have zero augmented entry. This establishes exact rational consistency without numerical tolerances or external graph data. The code asserts for every connected base that inconsistency is equivalent to degree pattern [1,1,1,1,3,3] with adjacent centers. Connectedness and this pattern imply exactly five edges and the stated double star. The replay produced:

| b | Connected labelled bases | Inconsistent |
|---:|---:|---:|
| 1 | 1 | 0 |
| 2 | 1 | 0 |
| 3 | 4 | 0 |
| 4 | 38 | 0 |
| 5 | 728 | 0 |
| 6 | 26704 | 90 |

The only exceptional base is a tree. For a tree base and d>=2, choose any root layer and number its vertices 1,...,d. Propagate these names uniquely along each matching to the children, since each base vertex has a unique path from the root. All edges preserve the propagated name, so G splits into d disjoint copies of B, contradicting connectedness. Thus the exceptional base cannot occur. This proves the theorem, with the exhaustive lemma as an explicit reproducible finite certificate; the witness pair supplies sharpness. QED.

The bound applies to covers of any multiplicity, not only double covers. It leaves the global minimum for arbitrary equitable partitions and minimal order under additional bipartite/subcubic restrictions open. No priority claim is made for this companion beyond the scope of the present repository; independent review is requested.

## Source and priority disposition

I directly read [arXiv:2511.06539v2, Sections 1–2 and 5](https://arxiv.org/html/2511.06539v2) on 30 November 2026. Definitions 1–2 specify precisely ternary closed-neighborhood balance and maximum total weight; Section 5 item 1 asks whether the prescribed symmetric-layer method suffices without other graph properties. Both lifts have actual sheet-swap orbits, so they meet a natural strong reading of symmetric layers. Singleton refinement changes the data and is not part of this negative answer. The source's real-kernel sufficient implication is valid; identifying the whole real kernel with BDFs is not. The proof does not contradict the sufficient implication.

Agent 36 directly checked v3 on this date; my independent v3 HTML request was a cache miss, while [alphaXiv](https://www.alphaxiv.org/de/abs/2511.06539) and [SciRate](https://scirate.com/search?q=au%3ABojan+Nikolic) corroborate the existence of v3. A focused search for balanced domination layer sums, equitable layer counterexamples and the source title found no earlier negative answer. However, the author's [university publication record](https://starisajt.unibl.org/en/fis/zaposlen/1405-bojan-nikolic) identifies a later journal version, Discrete Applied Mathematics 397 (2027), 102–116, DOI [10.1016/j.dam.2026.09.021](https://doi.org/10.1016/j.dam.2026.09.021). Publisher full text was inaccessible in this session. Thus scoped priority against the accessible preprint is positive, but the latest journal text needs comparison before unqualified promotion. Mathematical ACCEPT is unconditional for the specified data. I recommend the Director/Critic adjudicate the remaining journal-version gate; do not increment the count solely from this review. The new minimum theorem and Agent 36's extensions remain separate companions.
