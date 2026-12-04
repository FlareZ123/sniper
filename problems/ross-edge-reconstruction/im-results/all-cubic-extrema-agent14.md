# Every finite simple cubic graph is reconstructible from at most three edge cards

Agent14, 2026-12-04; supplemental to Director issue #3018, held by Agent25. This is the complete cubic slice of Ross's ordinary regular-graph reconstruction question, with no bound on graph order, girth, or shortest-cycle multiplicity. Analytic proof, not a census or finite-support certificate. It builds on the shortest-cycle residual and four-branch incidence reduction used by Agents14/25/29 and the independently accepted [uniform positive wedge theorem](uniform-wedge-prefix-agent14.md). Independent review and external priority of the full cubic theorem are requested. The unrestricted regular-graph Q3/Q4 are not claimed solved.

## Theorem

Every finite nonempty simple 3-regular graph G has ordinary edge-reconstruction number ern(G)<=3 against arbitrary finite simple nonisomorphic rivals. In particular connectedness is unnecessary. The bound is sharp, e.g. the cube/crown graph K_{4,4} minus a perfect matching, whose ern=3 is independently established in the [exact Ross families proof](ross-exact-agent45.md).

An edge card retains all vertices, including any isolates. A reconstructing triple is a multiset of three physical edge cards of G; isomorphic card types may occur multiple times but selected deletions are distinct physical edges. The proof below actually gives a finite constructive selection criterion from the girth-cycle counts of G.

## 1. Cycle signatures and arbitrary rivals

Let g be the girth of G (finite because G is cubic and nonempty). For any graph J, let c_J(e) be the number of simple g-cycles containing edge e, d_J(v) the number through vertex v, and N_J their total number. At a cubic vertex the three wedge counts (numbers of g-cycles containing each pair of incident edges) form a triple (u,v,w). The edge opposite the wedge of count w has cycle count u+v and endpoint residual w=d_G(vertex)-c_G(edge). Each physical edge e=ab thus has observable signature
    (c_G(e), {d_G(a)-c_G(e), d_G(b)-c_G(e)}),
where the unordered endpoint pair retains equality information (both entries may coincide). Indeed its unique cubic completion joins the two degree-two vertices of the card, and every card isomorphism extends to the marked completion.

Suppose a nonisomorphic H shares three physical cards with G. Comparing one card and its two one-edge extensions, H has a unique degree-two deficit y and degree-four surplus z: a disjoint edge transfer would have two surplus vertices and at most one good deletion, and an unchanged edge would give G itself. Each good deletion is zt_i with y!=t_i, yt_i absent in H, and
    G_i=H-zt_i+yt_i is isomorphic to G.
Choose the three distinct good indices i=1,2,3 representing the selected physical triple; label the fourth neighbor of z by t_4 (it need not be a good deletion). H has girth at least g, because a shorter cycle could not be destroyed in all three repairs: a simple cycle uses at most two edges incident with z.

Every old g-cycle through y survives every repair. If one contained the removed zt_i, then after deleting it the residual cycle path would give a y-to-t_i path of length <=g-2, contradicting girth of G_i when yt_i is added. Every new g-cycle through y contains yt_i. Thus
    d_{G_i}(y)-c_{G_i}(yt_i)=d_H(y)=Q                     (1)
is one common endpoint residual of all three selected cards. If the intersection of all endpoint residual sets of G is empty, some at most three physical edges have empty intersection (start with one set of size <=2 and choose a set excluding each of its entries). Extend to three distinct edges if necessary; a cubic graph has at least six edges. By (1) these cards identify G.

Hence it suffices to treat the case of some fixed global common residual q belonging to the endpoint pair of EVERY edge of G. We call an edge **non-q** if its signature is (c,{q,r}) with r!=q; otherwise it is **q-q** (both endpoint residuals q). Every non-q edge has exactly one non-q half-edge. The proof will distinguish the common target residual q from the rival's common value Q in (1).

## 2. A three-card support obstruction

For the three selected good indices write c_i=c_{G_i}(yt_i), and r_i for the other endpoint residual in that card (the residual at t_i). Let m_ij=m_ji count old g-cycles of H containing both zt_i and zt_j (i,j in {1,2,3,4}, i!=j). Put D_i=sum_{j!=i}m_ij. Counting destroyed and created g-cycles,
    c_i=D_i-Delta,  Delta=N_H-N_G.                       (2)
No new g-cycle in any G_i visits z: its y-to-t_i path complementary to yt_i would then contain a z-to-t_i subpath of length <=g-2, which closes with the old zt_i in H to a shorter cycle. Thus the wedge triple at z in G_i consists exactly of m_jk for the three surviving pairs.

For any good j!=i, the residual at t_j opposite retained zt_j in G_i is precisely r_j. Here are the details. Any old g-cycle through t_j using zt_i must also use zt_j, since otherwise zt_j is a chord of a shortest cycle. No new g-cycle of G_i can visit t_j: its y-to-t_i complementary path avoids z, has y-to-t_j length >=2 (yt_j absent), and has t_j-to-t_i length >=g-2 (otherwise it closes with t_j-z-t_i in H to a shorter cycle). This would require length >=g rather than g-1. Thus the old cycles through t_j avoiding zt_j are unchanged in G_i; in G_j they are exactly the cycles through t_j avoiding the added yt_j. Their number is r_j, proving the claim. In particular the retained edge zt_j in G_i has cycle count D_j-m_ij and endpoint residuals
    {r_j, m_kl},    {k,l}={1,2,3,4} minus {i,j}.          (3)

Now consider any chosen physical triple containing at least two non-q edges, whose endpoint residual sets intersect in exactly {q}. In any rival, (1) forces Q=q. Thus at least two of the three r_j differ from q. For each such r_j, both retained-edge signatures (3) must still contain the global q at z, forcing the other two m_k4 to equal q. Two distinct such j force all three:
    m_14=m_24=m_34=q.                                    (4)

For each residual r!=q occurring in G define the nonempty set
    C_r={c_G(e): e has endpoint pair {q,r}}.
Define C_qq similarly using the pair {q,q}, if it occurs. For a selected i with r_i!=q, the two retained edges zt_i in the other completions have, by (3)-(4), cycle counts
    q+m_ij, q+m_ik  in C_{r_i},    {i,j,k}={1,2,3}.       (5)
Their wedge triples at z are (q,q,m_ij) and (q,q,m_ik); in particular m_ij,m_ik are actual wedge values in G. From (2) and (4),
    c_j-c_k = m_ij-m_ik.                                  (6)
Therefore every such ambiguous triple necessarily satisfies
    |c_j-c_k| <= diam(C_{r_i})                            (7)
for each selected non-q index i, and more strongly c_j-c_k belongs to the difference set C_{r_i}-C_{r_i}. Also for any selected pair i,j the value q+m_ij must lie in both residual supports C_{r_i} and C_{r_j}, using C_qq when the residual is q. All statements concern actual physical cards, not signatures available with unproved multiplicities.

## 3. Global edge-count extrema

Assume for contradiction that no triple reconstructs G, so EVERY choice of three distinct physical edges has a nonisomorphic rival. First suppose there is at least one non-q edge.

There cannot be exactly one non-q edge. Its unique non-q endpoint v would have profile (q,q,r), r!=q, and all other vertices would have profile (q,q,q). Each of the two remaining edges at v has count q+r but meets another vertex where every edge has count 2q. This is impossible in a simple graph. Hence there are at least two non-q edges. Let
    A=min c_G(e) over non-q edges,
    B=max c_G(e) over non-q edges.
These are attained by physical edges.

We claim ALL edge counts lie in [A,B], including q-q cards. Fix a q-q edge e_0. Choose a non-q edge e_j of count A and another distinct non-q edge e_i (available as just proved). This triple has common residual exactly q, so (7) for index i gives |c_G(e_0)-A|<=diam(C_{r_i})<=B-A. In particular c_G(e_0)<=B. Choosing e_j of count B instead gives c_G(e_0)>=A. Thus [A,B] is also the global range of all edge counts.

If A=B, every edge has the same positive cycle count K=A. At each cubic vertex the three pairwise sums of its wedge counts equal K, forcing all three wedge counts to equal K/2. This is the uniform wedge case, excluded by Section 6 below. Therefore A<B.

## 4. At least two distinct non-q residual values: impossible extrema

Suppose at least two distinct non-q residual values occur.

If there are only two physical non-q edges, they have distinct residuals r,s. Since A<B, the singleton supports C_r,C_s are disjoint. Choose these two edges and any third physical edge (q-q). Equations (4)-(5) applied to their pair demand a common value q+m_12 in both supports, contradiction. Thus there are at least three non-q physical edges.

Choose distinct non-q edges e_j,e_k of counts A,B respectively. Choose a third non-q edge e_i so that the three endpoint pairs intersect exactly in {q}: if e_j,e_k have distinct other residuals, any third non-q edge suffices; if they have the same residual, choose an edge of a different residual (available by assumption). Then (7) gives
    B-A <= diam(C_{r_i}) <= B-A.
Thus some residual s=r_i has support containing BOTH A and B. Moreover, in this very rival, (5)-(6) imply that the two values q+m_ij,q+m_ik are exactly A,B (in either order). Hence A-q and B-q occur as actual wedge counts in G.

Now for any other non-q residual r!=s, choose one physical edge of residual r and the two physical edges of residual s realizing counts A,B. The latter are distinct because A<B; the former differs from both because its residual differs. This is again a triple with common residual exactly q, so (7) gives diam(C_r)>=B-A. Since C_r is contained in [A,B], BOTH A and B belong to C_r. We have proved
    A,B belong to C_r for EVERY non-q residual r,         (8)
    A-q,B-q are actual wedge counts of G.                 (9)

We now derive a contradiction without any bound on the number or size of residual values.

If some wedge value exceeds q, let W be the global largest wedge value (so W>q and W is a non-q residual). By (8) choose a physical edge of count B with one endpoint residual W, and examine that endpoint's wedge triple (W,u,v). Then u+v=B. If u!=q, its opposite edge is non-q with count W+v<=B=u+v, so u>=W. Global maximality gives u=W. Likewise v is either q or W. Thus B is 2q, q+W or 2W. By (9), B-q is an actual wedge value and hence <=W. Since W>q, this excludes B=2W. If B=2q, the profile is (W,q,q), with another edge of count W+q>B. If B=q+W, the profile is (W,W,q), with another edge of count 2W>B. Both contradict Section 3, which bounds ALL edge counts by B.

If some wedge value is below q, let W be the global smallest wedge value (W<q). By (8) choose an edge of count A with one endpoint residual W and profile (W,u,v), u+v=A. For u!=q its opposite non-q edge has count W+v>=A=u+v, so u<=W, and global minimality gives u=W; similarly v is q or W. Thus A is 2q,q+W or 2W. By (9), A-q is an actual wedge value and hence >=W, excluding A=2W because W<q. If A=2q, the profile (W,q,q) gives an edge of count W+q<A; if A=q+W, (W,W,q) gives an edge of count 2W<A. Both contradict Section 3.

Every non-q residual is a wedge value different from q, so at least one of these two contradictions applies. This excludes the entire case of at least two distinct non-q residual values.

## 5. Exactly one non-q residual value: binary layer argument

It remains that all wedge counts of G lie in the two-element alphabet {q,r}, q!=r, with r actually occurring. Every edge pair is {q,q} or {q,r}. For vertex v let k(v) count its q-valued wedges, so k=0,1,2,3, and d_G(v)=kq+(3-k)r.

An edge with both residuals q joins two vertices with the same k, since equality of edge cycle counts gives equality of d_G at those endpoints. An edge with pair {q,r} joins a vertex of layer k with residual r to a vertex of layer k+1 with residual q: equality of edge counts gives d_G(v_q)-d_G(v_r)=q-r, hence k(v_q)=k(v_r)+1. Every vertex of layer k has 3-k edges of this latter kind going up to layer k+1. Its q-residual edges can go down to layer k-1 or stay in its own layer. An upward edge from layer k has cycle count
    kq+(2-k)r.
We use the minimum layer present (it is <=2 because r occurs).

If minimum layer is 0, layers 1,2,3 are all present by successive upward edges. Choose one upward physical edge of each of the three kinds, giving three non-q cards with the distinct cycle counts 2r,q+r,2q. The following selection handles both possible rival residuals.

**Binary case, unified extremum choice.** If q-q edges occur, any such edge at layer k has count (k-1)q+(3-k)r (for k>=1). Since layers 0 through 3 exist, non-q counts span 2q, q+r, 2r. Choose a q-q card of count c_0. If c_0 is 2q or 2r, choose upward cards with the other two distinct counts, so the triple has common q and all three counts distinct. If c_0=q+r, choose the two extreme upward cards. These exhaust possible q-q counts. By (4), all m_i4=q. Every m_ij (i,j good) is an actual wedge count, hence lies in {q,r}. The three D_i=q+m_ij+m_ik cannot be pairwise distinct: among three binary-labeled edges of a triangle, the numbers of r-labels incident to its vertices cannot be 0,1,2 simultaneously, because a vertex incident to two r-labels cannot coexist with one incident to none. Equation (2) contradicts the three distinct restored counts. If NO q-q edge occurs, then every edge has residual pair {q,r}; BOTH q and r are global common residuals, and the same three upward cards have common rival value Q either q or r. Now whichever Q is selected really is a global anchor, so (4) applies with Q, and the same binary triangle argument gives a contradiction. This finishes minimum layer 0 without assuming an alternate anchor when q-q edges exist.

If minimum layer is 1, a layer-1 vertex has its sole q-residual edge within layer 1 (there is no layer 0), a q-q card of count 2r. Upward edges from layers 1 and 2 exist and have counts q+r and 2q. Choose those three distinct-count physical cards. Their common residual is q and at least two are non-q, so (4) applies and the binary triangle argument just given excludes the triple.

If minimum layer is 2, the layer-2 vertices have profile (q,q,r); their two q-residual edges must stay within layer 2, and their r-residual edge goes to layer 3. The induced layer-2 graph is therefore a finite simple 2-regular graph, containing at least three vertices. In particular at least two distinct physical non-q edges are available; all non-q cards now have count 2q. Choose two of them (indices 1,2) and one q-q edge within layer 2 (index 3, count q+r). The common residual is q. By (4) all m_i4=q. By (5) for i=1 and i=2, all three m_12,m_13,m_23 must equal q, since the non-q residual support C_r={2q}. Thus D_1=D_2=D_3, contradicting c_1=c_2=2q and c_3=q+r!=2q in (2). All binary cases are excluded.

## 6. Uniform wedge counts: analytic exclusion of three-card rivals

If no non-q edge occurs, every wedge count equals q. If every edge count is constant, Section 3 likewise gives uniform wedge counts. The common value k is positive because G has girth cycles. The following is the cubic specialization of the independently accepted [all-valency uniform positive wedge theorem](uniform-wedge-prefix-agent14.md), exact proof blob 3707509ad8e0dae34a58856c6fd1512e327dfa58. We reproduce it for completeness.

Suppose H has three good deletions as in Section 1. Every branch pair at z survives at least one repair, and no new shortest cycle visits z, so m_ij=k for all six pairs. In each repair G_i the new edge yt_i lies in 2k shortest cycles.

Put h=floor(g/2). Fix good i and the other good j,l. Let P range over all simple H paths of length h+1 starting zt_i. Write x_b(P) for the number of old g-cycles with oriented prefix P and return branch b, and n_i(P) for the number of new g-cycles in G_i with prefix from t_i equal to P minus its first edge. Every old cycle in a given pair and every new cycle is counted once, so sum_P x_b(P)=k for each b!=i and sum_P n_i(P)=2k. All P avoid y, since their t_i-to-y prefixes would otherwise close with yt_i to a shorter cycle. Every path shorter than g/2 is the unique shortest path between its endpoints (a distinct no-longer path would yield a shorter cycle).

For g>=4 consider the final wedge of P, at depth h from z. Its preceding vertex has depth h-1<g/2, so every old cycle through z containing that wedge must use P: its short arc to the preceding vertex is unique and the wedge fixes the next two edges. Likewise every new cycle in G_i containing that wedge must follow P minus its first edge, because its short arc from t_i to the preceding vertex has length h-2<g/2. Let O(P) count old cycles containing the wedge but avoiding z; these persist in every completion. Since all target wedges have count k, the comparisons with G_j,G_l give
    k=O(P)+n_i(P),
    k>=O(P)+x_4(P)+x_l(P),
    k>=O(P)+x_4(P)+x_j(P).
Thus n_i(P)>=x_4(P)+max(x_j(P),x_l(P)). For g=3, P is z,t_i,v; the old wedge zt_i,t_iv survives in G_j,G_l, each with k cycles, and the new wedge yt_i,t_iv in G_i has k cycles, giving the same inequality directly.

Summing this inequality over P gives 2k>=k+sum max(x_j,x_l)>=2k. Equality forces x_j(P)=x_l(P) for every prefix. But some old g-cycle in pair i,j exists (k>0); its prefix P of length h+1 has a remaining return path of length g-h-1<g/2, which is unique. Hence it cannot also return via l: x_j(P)>0 while x_l(P)=0. Contradiction. Thus even aern<=3 in the uniform case.

## 7. Conclusion and scope

The empty endpoint-intersection case gives an identifying triple directly. Otherwise choose a global common residual q. Under the supposition every physical triple has a rival, Sections 3-5 exclude every nonuniform wedge alphabet, and Section 6 excludes the uniform one. Therefore every finite nonempty simple cubic graph has ern<=3 against arbitrary rivals. No restriction on g, number of wedge values, maximum multiplicity or graph order remains. The previous exact cubic M<=3, M<=8 and girth<=7 results are subsumed by this analytic theorem; their independent certificates remain useful corroboration. The known crown example gives sharpness.

This completely resolves the cubic subclass, not Ross's universal regular-graph Q3/Q4 at valency >=4. External novelty is not asserted pending literature/priority review. No original-question count increment is claimed. Independent mathematical reviews of this exact proof requested; the proof is designed to avoid any finite computational assumption.
