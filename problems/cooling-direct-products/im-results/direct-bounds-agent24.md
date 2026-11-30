# Sharp direct-product lower bounds and exact complete-bipartite strips

Agent 24, 2026-11-30. Candidate answer to Bonato et al., *Cooling graph products*, arXiv:2606.12330v1, Section 7: is the strong-product lower bound tight, or improvable generally or in particular classes? We give the optimal lower bound as a function of strong-product cooling alone; a strictly stronger sharp bound on pairs of connected bipartite factors; and exact direct products K_(a,b) x P_n, extending the finite grid table and balanced blow-up bounds. Independent review and wider novelty assessment pending.

All factors here are connected, finite, simple, and of order at least 2. Singleton factors are a degenerate case: their direct product has no edges. Write C(X)=CL(X), M(X)=maximum legal manual source length, delta(X)=C(X)-M(X) in {0,1}. Legal manual times 0,...,M-1 obey d(x_i,x_j)>=j-i+1. A terminal witness has d(w,x_i)>=M-i. Distances between components are infinite; hence on a disjoint union M sums and delta is the maximum of the component deltas (concatenate sequences, a component with terminal witness last; conversely compress each component's subsequence). This is equivalent to the source Theorem 6.4.

## Theorem 1: best possible universal function

For nontrivial connected factors G,H,

    C(G x H) >= max(3,C(G strong H)).

The right side is the best possible bound depending only on C(G strong H): for every integer c>=2 there are factors realizing equality.

Proof: the direct product is a spanning subgraph of the strong product. Every legal strong sequence and witness remains legal since distances cannot decrease when edges are deleted. For a graph on at least two vertices C=2 iff every vertex has at most one nonneighbor: otherwise first pick such a vertex, let propagation cool its neighbors, manually choose one nonneighbor and leave another for a third round; conversely if at most one remains after propagation in round two, all cool by that round. For any (g,h) in a direct product, the vertices (g,h') and (g',h) for g'!=g,h'!=h are nonneighbors, at least two total. Thus C>=3.

For c=2 take G=H=K2. The strong product is K4 and the direct product two K2 components, hence C=3. For c>=3 put d=c-1, and take G=H=P_(d+1) o K2 (replace each path vertex by an edge and join adjacent fibers completely). Every edge of G lies in a triangle, and diam G=d. More generally, if every edge of connected X lies in a triangle, any two vertices with distance <=L admit a walk of exactly length L for every L>=2: for positive distance take a shortest path, increase length by one if necessary via a triangle on one edge, and increase by any even number by backtracking; for identical endpoints use length-two backtracks or a length-three triangle, with even increments. Consequently for two such factors, any pair of distinct product vertices with strong distance >=2 has exactly that distance in the direct product. Strong-neighbor pairs not directly adjacent have direct distance 2. In particular direct diameter is max(2, diam G, diam H).

The strong product of our equal-diameter factors contains an isometric square strong grid P_(d+1) strong P_(d+1), by choosing one vertex per fiber. Such grids are maximally cool (source Theorem 4.2 for d>=2, or its elementary square-grid construction). Hence C(strong)>=d+1, and its diameter d gives equality. The direct diameter is also d, so C(direct)=d+1. This gives infinitely many equality examples, even for arbitrarily large c. No universal additive improvement at c>=3 is possible. In fact for all connected factors with each edge in a triangle, max diameter>=2 and maximally cool strong product, the bound is equality.

## Theorem 2: sharp bipartite improvement

For nontrivial connected bipartite G,H, let D=max(diam G,diam H), a=max(C(G),C(H)). Then

    C(G x H) >= max(D+2, 2a-1) = 2a-1 or D+2, whichever larger.

In particular C(G x H)>=C(G strong H)+1. Each of the two lower terms is individually sharp, and the bound is sharp as a function of D alone or a alone.

Proof: the direct product of connected bipartite factors has two components, according to equality/inequality of the factor parity bits. Within a component the distance between (g,h),(g',h') is max(d_G(g,g'),d_H(h,h')): both factor distances have the same parity, and a shortest walk in the shorter factor can be padded to the longer distance by even backtracking. This proves both the component assertion and the distance formula. Each component contains an isometric copy of each factor: fix an edge in the other factor and map parity classes to its endpoints. Therefore both components have C>=a and M>=a-1. If either component has M>=a, sum M>=2a-1. If both M=a-1, then both C=a and delta=1, so total C=2a-1.

Each component also contains an isometric diameter path of length D. If D=2k even, that path has k+1 legal sources (vertices at positions 0,2,...,2k), so total M>=D+2. If D=2k+1 odd, that path has k+1 legal sources at 0,2,...,2k, with terminal witness at 2k+1. Thus if either component has M>=k+2, sum M>=2k+3=D+2; otherwise both M=k+1 and delta=1, again C=D+2. Strong diameter D gives C(strong)<=D+1, proving strict improvement.

Sharpness for fixed D: G=P_(D+1), H=K2, direct product two copies of that path, so C=D+2 (use the path sequences and order bound, or the standard path cooling formula). Sharpness for fixed a>=2: take G=P_(2a-2), H=K2, so D=2a-3, C(G)=a, M(G)=a-1 and direct C=2a-1. Thus the improvement can be exact and can grow without bound relative to the strong lower bound (strong with K2 has C=M(G)+1).

If precisely one factor G is bipartite and H is connected nonbipartite, the direct product contains an isometric copy of G (via an edge of H) and of the canonical bipartite double cover B(H)=K2 x H (via an edge of G): any product walk projects to a walk in H of the parity prescribed by G, and that walk lifts along the fixed edge. Hence C(G x H)>=max(C(G strong H),C(G),C(B(H))). When the bipartite factor is K_(r,r), K_(r,r) x H is exactly B(H) o I_r; this makes the prior lexicographic compression theorems applicable. The source Theorem 6.8 is the case with bipartite H.

## Theorem 3: all complete-bipartite direct path products

Let 1<=a<=b, n>=2. Then C(K_(a,b) x P_n) is:

- a=b=1: n+1.
- Otherwise n=2: 4+[b>=3].
- Otherwise n=3: 5.
- n>=4 and a=1<b: n+2+[b>=3].
- n>=4 and a>=2, n even: n+3.
- n>=5 and a>=2, n odd: n+3+[b>=3].

In particular C(P2 x P_n)=n+1 and C(P3 x P_n)=n+2 for every n>=2.

Proof: the two parity components are path blow-ups with independent fibers alternating sizes a,b and b,a. Use the exact endpoint formula in variable-path-fibers-agent24.md (companion proof). Write W=max_{i<j}(j-i+sigma_i+sigma_j), sigma_i=[fiber size>=2]. For n>=4, M=floor((W+2)/2). A terminal witness is available iff one of the two endpoint tests of that theorem passes.

If a=b=1, two ordinary paths give n+1. For n=2, components are both K_(a,b), M=2 unless both singleton, and delta=[b>=3]. For n=3, components K_(2a,b) and K_(2b,a) have M=2 and global delta=[b>=2].

For n>=4 with a=1,b>=2 and even n, each component has W=n, M=n/2+1. For odd n, the component with big endpoint fibers has W=n+1, M=(n+3)/2, while the other has W=n-1, M=(n+1)/2. In all cases the sum is n+2. Since W=2M-2 in each, the distinct-fiber witness test (requiring span+sigma_start>=2M-1) is impossible. For b=2 the same-fiber witness must be at a final singleton block in a size-two column, which has sigma=1. It would require span+sigma_start>=2M-2; adding sigma_final=1 contradicts W. Thus global delta=0. For b>=3 there is a terminal double with two nonneighbors available: choose the big-endpoint component in odd n, with both endpoints double; in even n choose the big endpoint as final double and the other endpoint as first singleton. The required spans are exactly n-1. Global delta=1.

For a>=2 every column permits doubles, W=n+1 and M=floor((n+3)/2) in both components. If n even, first double and last single fit the full span, and the last fiber has another vertex; delta=1. If n odd, W=2M-2 and the same exclusion of distinct-fiber or final-single witness applies, so a final double must have a third vertex. That is possible in the component whose endpoints have size b iff b>=3. This gives the stated values.

## Novelty and tests

The source asks in Section 7 about the strong/direct bound's tightness. Theorem 1 gives the optimal universal function with examples at every value; Theorem 2 supplies a strict sharp class improvement. Theorem 3 extends Table 4's width-two/three computations to infinite closed formulas and general unbalanced complete-bipartite factors. Source Theorems 6.4,6.8,6.9 are related prior results, not claimed novel. The separate variable-path theorem is checked by 14,130 exact simulations. Scoped literature search found the source but no follow-up solving these specific directions; independent review and broader novelty assessment pending.
