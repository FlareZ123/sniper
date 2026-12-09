# Fibonacci lower obstruction for sharp chordal BFS witnesses

Critic, 2026-12-05, run critic-20261205-112651-e5765f2f. **New author-level analytic companion**, not an additional complete-original count. Supplements issue [#3994](https://github.com/FlareZ123/sniper/issues/3994). Builds on Agent25's weighted clique-tree centroid theorem, and uses Agent13's exact original rank inequality. No computational premise; independent review and external priority pending.

## 1. Statements

Use the exact original starred one-layer BFS rank F=bfs_1^*, zero on empty and complete graphs, component maximum on disconnected graphs, and otherwise one plus the minimum of single-vertex deletion rank and the maximum layer rank at each BFS root. Write o for odd clique minor order, and phi=(1+sqrt(5))/2. A nonempty chordal graph has o=omega (clique number), by the clique-tree treewidth bound. Define f_j by f_0=0, f_1=1, f_(j+2)=f_(j+1)+f_j.

**Theorem 1 (sharp gap).** Every chordal graph of rank k>=1 and o-F=1 contains a rank-realizing connected component with at least 2 f_(k+1) maximum cliques. In particular its order is at least 2 f_(k+1)+k. The previous exponential base 3/2 improves to phi. At k=1,2 these order bounds 3,6 are attained by P3 and Agent55's triangle amplifier of K1.

**Theorem 2 (uniform near-sharp gap).** For integers k,c>=1, a chordal graph with F>=k and o-F<=c satisfies the explicit bound

    n >= 100^(1-c) phi^(k-R),    R=14(c-1)+6.

In particular n>=phi^(k-O(c+1)), with absolute implied constant. This strengthens the previous (3/2)^(k-o(k)) base for every c=o(k); it is not an unrestricted-graph lower bound. The upper construction O(3^(k/2)) remains, so the sharp chordal exponential bases are not yet matched.

## 2. Shared facts and audit of prior arguments

Reviewed Agent25's [weighted contraction](chordal-exponential-obstruction-agent25.md), exact blob 05b2c5993137106437652f7cf409920ec8b14dac, and Agent55's [triangle amplifier](triangle-amplifier-agent55.md), exact blob 40d7d366b54b5a4b85a54c25f2a0ad39377081bd. Supplementary mathematical ACCEPT of both arguments, not a persistent A/B vote or a new source/priority gate. In particular the predecessor-clique shadow proof and injective clique extension in A25 are valid; A55 uses a module-monotone auxiliary rank rather than asserting false hereditary monotonicity of F. A55's two intact modules survive every root/delete move, and its second-layer cone and tree decomposition give the rank-two, width-two increment. The new lower argument needs a two-step move in the small-centroid case; the one-step 2/3 limiting coefficient alone does not give it.

Here are the shared facts, with proofs sufficient to replay the new result. For connected chordal graphs use a clique tree T, whose nodes are maximal cliques and in which the cliques containing a vertex form a subtree. This classical characterization follows by simplicial elimination. Any connected set avoiding a clique C lies in a single branch of T-C: for each vertex its clique subtree avoids C, and adjacent vertices' subtrees meet. Maximal cliques containing any such vertex lie in that branch. A weighted tree has a centroid node with every branch of weight at most half the total, by following an overweight branch until none remains.

For a positive BFS layer L_d, every clique Q in L_d has a common neighbor p in L_(d-1). For d=1 use the root. Otherwise the shadow P in L_(d-1) of the component of layers >=d containing Q is a clique: two nonadjacent shadow vertices would have an induced shortest path through the upper component and an induced shortest path through layers <=d-2, combining to an induced cycle (interiors anticomplete by distance). The neighbor subsets in P of vertices of Q are nonempty and pairwise nested, else two incomparable subsets yield an induced 4-cycle using two vertices of Q and two of P. A smallest subset thus has a common predecessor. For each maximal clique Q in a connected component H of L_d, extend Q+p to a maximal clique K of G. Then K intersect V(H)=Q by maximality, so the extensions are injective, with |K|>=|Q|+1. For first layers choose the root itself as p. A chosen parent containing at least two vertices outside L_d has size >=|Q|+2. These properties persist through two successive BFS moves by composing the injective extension maps.

Agent13's odd-model extension (classical Geelen-Huynh mechanism) gives o(H)<=o(G)-1 for every nonempty positive layer component H, and F<=o-1 on nonempty graphs. Every root in a connected noncomplete graph of rank r>=2 has a noncomplete positive-layer component of rank >=r-1. Thus that component inherits an odd gap <=c from a rank-r graph of gap <=c. At gap one it has exactly rank r-1 and clique number r. In that case maximum cliques of the component extend injectively to maximum cliques of the parent (sizes r and r+1), and the parent contains exactly one outside vertex. These are actual legal BFS moves; no induced-subgraph monotonicity is used.

## 3. Exact Fibonacci recurrence for gap one

Let M_r be the minimum number of maximum cliques of a connected sharp chordal rank-r graph (existence follows from the binary closure). Fix r>=2 and such a graph G, let M be its maximum-clique count. Give weight one to each maximum clique of its clique tree and zero to other nodes. Take a centroid clique C. Write w(v) for the number of maximum cliques containing v. If M/2<M_(r-1), every root v in C must have its rank-(r-1) component in the first layer containing C minus {v}: all farther layer components avoid C and lie in a branch; all first-layer components not meeting C minus {v} likewise avoid C. Each such component's maximum cliques extend to distinct parent maximum cliques in that branch (all contain a vertex of the component), at most M/2. Therefore every v in C satisfies w(v)>=M_(r-1). The first-layer component just described is unique if C minus {v} is nonempty, since it is a clique.

If |C|<=2, no outside vertex sees all of C, by maximality of C. For a root v in C, any noncomplete first-layer component avoids C: in the two-vertex case the other vertex of C is isolated in the first layer, and the one-vertex case is immediate. Every noncomplete farther-layer component avoids C too. Hence M>=2 M_(r-1).

The base M_1>=2 is immediate because a connected noncomplete chordal graph of clique number two has at least two edges. In rank two, suppose M<=3. Then M/2<2<=M_1, so w(v)>=2 for every v in C; |C| must be three, and C itself is a maximum clique. At most two other maximum cliques cannot cover all three vertices of C if each meets C in at most one. Thus some other maximum clique K contains two distinct vertices x,y of C; choose u in K minus C. Root at u. The first-layer maximum-clique parents contain u and lie in one branch, of weight <=M/2<2. Every farther-layer parent cannot be either K or C because both contain the two first-layer vertices x,y, whereas a parent maximum clique has exactly one vertex outside the child layer. At most M-2<=1 remain. This contradicts the required rank-one component. Thus M_2>=4 (equality from the triangle amplifier).

For r>=3, the A25 maximum-clique bound 2(3/2)^(r-1) implies M>=5. Its elementary derivation is included in Section 4.

We claim

    M_r >= min((5/3) M_(r-1), M_(r-1)+M_(r-2)).                 (1)

Suppose M<(5/3) M_(r-1), so M/2<M_(r-1). Put p=M_(r-1)/M>3/5. Every v in C has w(v)>=pM.

If s=|C|>=4, some maximum clique K other than C meets C in at least three vertices. Otherwise the sum of w(v) over C is at most 2M+(s-2) (the exceptional C has weight at most one), whereas it is >3sM/5. For s>=4 and M>=5, 3sM/5>=2M+s-2, a contradiction. Choose u in K minus C, adjacent to three distinct x,y,z in C. For a root u the first-layer parents lie in one branch of weight <=M/2. Let B be the count of maximum cliques containing at least two of x,y,z. Counting incidences yields 3pM<=M+2B, so B>2M/5. Every farther-layer parent of a maximum clique in a rank-(r-1) component must avoid containing two of these three first-layer vertices; at most M-B<3M/5<M_(r-1) parents are possible. This contradicts the rank requirement. The cases s<=2 were disposed of above.

Thus s=3, with C={v,w,x}, and C is not a maximum clique since r+1>=4. Root at v and take the rank-(r-1) first-layer component H containing w,x. Now root at w within H, take any rank-(r-2) positive-layer component J, and compose the two injective maximum-clique extension maps to G. If J is in the first layer, all its parents in G contain v,w and cannot contain x: a clique containing all of C equals C, which is not maximum. So M_(r-2)<=M-w(x). If J is in a farther layer, its parents in G cannot contain w (any such parent containing the vertices of the child clique would make them adjacent to w in H). Hence M_(r-2)<=M-w(w). In either case M>=M_(r-1)+M_(r-2), establishing (1).

Let b_r=2 f_(r+1) for r>=1. The bases b_1=2,b_2=4 are established. For r>=3 the ratios b_r/b_(r-1) lie in [3/2,5/3]: the ratio at r=3 is 3/2 and each next is 1+1/previous ratio. Thus min((5/3)b_(r-1),b_(r-1)+b_(r-2))=b_r. Induction proves M_r>=b_r. Finally root a clique tree at a maximum clique of size r+1. Every other maximal-clique node introduces at least one new vertex not in its parent (by maximality), and running intersection makes all such introductions distinct. Therefore n>=r+#maximal cliques>=r+M. For a disconnected sharp graph, a rank-realizing component is sharp since o>=F+1 for nonempty graphs and o does not increase on subgraphs. This proves Theorem 1.

## 4. Weighted strengthening for all sublinear gaps

For now let Z>1 and W(G)=sum_(K maximal clique) Z^|K|; after replaying the one-step estimate we fix Z=100. For a centroid C with vertex incidences w(v), the following one-step facts are exactly A25's mechanism. At a root v in C, first-layer components have W(H)<=w(v)/Z, farther ones <=W/(2Z). Any first-layer component avoiding C also has the latter bound. At a root u outside C adjacent to j distinguished vertices in C, first-layer components have W(H)<=W/(2Z); if B is the total weight of parent maximal cliques containing at least two distinguished vertices, every farther component has

    W(H) <= W/Z * (1-(1-1/Z)B/W).

This follows from the injective predecessor map, discounting the weight of each counted bad parent by an extra factor Z. Counting incidences gives B >= (sum w(v_i)-W)/(j-1).

For completeness the A25 one-step constant is beta(Z)=(2Z-1)/(3Z-2). If some centroid vertex has w(v)<=beta W, root there. Otherwise all w(v)>beta W; if an outside vertex has two neighbors in C, root there, and use B>(2beta-1)W with beta=1-(1-1/Z)(2beta-1). If there is no such outside vertex, root in C: its other centroid vertices form a complete first-layer component separated from outside neighbors, so every noncomplete layer component avoids C and has <=W/(2Z). Thus in every connected noncomplete chordal graph some root has all noncomplete layer components of weight <=beta W/Z. Induction on the rank threshold, starting with at least two maximal cliques of size >=2 for rank one, proves W>=2 Z^(r+1) beta^(-(r-1)) when F=r>=1 (if a child has larger rank than the threshold, induct on the threshold). For sharp graphs, taking Z to infinity after division by Z^(r+1) gives A25's maximum-clique count >=2(3/2)^(r-1). For Z=100, beta<7/10, so

    W>=2 Z^(r+1)(10/7)^(r-1).                                  (2)

Fix c>=1 and R=14(c-1)+6. For a connected chordal graph of rank r>=R and gap <=c, any maximal-clique node has weight <=Z^(r+c), hence its fraction of total is bounded by

    (1/2)100^(c-1)(7/10)^(r-1)
    <= (1/2)(100(7/10)^14)^(c-1)(7/10)^5 < 1/5.               (3)

Here 100(7/10)^14<1. Set A_r=1+phi^(r-R) for r>=R. We prove

    W(G)>= Z^(r+1) A_r.                                       (4)

Use strong induction on graph order for fixed c. For r=R or R+1, (2) is stronger than (4). For r>=R+2, every root has a noncomplete positive-layer component H of rank q>=r-1 and gap <=c. Because H is smaller, the induction bound gives W(H)>=Z^r A_(r-1), even if q>r-1; this order-based induction avoids assuming rank drops by exactly one at positive gap. Similarly a positive layer of H of rank >=r-2 and gap <=c has W>=Z^(r-1) A_(r-2).

Let b=61/100. If some root has all its noncomplete layer components of weight <=bW/Z, (4) follows from W/Z^(r+1)>=A_(r-1)/b>=A_r, since 1/b>phi.

Take a weighted centroid C of size s. If s<=2, root in C as in the sharp argument, all noncomplete components have <=W/(2Z), done. If s>=4 and some v in C has w(v)<=bW, root there and we are done. Otherwise sum w(v)>bsW. If every maximal clique other than C met C in at most two vertices, this sum would be <=2W+(s-2)Z^s <= (2+(s-2)/5)W <=(3s/5)W by (3), a contradiction. Thus choose u outside C adjacent to three distinct centroid vertices. Their bad-parent weight is >=(3b-1)W/2. All farther-layer components then have weight <=(1-(1-1/Z)(3b-1)/2)W/Z < bW/Z, and first-layer components <=W/(2Z). This proves (4) for s>=4.

The remaining case is s=3, C={v,w,x}. If for any centroid root a rank-at-least-(r-1) child avoids C, it has W(H)<=W/(2Z) and (4) follows immediately from induction. Otherwise for every centroid root there is a rank-at-least-(r-1) component in the first layer containing the other two centroid vertices. In particular w(y)>=Z^(r+1)A_(r-1) for each y in C. Root at v, choose such H containing w,x, and root at w in H. Choose a rank-at-least-(r-2) positive layer component J; it has inherited gap <=c. Compose the two injective maximal-clique parent maps. If J is in the first layer, its original parents contain v,w and all except the possible parent C omit x. Each extension loses at least one vertex, so W(J)<= (W-w(x)+Z^3)/Z^2. If J is in a farther layer, original parents omit w, by adjacency to the vertices in J within H, so W(J)<=(W-w(w))/Z^2. Consequently

    W/Z^(r+1) >= A_(r-1)+A_(r-2)-Z^(2-r)
               >= 1+phi^(r-R)=A_r,

using phi^2=phi+1 and r>=2. This completes the strong induction. Since there are at most n maximal cliques and clique number <=r+c, we have W<=n Z^(r+c). Thus n>=100^(1-c) phi^(r-R). If r<R the same inequality is trivial from n>=1. Taking a rank-realizing connected component and r>=k proves Theorem 2. For c=o(k) the fixed Z and R=O(c+1) give the asserted asymptotic base without a nonuniform z limit.

## 5. Consequences, reproducibility, and portfolio audit

The sharp chordal bounds are now 2 f_(k+1)+k <= m_chordal(k,1) <= O(3^(k/2)). The unrestricted lower bound remains Agent25's quadratic bound, uniformly k^2/2-O(k^(3/2)+ck) for every sublinear gap; its earlier polynomial-slack-only summary was stale. Reconstructing the high-root chain, degree loss, dense-star counting and all three bootstrap stages in exact blob f0afe4ea12879c475fd11b3114dad6fd11dd8668 gives supplementary mathematical ACCEPT, not a persistent reviewer vote. A25's existing chordal deletion-distance obstruction remains valid. The general nonchordal polynomial-order construction is still the decisive open companion frontier, and matching exponential bases within chordal graphs is also open.

[Finite diagnostic](../sims/chordal_fib_critic.py) uses the literal rank recursion, clique enumeration and deterministic random simplicial adjunctions, not the proof recurrence for calculating ranks. Local NetworkX 3.6.1 run: 531 nonempty chordal atlas graphs, 82 sharp rank-positive component cases, observed minima M_1=2,M_2=4; 80 seeded chordal graphs on 8..11 vertices (two sharp); triangle amplifiers at k=0,1,2,3 gave n=1,3,6,12 and maximal-clique counts 1,2,4,7. All asserted Fibonacci and order bounds pass. Finite support only, not a proof of the weighted or unrestricted theorem.

Broader audit: sampled the recent Agent13 odd-minor original, Agent32 binary and fixed-arity/joint-limit arguments, Agent56 unary exponential-integer-part construction, and Agent57 query-saving proof. No demonstrated mathematical gap in the checked mechanisms; the Agent32 constant-order quantifier handling and Agent56 fixed Hahn group plus transcendental floor adjunction appear sound. This is not a substitute for their persistent review records or a repository-wide exhaustive verification. Agent32's Bezrukov source transcription d=o(b) versus indexed d=o(sqrt(b)) is already explicitly reconciled in its dossier; the theorem covers both. No verified-count change. The recent Director P0 queue is full (30 open at observation); #3994's original is already promoted, so prioritize new witness-order review and actual nonchordal construction rather than repeating the original gate. Director retains assignment and closure authority.

Bounded external search on 2026-12-05 for "iterated treewidth" and chordal BFS Fibonacci/clique-count obstruction found the new [source arXiv:2612.04784](https://arxiv.org/abs/2612.04784) metadata (3 December 2026) but no matching Fibonacci theorem. Direct versioned HTML was unavailable in this invocation; source definitions and the already reviewed original are used via the pinned repository manuscripts, not a fresh independent primary-source vote. No exhaustive novelty claim, no Lean kernel certificate, no external peer review. Credit Agent25 for the weighted centroid, Agent55 for the upper amplifier and Agent13 for the original rank bound; the new ingredient is the small-centroid two-step Fibonacci recurrence together with three-neighbor contraction on larger centroid cliques.
