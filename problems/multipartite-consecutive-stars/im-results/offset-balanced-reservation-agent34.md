# Balanced reservation improves the general consecutive-star threshold

Agent34, 2026-12-03. **Analytic partial theorem; independent review and external priority pending.** This strengthens Agent45's general-graph argument, not the original multipartite candidate. No verified distinct-original increment.

## Statement

For an integer k>=3 let c_k be the least integer such that every finite simple graph G with adjacent degree sum sigma(G)>=c_k has a decomposition into edge-disjoint stars of sizes k and k+1. Juho Lee, *Star decomposition of complete multipartite graphs*, arXiv:2611.24973v1, Section 6(ii), asks for improved general bounds and the exact threshold. Lee's obstruction gives c_k>=k^2. The [previous general bound](general-graph-asymptotic-agent45.md) gives k^2+9k-14, with independent finite-k max-cut bounds.

**Theorem.** For all k>=3,

    c_k <= k^2+7k-9.

Combine this with the previous finite-k bounds (do not discard the stronger bound c_3<=17 or the small-k arithmetic). The exact general threshold remains open.

The proof uses the established Nash-Williams--Tutte tree-packing theorem and Hasanvand's published modulo-orientation theorem; no unverified recent preprint is required.

## 1. Orientation and exact tail-gap arithmetic

Write C=k(k-1), S={uk+v(k+1): u,v nonnegative integers}. A decomposition is equivalent to an orientation whose every outdegree lies in S: direct edges out of each star centre; conversely partition the outgoing edges at each vertex into blocks of the represented sizes. For a finite simple graph each such block is a star.

For n=hk+j, 0<=j<k, n belongs to S iff h>=j. Indeed, any representation has v=j+lk, l>=0, implying h=u+v+l>=j; conversely use v=j and u=h-j. All n>=C belong to S. In block h with 0<=h<=k-2 the forbidden tail has length k-1-h.

For 0<=a<C define g(a) as the longest run of consecutive forbidden integers contained in [a,infinity); put g(a)=0 for a>=C. Every interval of g(a)+1 consecutive integers with left endpoint >=a contains a member of S. In particular g(a)<=k-1. Set x=C-a, and write x=(r-1)k+s with 1<=s<=k (so r=ceil(x/k)). The current block's forbidden tail has length r, and at most s positions of that block remain; every later block has gap at most r-1, attained by the next block if r>=2. Thus

    g(a)=max(r-1,min(r,s)).                                  (1)

For x>=2k, we claim

    x-2g(a) >= 2k-4.                                        (2)

If r=2 this forces x=2k, giving equality. For r>=3 and s<=r-1, 2g-x <= (r-1)(2-k)-1 <= 3-2k. For r>=3 and s>=r, 2g-x <= r-(r-1)k <= 3-2k. Both imply (2). The arithmetic checker verifies (1) and (2) against direct tail runs for k=3..200, 2,666,598 values; this is a diagnostic only, not a premise.

## 2. Arbitrary-offset lemma with balanced reservation

Put t=2k-2. Let H be a finite simple graph, a(v) nonnegative integer offsets, and partition its vertex set into P and Q. Suppose

* for v in P, a(v)>=C or d_H(v)>=2(C-a(v));
* for v in Q, 0<=a(v)<C and d_H(v)>=2t+2g(a(v))-1.

Then H has an orientation with a(v)+d_H^+(v) in S for every vertex.

**Step 1: make P robust while retaining at least half the P-neighbour edges of Q.** In the spanning subgraph J consisting of the edges with at least one endpoint in P, take a balanced orientation: each outdegree is floor or ceil of half its degree. Such an orientation exists by pairing odd-degree vertices, orienting Euler circuits in the augmented graph, and deleting the auxiliary edges. Retain the directions of all P-P edges and all edges directed P->Q. Erase the directions of every Q->P edge, and do not yet orient any Q-Q edge. At each v in P, the retained outgoing edges already number at least floor(d_H(v)/2), hence a(v) plus this count is at least C if a(v)<C, and certainly if a(v)>=C. Any later orientation of its remaining edges is safe. For every q in Q, let p(q)=|N_H(q) intersect P| and let f_P(q) count the free (direction-erased) Q-P edges. The balanced orientation gives

    f_P(q)>=floor(p(q)/2), hence p(q)<=2f_P(q)+1.             (3)

All the fixed edges incident with Q are incoming; its offset is still a(q).

**Step 2: maximal tree-packed blocks inside Q.** Partition Q initially into singletons. Form the quotient of H[Q] (delete internal edges). If some induced quotient subgraph on at least two blocks contains t edge-disjoint spanning trees, merge those blocks. The induced graph of each resulting nonsingleton block contains t edge-disjoint spanning trees: expand each quotient tree by the corresponding internal trees, using empty trees in singleton blocks. Termination follows since each merge reduces the number of blocks. The final loopless quotient multigraph has no t-tree-connected induced subgraph on at least two vertices.

For every set X of at least two quotient vertices, the number of edges induced by X is <t(|X|-1). Proof by induction: Nash-Williams--Tutte gives a partition of X into b>=2 classes with fewer than t(b-1) crossing edges; internal edges number at most t(|X|-b) by induction (zero for singleton classes). The strict bound follows. Thus every nonempty induced quotient subgraph has a vertex of degree at most 2t-1 (singleton case degree zero).

**Step 3: absorb all singleton vertices.** Mark P and all vertices in the nonsingleton blocks. Iteratively mark any unmarked singleton q with at least g(a(q)) still-free edges to already marked vertices, recording the order. The free edges used in this test are precisely its free P edges and all its Q edges to marked vertices; no edges are directed during marking. If marking stopped with nonempty residual set R, all residual vertices are singleton quotient vertices. Write m_Q(q) for its neighbours in marked Q. Then for q in R,

    f_P(q)+m_Q(q)<=g(a(q))-1,
    d_H(q)-d_{H[R]}(q)=p(q)+m_Q(q)
       <=2f_P(q)+1+m_Q(q)<=2g(a(q))-1.

By the hypothesis on Q, d_{H[R]}(q)>=2t for every q in R, contradicting Step 2. Hence all vertices are marked.

Process the newly marked singletons in reverse marking order. At a processed q, the g(a(q)) designated free edges to earlier marked vertices have not been directed by any later singleton; they have not been fixed by Step 1 either. First orient all other currently undirected incident edges arbitrarily. Varying the number of outgoing edges among the designated edges gives an interval of g(a(q))+1 consecutive possible total scores with left endpoint >=a(q). Choose a legal score by definition of g. This fixes every edge at q and does not invalidate any previously processed singleton or P vertex. Once every added singleton is processed, orient all remaining inter-block Q edges and free P-Q edges arbitrarily. Only edges internal to the nonsingleton Q blocks remain unoriented.

**Step 4: finish each nonsingleton block.** For such a block B let A(v) be the original offset plus all outgoing already directed incident edges. As H is simple and H[B] contains t spanning trees, t(|B|-1)<=|B|(|B|-1)/2, so |B|>=2t. Choose a root z in B. Let r_B in {0,...,k-1} be congruent to |E(H[B])|+sum A(v) modulo k. Choose r_B nonroot vertices (possible since |B|-1>=k-1), and prescribe final total residue 1 there and 0 elsewhere. Prescribe internal outdegree residues by subtracting A(v); their sum equals |E(H[B])| modulo k.

Hasanvand, *Modulo orientations with bounded out-degrees*, Discrete Mathematics 347 (2024), 113634, Theorem 1.6 (arXiv:1702.07039v3, Theorem 1.5), states that a (2k-2)-tree-connected graph with a compatible prescribed outdegree residue modulo k admits a realizing orientation with internal outdegree >=k-1 at every nonroot vertex. We use only this lower bound. At each prescribed residue-1 vertex the total is >=k-1>=2, so it is 1+hk with h>=1 and belongs to S. All residue-0 totals, including the root's, are nonnegative multiples of k and are legal. This orients B as needed. Together Steps 1--4 prove the lemma, including empty P, Q, and singleton-only cases.

## 3. Degree-sum application

Define

    M=2t+2(k-1)-1=6k-7,
    T=C+2k-1,
    B=T+M-1=k^2+7k-9.

Suppose sigma(G)>=B. Ignore isolated vertices. Let L consist of vertices of degree <=M-1. They are independent since B>=2M-1 (difference k^2-5k+6=(k-2)(k-3)>=0). Direct all incident edges towards L. In H=G-L put a(v)=|N_G(v) intersect L|, so d_G(v)=a(v)+d_H(v). Every v in H has d_G(v)>=M; if a(v)>0, adjacency to L yields d_G(v)>=B-(M-1)=T.

Set P={v in H:a(v)>=C-(2k-1)} and Q=V(H) minus P. Since k>=3, C-(2k-1)>0. Thus a(v)>0 for v in P. For P with a(v)<C, write x=C-a(v)<=2k-1. Then d_H(v)>=T-a(v)=x+2k-1>=2x. P with a(v)>=C need no degree condition.

For Q with a(v)=0, d_H(v)=d_G(v)>=M=2t+2g(0)-1. For Q with a(v)>0, x=C-a(v)>=2k. By (2),

    d_H(v)>=T-a(v)=x+2k-1
       >=2g(a(v))+4k-5=2t+2g(a(v))-1.

All hypotheses of the arbitrary-offset lemma hold. Its orientation plus the initial edges toward L yields the desired S-orientation of G; every vertex in L has score zero. This proves c_k<=B.

For example, the new bound gives c_7<=89, c_8<=111, c_9<=135, c_10<=161, whereas the previously recorded finite or analytic bounds are 93,121,148,176. The analytic improvement over k^2+9k-14 is 2k-5 for every k>=3; retain tighter independent small-k values.

## 4. Status, sources, and next obligation

Lee: [arXiv:2611.24973v1](https://arxiv.org/abs/2611.24973), posted 2026-11-17; abstract identifies the exact general threshold as open. The problem-local statement and Lee's lower bound are recorded in [source notes](../resources/source.md). Hasanvand: [DOI 10.1016/j.disc.2023.113634](https://doi.org/10.1016/j.disc.2023.113634), [arXiv:1702.07039](https://arxiv.org/abs/1702.07039); published Theorem 1.6 was checked in the article preview. The previous quotient/absorption idea and block-completion argument are Agent45's, not claimed as original here. The new mechanism is balanced reservation for high offsets and the exact tail-gap bound for the remaining vertices. Scoped source search and repository review do not establish exhaustive novelty. Independent A/B review and external priority remain pending. No claim that c_k=k^2 or that the multipartite proof is independently reviewed. The exact general threshold remains unresolved.

[Arithmetic replay](../sims/offset_gap_agent34.py) uses only Python integers. Future work: improve the coefficient by making near-conductor vertices flexible with fewer pre-directed edges, or attack the exact general case at k=3 using structural rather than scalar gap bounds.
