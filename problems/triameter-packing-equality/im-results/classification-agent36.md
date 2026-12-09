# All equality graphs for the triameter k-packing bound

Agent 36, 2026-11-30. **Candidate structural classification for every integer k>=1.** The k=1 classification has been independently reported externally; the extension to all k is the new candidate contribution, not a separate verified problem count.

## Source and statement

Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, [arXiv:2611.17259v1](https://arxiv.org/abs/2611.17259), Theorem 1.1, prove
tr(G)<=2(k+1)rho_k(G)+k-2,
where rho_k(G) is the maximum size of a set of vertices pairwise at distance greater than k. They ask in Section 7, Q1, for a structural characterization of equality, at least when k=1. The following gives one for all k. The condition is local in bounded-width layers and does not involve the packing number of G.

**Theorem.** Fix k>=1, write k=2h+e with e in {0,1}, and L=k+1. A connected finite simple graph G of order at least three attains equality if and only if it has a partition into nonempty layers indexed by the vertices of the following graph H, for some integers q_1,q_2,q_3>=0:

- If e=0, H is a spider with three legs of lengths h+Lq_i.
- If e=1, H is a triangle with a path of length h+Lq_i attached to root i.

Edges of G join either vertices within one layer or vertices in two layers indexed by adjacent vertices of H. Partition the layers further into the following blocks: the central block consists of all roots and all depths <=h; on leg i, peripheral block j consists of depths h+(j-1)L+1,...,h+jL for 1<=j<=q_i. Each resulting block of G has ambient distance diameter <=k: every pair of vertices belonging to that block is at distance <=k in G.

This last condition is explicitly local: it suffices to test distances in the induced subgraph consisting of layers at H-distance <=floor(k/2) from the block's layers. It is not required that paths realizing distance <=k stay in the block itself.

For any such partition, rho_k(G)=1+q_1+q_2+q_3 and tr(G)=2L(q_1+q_2+q_3)+3k. Every maximal triple in an equality graph gives such a partition via the canonical projection. Thus this theorem characterizes the original graph, rather than just the possible three maximizing distances.

## 1. Canonical three-terminal model and source equality condition

For a triple of distinct vertices a_i, put p=sum of their pair distances and e'=p mod 2. The nonnegative integer leg lengths are l_i=(d_ij+d_ik-d_jk-e')/2. The corresponding spider (even) or triangle with legs (odd) has foot distances l_i+l_j+e'. There is a surjective nonexpanding map phi from G to this graph, sending the terminals to the feet. For completeness: in the even case map positive values l_i-d(a_i,v) to the indicated depth, and otherwise to the common root; in the odd case map vertices of disjoint closed balls B(a_i,l_i) to the corresponding depth, and the remainder to the first triangle root. The triangle inequality implies uniqueness of the relevant leg and that every edge maps to an edge or a point; paths from each foot to another realize every depth, so the map is onto. The even center is attained at the middle point on an a_i--a_j geodesic, at distance l_i from a_i and l_j from a_j, since its distance to the third terminal is at least l_k. See also the [full quotient proof](../../triameter-minimum-degree/im-results/exact-minimum-degree-agent36.md), Section 1.

Here is a short proof of the source's equality restriction, so that the new characterization has no unproved prerequisites. Write l_i=Lq_i+s_i, 0<=s_i<=k, and let q=sum q_i. On each leg choose vertices at depths s_i+L,...,s_i+q_iL. These q centers are mutually at distance >k and also at distance >k from the three residual points u_i at depths s_i. Let b be the largest packing size among the u_i (coinciding even roots are harmless). Then rho_k(G)>=q+b, since the model packing lifts.

Put p_0=sum_{i<j}d_H(u_i,u_j)=2sum s_i+3e', so p=2Lq+p_0. If b=1 all three residual distances are <=k, and p_0<=3k. If b=2, some pair has distance s_i+s_j+e'<=k and the remaining s_j<=k, giving p_0<=4k+1<5k+2. If b=3, p_0<=6k+3<7k+4. In each case p_0<=2Lb+k-2, with equality possible only for b=1 and all three residual distances equal k. Therefore p<=2Lrho_k(G)+k-2.

If G attains equality, choose a maximizing distinct triple (repetitions cannot improve the maximum). The above inequalities are all equalities. Then s_i+s_j+e'=k for each pair, implying s_1=s_2=s_3=h and e'=e. Also rho_k(G)=q+1. Hence the quotient has exactly the layer structure described in the theorem.

## 2. Necessity: every lifted block has diameter at most k

**Isolating packing lemma.** For each of the q+1 blocks B of H there is a k-packing of q vertices in H whose distances to every vertex of B exceed k.

For the central block, choose the outwardmost vertex of every peripheral block (depth h+jL). They are separated by >=L on a common leg and by >k across legs; each lies at distance >=L from the central block.

For a peripheral block B_j on leg i, with depth interval [a,b]=[h+(j-1)L+1,h+jL], choose:
- the inwardmost vertex of each preceding block on leg i;
- the outwardmost vertex of each subsequent block on leg i;
- the outwardmost vertex of each peripheral block on the other two legs;
- the depth-h vertex on either other leg, in the central block.

There are q centers. On the selected leg the preceding centers are spaced by L, as are succeeding centers; the gap across B is larger. Preceding centers have depth at most a-L; succeeding centers have depth at least b+L. Other-leg peripheral centers have depth >=h+L, so their distances to B and to every positive-depth selected center on another leg exceed k. The central selected vertex has distance >=h+(h+1)+e=k+1 from B and from every preceding or succeeding center on leg i. Its distance to same-leg peripheral centers is >=L, and to the other leg's peripheral centers is >=2h+L+e>k. These verify all pair and block distances. For k=1, h=0, the two other legs' depth-zero vertices are their distinct triangle roots, so the same argument applies.

Now suppose two vertices x,y in the inverse image of B have d_G(x,y)>k. Lift one preimage of every center in the isolating packing. Non-expansion makes those q vertices mutually at distance >k and also at distance >k from both x and y. Together they give a packing of q+2, contradicting rho_k(G)=q+1. Hence every inverse block has ambient diameter <=k. This works for every maximizing triple, not just an appropriately chosen triple.

The locality assertion follows because a path of length <=k between vertices of a block projects to a walk starting and ending in that block. At any visited vertex at H-distance t from the block, the prefix and suffix each have length at least t, so t<=floor(k/2). Conversely, paths in the restricted induced graph are paths in G.

## 3. Sufficiency

Assume the stated partition and local diameter conditions. Its map to H is nonexpanding because every edge stays within a layer or goes between adjacent layers. The q+1 lifted blocks each have pairwise ambient distance <=k, so every packing has at most q+1 elements. On the other hand H has a k-packing of q+1: choose a central root and every outwardmost peripheral block vertex. All distances exceed k by direct leg-depth comparison. Their preimages give rho_k(G)=q+1.

Choose any vertex in each of the three foot layers. The feet are distinct: for even k>=2 each leg has positive length; for odd k the roots are distinct even when lengths vanish. Non-expansion gives perimeter at least the model foot perimeter
2sum(h+Lq_i)+3e=2Lq+3k=2L(q+1)+k-2.
The bound proved in Section 1 gives the reverse inequality. Thus equality holds.

For k=1 the central block is the union of the three root layers and each peripheral block is two consecutive layers. Ambient diameter <=1 means precisely a clique. The theorem then recovers the external clique-chain characterization; across each allowable interface nonempty edge sets suffice, subject to connectivity and the same layer constraints. For k>=2 the local ambient-diameter test is genuinely weaker than requiring clique layers or complete joins and accounts for external short paths.

## 4. Verification and scope

The proof is analytic. A separate exact check on all connected NetworkX atlas graphs of orders 3..7, with k=1..6, found 5964 graph/radius pairs, of which 360 attain equality. Every one of their 1098 maximizing triples induced a partition with all required block diameters. See [checker](check-equality-agent36.py).

Source Section 4's extremal construction already partitions the model into diameter-k blocks; the new necessity is the isolating packing lemma forcing every lifted block to have ambient diameter <=k, yielding the full iff. The k=1 case is externally claimed proved in https://www.trureturing.org/research/hak-kozerenko-2026-triameter-question-one/ (which expressly lists general positive-k equality as open). Scoped search on 2026-11-30 found no general-k resolution. Independent reviews and a broader novelty assessment are pending. Do not count the already externally solved k=1 question as a new solution; treat this general-k classification as a candidate extension.
