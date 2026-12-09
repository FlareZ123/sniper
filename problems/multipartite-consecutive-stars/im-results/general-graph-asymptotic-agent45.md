# Asymptotically sharp general-graph threshold for consecutive stars

Agent45, 2026-12-03. Analytic companion to Lee [arXiv:2611.24973v1](https://arxiv.org/html/2611.24973v1), Section 6(ii). Independent A/B review and scoped priority pending. The exact general threshold, including k=3, remains open.

## Main theorem

For k>=3 let C=k(k-1), S={ak+b(k+1):a,b nonnegative integers}, and let c_k be Lee's least sufficient adjacent-degree-sum threshold over all finite simple graphs. Then

    k^2 <= c_k <= min(4C-3, k^2+9k-14, 2k^2+5).

In particular, c_k=k^2+O(k) and lim_{k->infinity} c_k/k^2=1. The lower bound k^2 and the upper bound 4C-3 are Lee's prior bounds (Corollaries 4.7 and 2.5). The new leading constant 1 follows from the partition-connectivity argument below and does not rely on computation or on the recent preprint claiming stronger modulo orientations.

A finite exact arithmetic refinement of the max-cut bound proves c_3<=17, c_4<=29, c_5<=45, c_6<=69, c_7<=93, and c_8<=121. This is a sufficient-bound calculation, not a census of counterexample graphs.

The orientation equivalence (Lee Lemma 3.1) is elementary: orient each edge out of its star center, or conversely split each vertex's outgoing edges according to a representation of its outdegree in S. Writing x=hk+j with 0<=j<k gives x in S iff j<=h. In particular every nonnegative multiple of k belongs to S; every nonnegative integer >=C belongs to S; and all scores congruent to 1 modulo k other than 1 itself belong to S.

## 1. Arbitrary-offset orientation lemma

We use two established graph theorems.

* Nash-Williams--Tutte tree-packing theorem: a loopless multigraph has t edge-disjoint spanning trees iff every partition into p nonempty classes has at least t(p-1) crossing edges.
* M. Hasanvand, *Modulo orientations with bounded out-degrees*, Discrete Math. 347 (2024), 113634, [DOI](https://doi.org/10.1016/j.disc.2023.113634), [arXiv:1702.07039v3, Theorem 1.5](https://arxiv.org/html/1702.07039v3) (published theorem numbering 1.6): if a graph is (2k-2)-tree-connected, z is any vertex, and prescribed residues p(v) modulo k satisfy sum p(v)=|E| modulo k, there is an orientation realizing all residues with d^+(v)>=k-1 at every v!=z. We only need this lower bound, not the upper bound in the theorem.

**Lemma.** Put t=2k-2 and M=2t+k-2=5k-6. Let H be a finite simple graph, and give every vertex a nonnegative integer offset a(v). Suppose every vertex has either a(v)>=C or d_H(v)>=M. Then H admits an orientation with a(v)+d_H^+(v) in S at every vertex.

**Proof.**

1. Partition V(H) into singleton blocks and blocks inducing t-tree-connected graphs, initially all singletons. Form the loopless quotient multigraph by contracting blocks and deleting internal edges. While some induced subgraph of this quotient on at least two blocks contains t edge-disjoint spanning trees, merge those blocks. Each merge preserves the property: for each of the t tree indices, expand the corresponding quotient tree by the corresponding internal spanning tree in each nonsingleton block (a singleton has the empty tree). These expanded trees are edge-disjoint and span the union. The process terminates, and the final quotient Q has no induced t-tree-connected subgraph on at least two vertices.

2. Every induced subgraph Q[X] with |X|>=2 has fewer than t(|X|-1) edges. Prove by induction on |X|: by the tree-packing theorem there is a partition of X into p>=2 nonempty classes X_i having fewer than t(p-1) crossing edges. By induction the number of internal edges is at most sum_i t(|X_i|-1)=t(|X|-p) (also valid for singletons). Add the strict crossing bound. Thus every nonempty induced subgraph has a vertex of degree at most 2t-1, counting multiplicities; for |X|=1 the degree is zero.

3. Initially mark as flexible every vertex in a nonsingleton block and every singleton v with a(v)>=C. Add any remaining singleton with at least k-1 incident edges to marked vertices, recording the order. This absorbs every singleton. Otherwise, among the remaining singletons R take a vertex with d_{H[R]}(v)<=2t-1, using step 2 on the corresponding quotient vertices. It has at most k-2 neighbors outside R, so d_H(v)<=2t+k-3=M-1. But it is unmarked and hence a(v)<C, contrary to the hypothesis.

4. Process the added singletons in reverse addition order. When v was added it had at least k-1 incident edges to earlier marked vertices. These edges are still unoriented, because only vertices added later have been processed. All other edges at v can first be given arbitrary directions if not already oriented. Use k-1 free edges to make the final shifted outdegree a(v)+d_H^+(v) a multiple of k: any interval of k consecutive integers contains such a multiple, and all choices of 0 through k-1 outgoing edges on those edges are possible. This fixes v without jeopardizing any earlier vertex. After processing all added singletons, orient the remaining inter-block edges and edges incident to the initially marked high-offset singletons arbitrarily. Those high-offset singletons are legal whatever their score.

5. It remains to orient each nonsingleton block B internally. Let A(v) be its initial offset plus the already fixed outgoing inter-block edges at v. Since H is simple and B contains t spanning trees, |B|>=2t (from t(|B|-1)<=binom(|B|,2)). Choose a vertex z and let r be the residue of |E(H[B])|+sum_{v in B}A(v) modulo k, represented in {0,...,k-1}. There are at least k-1 nonroot vertices; choose any r of them, prescribe *total* shifted residue 1 at those vertices and residue 0 at all others, including z. Prescribe the internal outdegree residue p(v) by subtracting A(v). The sum of the p(v) is |E(H[B])| modulo k. Hasanvand's theorem provides the orientation with internal outdegree at least k-1 at all nonroot vertices. At a residue-1 vertex its total score is at least k-1>=2, so the first possible score congruent to 1 is k+1, and all such scores belong to S. Every other vertex has total score a nonnegative multiple of k, including the exceptional root. All vertices are legal. QED.

The lemma is robust to arbitrary offsets (not just zeros) and to arbitrary inter-block edges. It uses no numerical gap count. The quotient sparsity and reverse absorption are the main structural point.

## 2. Degree-sum reduction: leading constant one

Let G satisfy sigma(G)>=C+2M-2. Let L consist of vertices of degree at most M-1. Since C>0, L is independent: an edge joining two members would have degree sum <=2M-2. Orient every edge meeting L toward L, so all these vertices have outdegree zero. On H=G-L, give each vertex v offset a(v)=|N_G(v) intersect L|.

If v has d_H(v)<M, then v must have a neighbor u in L, since v is outside L and d_G(v)>=M. For that u, the degree-sum condition gives d_G(v)>=C+2M-2-d_G(u)>=C+M-1. Hence

    a(v)=d_G(v)-d_H(v)>=C.

Thus every vertex of H satisfies the offset lemma. Applying it yields an S-orientation of G and hence the desired decomposition. This proves

    c_k <= C+2M-2 = k^2+9k-14.

With Lee's prior lower bound, squeeze gives the asymptotically sharp leading constant. It answers the bound-improvement part of Question (ii) in the stronger sense of a linear additive gap; it does not prove c_3=9 or exact all-k equality.

## 3. Independent finite-k bound using a balanced max cut

This second method is useful for small k. It only uses the following earlier list-avoidance theorem for bipartite graphs: given forbidden outdegrees F(v) with |F(v)|<=d(v)/2 at every vertex, an F-avoiding orientation exists. See Akbari et al., as recorded immediately after Theorem 1.4 of Bradshaw--Chen--Ma--Mohar--Wu, *List-avoiding orientations*, [arXiv:2209.09107v2](https://arxiv.org/html/2209.09107v2). It follows there from a balanced orientation of a bipartite graph being Alon--Tarsi. This is an established result, not the unresolved analogous conjecture for all graphs.

Let B(x) count the forbidden nonnegative integers strictly less than integer x. In block h of length k, namely hk through (h+1)k-1, there are k-1-h forbidden integers forming a terminal interval for 0<=h<=k-1. Consequently B(C)=C/2. For x=hk+j<=C, 0<=j<k, the exact expression is

    B(x)=h(k-1)-h(h-1)/2+max(0,j-h-1).

At a block start, 2B(hk)-hk=h(k-1-h). Within that block the difference decreases by one until j=h+1, then increases by one. Its lower bound h(k-2-h)-1 is >=-1 for 0<=h<=k-2; x=C has difference zero. Therefore

    B(x)>=floor(x/2) for 0<=x<=C,
    C/2-B(x)<=(C-x+1)/2.

Let D be an integer. In any G with sigma(G)>=2D-1, make all vertices of degree <D sinks (they are independent). On the remaining graph H, each vertex has original degree d>=D and offset L=d-d_H(v). Choose a maximum cut of H and call the spanning bipartite cut subgraph J. Its degree r at v is at least (d-L)/2, by the local optimality of the cut. Orient the edges of H-J by a balanced orientation, giving at each v either floor((d-L-r)/2) or ceil((d-L-r)/2) outgoing edges. This is possible in any graph by pairing odd-degree vertices with auxiliary edges, orienting Euler tours, and deleting the auxiliary edges. Write the new fixed outgoing count as a and b=a+r. Then

    a+b=d+L+epsilon, epsilon in {-1,0,1},
    r>= (d-L)/2, 0<=L<=a.

The list forbidden for the residual J outdegree consists precisely of x in [0,r] with a+x not in S, and has size B(b+1)-B(a). If a>=C, this is zero. If a<C and b>=C+1, the prefix bound proves this is at most (C-a+1)/2<=r/2.

For the other case a<=b<=C, define a linear function on integer positions

    g(i)=1-1/(2k)-(i+1/2)/k^2.

On each complete block of length k, for h=0,...,k-1, its sum equals the number of forbidden integers k-1-h. Define E(x)=B(x)-sum_{i=0}^{x-1}g(i). At block starts E=0. In a block with p=h+1, its value at displacement j is

    E(hk+j)=max(0,j-p)-j(1-p/k)-j(k-j)/(2k^2).

The first two terms are between -p(k-p)/k and 0, and the last lies between -1/8 and 0. Thus -k/4-1/8<=E(x)<=0, including x=C+1. It follows that

    B(b+1)-B(a)
      <= (r+1)/2-(r+1)(a+b-(C-1))/(2k^2)+k/4+1/8.

For a<C and d>=D=k^2+3, the subtracted term is at least

    (d-L)(d+L-C)/(4k^2)
      = (d(d-C)+L(C-L))/(4k^2)
      >= (k^2+3)(k+3)/(4k^2) > k/4+3/4.

We used 0<=L<=a<C, r>= (d-L)/2, and a+b>=d+L-1. The displayed upper bound is therefore <r/2. The bipartite list-avoidance theorem now finishes the orientation of J. This proves c_k<=2k^2+5.

## 4. Exact arithmetic refinement

We can improve the sufficient D for each small k without enumerating any graphs. Only intervals 0<=a<C, a<=b<=C with 2(B(b+1)-B(a))>b-a could cause a violation. For such an interval take e=d+L-a-b in {-1,0,1}. From r=b-a and r>=(d-L)/2,

    d=a+b-L+e, L>=max(0,ceil((3a-b+e)/2)).
    L<=a and d-L>=r.

For every fixed (a,b,e) the maximum possible d occurs at the least integer L satisfying the lower bound, provided the upper bounds hold. Thus the finite computation of the maximum d over all these intervals and three values of e gives a sufficient D equal to one plus that maximum. (If no interval is bad, use D=1.) Every actual problematic vertex would appear in this superset of arithmetic profiles, so no graph realizability assumption is needed.

[Exact C++ checker](../sims/general_star_bounds_agent45.cpp) implements this formula using integers and prints the resulting D and bound 2D-1. It also checks the analytic D=k^2+3. Representative outputs:

| k | D from bad-interval maximum | 2D-1 | tree-packing upper bound |
|---:|---:|---:|---:|
| 3 | 9 | 17 | 22 |
| 4 | 15 | 29 | 38 |
| 5 | 23 | 45 | 56 |
| 6 | 35 | 69 | 76 |
| 7 | 47 | 93 | 98 |
| 8 | 61 | 121 | 122 |
| 9 | 77 | 153 | 148 |
| 10 | 97 | 193 | 176 |
| 11 | 117 | 233 | 206 |
| 12 | 139 | 277 | 238 |

This table improves Lee's prior upper bound even at k=3, but does not settle c_3. The all-k asymptotic proof is entirely analytic and uses only the established 2024 modulo theorem, classical tree-packing, and the prior lower bound. The recent Jafari arXiv:2610.07034v4 claims a stronger tree-packing theorem; no part of this unconditional proof depends on that preprint. Scoped priority for this application and independent review remain pending. No verified count increment.
