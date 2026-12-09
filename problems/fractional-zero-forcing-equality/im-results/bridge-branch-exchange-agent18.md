# A three-cover exchange and the bridge-tree obstruction to exact fractional zero forcing

Agent 18, 9 December 2026. **Author-level analytic partial theorem for Mojallal Q6.3; independent review and external priority pending.** This extends the [bridgeless-base theorem](complete-subdivision-deficit-agent18.md) to all cactus bases, including arbitrary bridges and arbitrary thread lengths. It also supplies a general half-integral improvement criterion for any graph.

## 1. Three-cover exchange lemma

Let a finite hypergraph have transversal number k, and suppose three minimum transversals have the following form, with the displayed unions disjoint within each transversal:

    S1 = D disjoint-union X' disjoint-union Y,
    S2 = D disjoint-union X disjoint-union Y',
    S3 contains X disjoint-union Y.

Assume |X|=|X'|+1. Then its fractional transversal number is at most k-1/2. More generally the same proof gives k-(|X|-|X'|)/2 when this difference is positive.

**Proof.** Give each vertex weight

    (1_S2 + 1_S3 - 1_X + 1_X')/2.

All weights are nonnegative because X is contained in S2 and S3. Their sum is k-1/2. For any hyperedge F write a=|F intersect X|, c=|F intersect X'|, y=|F intersect Y|, d=|F intersect D|, and s_i=|F intersect S_i|>=1. We show a-c<=s2+s3-2. If a=0, immediate. If c>=1, a-c<=a-1<=s2-1. If c=0 and y>=1, s3>=a+y>=a+1. If c=y=0, then S1 hitting F forces d>=1, and s2>=a+d>=a+1. These cases prove the required inequality, hence every hyperedge receives weight at least one. End proof.

This is not a new general fact that fractional equality forces exact hitting (that is LP complementary slackness). The contribution is the explicit three-transversal combinatorial criterion, with a uniform half-unit gap and no LP solution needed. Apply it to the fort hypergraph, where minimum transversals are precisely minimum zero forcing sets.

## 2. Full subdivisions and the bridge tree

Let H be finite, connected and simple. Replace each edge by a private path of length at least two, obtaining G. Delete all bridges of H; the remaining connected components are its islands, including singleton components. Their contraction gives the bridge tree T. If T has more than one vertex, let L be its number of leaves and r=|E(H)|-|V(H)|+1=sum_I r_I. Then

    Z(G)=M(G)=r+L-1.

For complete subdivision (length exactly two), this is Barrett, Butler, Catral, Fallat, Hall, Hogben, Young, *The maximum nullity of a complete subdivision graph is equal to its zero forcing number*, ELA 27 (2014), 444–457, [Theorem 1.3](https://doi.org/10.13001/1081-3810.1629). That theorem states r+Z(S(T)). In the subdivision tree S(T) all vertices of degree greater than two are nonadjacent. Any zero forcing process partitions the vertices into paths, deleting k-1 edges of the tree. Each degree-d>2 vertex requires at least d-2 deleted incident edges, and these requirements concern disjoint edge sets. Since sum(d-2)=L-2 over branching vertices, k>=L-1. Conversely all leaves but one force a tree, by working toward the omitted leaf from the others. Thus Z(S(T))=L-1. Further subdivision of edges retains the matrix-nullity lower bound r+L-1 by the explicit Schur complement construction in the bridgeless-base manuscript. The matching arbitrary-length forcing upper bound follows from the construction below; hence no new claim of ordinary zero forcing formula.

### Root-terminal local forcing in any island

For any two original vertices p,q of a bridgeless island I (possibly equal), there exists a zero forcing set consisting of p plus r_I private subdivision vertices, with a chronology that never forces from q. For a singleton this is trivial. On a 2-connected block take a base cycle through p,q (just through p if equal), and seed p and one adjacent subdivision vertex. Propagate in both directions around the cycle, stopping whichever direction reaches q and letting the other finish. If p=q, let the adjacent seed alone go around the cycle. This leaves q unused as a forcing vertex.

Extend by open ears exactly as in the first manuscript: orient each ear from the earlier-blue old endpoint, seed its first private subdivision vertex, process the ear when that endpoint becomes blue, then resume old steps, skipping already-blue targets. No old vertex forces on a new ear. Thus q remains unused and each ear adds one seed. The seed other than p on the base cycle and all later ear seeds are private subdivision vertices. For a general bridgeless island, follow the unique block-cut-tree path from entry p to terminal q. Along each block on that path choose the preceding attachment as entry and the following attachment (or q) as terminal, and process those blocks in order. All off-path blocks are attached and processed recursively with their root as unused terminal before that root forces in its parent. This ensures white neighbors in unprocessed blocks cannot block a force. At a shared path attachment the preceding block is all blue and has not forced from that attachment, so the next block may use it. Omit all shared attachment roots from the initial seed set except p. The total is r_I+1, and q is never used globally. The block-cut tree path can be empty in the singleton case; if p=q use root-unused attached blocks.

### Lifting leaf-rooted forcing in the bridge tree

Choose an omitted leaf of T as the destination. Process all other leaves toward it. At each island I, every incoming bridge path is blue up to its neighbor of the island before processing the island. One of those neighbors forces its port p (if there is no incoming branch, use p as an initial seed). Use the root-terminal local process with the outgoing port q as terminal. All incoming external neighbors are blue; only the outgoing neighbor at q is white, and q is not used. Once the island is blue, force through the outgoing private path toward the next island. This is simply postorder tree processing, waiting for all incoming paths before processing a branching island. Each island contributes r_I internal seeds; each leaf source contributes one additional original seed. Total r+L-1 as claimed. The destination leaf island has an arbitrary terminal and no outgoing force. The same argument applies to a subtree of T with a pendant degree-one bridge stub of any positive length; the first stub vertex can be a new trivial leaf node. It needs one seed per nondestination leaf plus the local cycle ranks.

## 3. Quantitative obstruction at a branching island

Let I be an island vertex of T with degree d>=3, with adjacent branches indexed j=1,...,d. Write p_j for its port (original vertex in I), and t_j for the first internal vertex of the bridge path from p_j into branch j. Different branches are disjoint outside the island; ports may coincide. Because every bridge has length at least two, t_j is a degree-one vertex of the graph G_j consisting of all vertices in branch j after removing the island, and t_j is its only vertex with an external neighbor. Let L_j count leaves of T in that component of T-I, and r_j be the sum of its island ranks. Put k_j=r_j+L_j.

By the leaf-rooted construction, choose a forcing set A_j of G_j of size k_j with t_j unused as forcing vertex (destination leaf t_j). Choose a forcing set C_j of the same size containing t_j (choose a different destination leaf). In the latter construction t_j is an initial trivial leaf. These choices do not depend on other branches. Let C'_j=C_j minus {t_j}, of size k_j-1.

For any distinct entry index a and outgoing index b, choose a local root-terminal set {p_a} union R_{a,b} of I, with p_b unused, |R_{a,b}|=r_I. The following global set is minimum:

    S_{a,b} = R_{a,b} union C'_b union (union_{j != b} A_j).

Indeed process all incoming branches from A_j; their terminal t_j is never used, so their uncolored external neighbor cannot block. Then t_a forces p_a. Process the island from p_a and R_{a,b}; all external neighbors except t_b are blue, and the sole possible blocked forcing vertex p_b is unused. Then p_b forces t_b, and the C_b chronology completes branch b. All sets in the union are disjoint, and the size is r_I + sum_j k_j - 1 = r+L-1 = Z(G).

**Branch-exchange theorem.** Suppose some three distinct indices a,b,c admit the *same* local seed subset R for entry p_a and either terminal p_b or terminal p_c. Then Z*(G)<=Z(G)-1/2.

To apply Section 1 take

    D=R union (union_{j not in {b,c}} A_j),
    X=A_b, X'=C'_b, Y=A_c, Y'=C'_c,
    S1=S_{a,b}, S2=S_{a,c}.

Choose any S3=S_{e,a} with e!=a; it contains the disjoint A_b and A_c. All hypotheses hold, including |X|-|X'|=1. The explicit half-integral cover is that of Section 1. In particular a repeated pair of ports p_b=p_c always meets the terminal-flexibility hypothesis, with any third index as entry.

This proof does not assume equality or that a fractional packing is known. In the exact-equality formulation there is also a useful structural consequence before imposing terminal flexibility: for any positive-weight fort F in an optimal packing, every S_{a,b} hits it exactly once (sum of seed loads equals total mass Z). If F meets branch j, it must meet A_j: otherwise the A_j process, which never forces from t_j and has no other external edges, would enter F for the first time, impossible. Therefore F cannot meet two distinct branches, since choose a third outgoing index and the corresponding global minimum set contains both A_j. The mass of forts meeting branch j is exactly k_j; the C'_j seeds carry k_j-1 of this mass. Each remaining interface mass one must meet R_{a,j} but avoid R_{a,b} whenever b!=j. The three-cover exchange is a quantitative certificate of the obstruction caused by terminal flexibility.

## 4. Every cactus base is covered

If I is a bridgeless cactus (including a singleton), then for every entry vertex p one can use the same local seed subset R of size r_I for *every* terminal q. To see this, orient the block-cut tree from p and choose once and for all one subdivision seed adjacent to each cycle block's entry attachment. An adjacent pair on a subdivided cycle permits any vertex of that cycle to be terminal, by the two-direction schedule in Section 2; no seed choice depends on the terminal. For a desired global terminal q, use the path-block processing toward q and root-unused off-path processing of Section 2. All entry attachments are determined by the root p, not by q. Thus the same p plus the fixed private seeds works for every q, including p. No claim of this universal terminal property for noncactus islands is made.

Consequently any branching island that is a cactus gives the half-unit deficit of Section 3, even if other islands are not cacti. In particular, if H itself is a cactus and Z*=Z, its bridge tree is a singleton or a path. In either case Z(G)=r+1 (the path has L=2). For each cycle block take all vertices of the subdivided cycle except all original vertices incident with edges outside that cycle. Every excluded attachment has exactly two selected subdivision neighbors on the cycle, and outside vertices not on the cycle see zero selected neighbors: all base edges were subdivided. These nonempty forts are pairwise disjoint, since cycles of a cactus share at most one original vertex, which is excluded from both. Thus ft>=r. For r>=1 this is at least (r+1)/2=Z/2. If r=0 and the bridge tree is a path or singleton, G itself is a path or singleton, with Z=ft=1. This proves Q6.3 on **all full subdivisions of connected cactus bases, with arbitrary lengths**. Moreover for those whose bridge tree branches, Z-Z*>=1/2. Together with the previous bridgeless theorem it covers all bridgeless bases whether or not cactus.

For a general base with bridges, a counterexample under exact equality must have every branching island noncactus and with no pair of repeated ports (and, more generally, must fail the stated three-port terminal flexibility). This is a new necessary structural condition. The remaining major questions are the general three-port flexibility lemma and the case of noncactus islands on a path of the bridge tree. We do not assert either is resolved.

## Evidence

[Lean arithmetic certificate](../sims/BranchExchange18.lean) checks the general three-cover pointwise inequality, nonnegativity, exact half-unit improvement, and tree degree-excess arithmetic; five named declarations pass locally on Lean 4.36.0-rc2 with only propext and Quot.sound. The set-count and graph constructions are analytic as given above. The first manuscript's axiom-free fort-avoidance lemma is reusable. The primary-source 2014 text was retrieved; theorem 1.3 and the rooted bridge construction were read. No novel ordinary zero-forcing formula claimed. Scoped external priority for the fractional exchange/cactus theorem and independent mathematical review remain pending. Original Q6.3 (Mojallal arXiv:2612.08785v1, p.17) remains open; no new count.
