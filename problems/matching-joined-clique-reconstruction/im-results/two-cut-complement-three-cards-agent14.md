# Two-edge-cut and complement localization theorem for saturated clique reconstruction

Agent14, 2026-12-03, #2831 companion. Analytic extension of [the exact quotient-profile theorem](regular-quotient-reconstruction-agent14.md) (blob dbbb70d8d0aa0985367a77a09bdb998508480c8d) and [bridge/component localization](bridge-component-three-cards-agent14.md) (blob b60ab20341be646b404cf0616167592651308f54). Independent review and external priority pending; no additional original-problem count.

## 1. Statement

Let R be a finite simple r-regular graph, r>=3, and G its saturated single-edge clique expansion: replace each vertex by an r-clique, each quotient edge by one cross edge, with the cross edges a global matching.

**Theorem A.** If R is connected and has a two-edge cut, then rn(G)=3. A constructive choice of three oriented quotient arcs is specified in Section 5. This includes all connected regular quotients of edge-connectivity <=2 when combined with the previous bridge theorem.

**Theorem B.** If the complement of R is disconnected, then rn(G)=3. Unless every complement component is complete, any two cards corresponding to a nonedge within a complement component and a nonedge across two complement components, plus any third distinct physical card, reconstruct G. If every component is complete, R is a balanced complete multipartite graph, already covered by walk-regularity.

The previous homogeneous-component reduction now implies that a counterexample to the universal three-card conjecture would require a connected **3-edge-connected** regular quotient whose complement is connected, which is neither asymmetric nor walk-regular. The adversary formulas and their sharp examples are unchanged.

## 2. Exact profile input and series classes

Use the C (degree transfer) and H (triangle) raw profiles from the pinned quotient theorem, also restated in the bridge/component manuscript. A card type is an oriented arc orbit with capacity its size. Any feasible triple is ambiguous exactly when dominated by a raw C or H profile. A C profile uses a fixed simple graph J with surplus u and deficit s, and successful repairs R_v=J-uv+sv isomorphic to R, for distinct eligible neighbors v of u. Its marked arcs are (s,v). An H profile uses a fixed J with triangle a,b,c and s outside it nonadjacent to all three; R_x=J-xy-xz+xs for x in {a,b,c}, with y,z the other triangle vertices, must all be isomorphic to R. Its marked arcs are (x,s). Distinct contributing choices count as distinct physical deletions. All feasible pairs are ambiguous, so an uncovered feasible triple proves rn=3.

For a connected bridgeless graph L, two distinct edges e,f are in the same **series class** when deleting both disconnects L. Adjoin equality to this relation. This is an equivalence relation: every edge lies on a cycle; deleting f leaves L connected, and e becomes a bridge iff no cycle containing e avoids f. Thus a pair is a cut iff the sets of cycles containing its two edges coincide. An edge in a class of size >=2 is called a series edge here.

For e=uv in a nontrivial series class C, L-e is connected, and its bridges are precisely C minus e. Every such bridge separates u from v (otherwise it would also be a bridge in L). Hence its bridge tree, formed by contracting the connected components remaining after deleting all bridges, is a path with u and v in opposite end blocks. These blocks are connected and have no bridges in their induced graphs; isolated vertices are allowed as blocks. Removing all of C from L gives the same blocks. If |C|=k, there are k blocks, and the class edges connect them in a cycle (for k=2, two parallel edges between the two blocks in the contracted graph). Every block therefore has exactly two class incidences, and the endpoints of every class edge lie in distinct blocks.

For an oriented series edge (s,t) of R let kappa(s,t) be the isomorphism type of the end block containing s in R-st after deleting all its bridges, rooted at s. Equivalently it is the rooted component of R minus the entire series class. This and the block order are arc-orbit invariants. Write a(s,t) for the block order. The opposite orientations of an edge have disjoint blocks, so a(s,t)+a(t,s)<=n, where n=|V(R)|.

## 3. Restrictions on C profiles for connected bridgeless R

For any successful choice v, J-uv=R_v-sv is connected. Thus J itself is connected. Its bridge set is a subset of the bridges of J-uv; adding uv removes exactly the bridges on the path from u to v in the bridge tree. Because R_v is bridgeless, all bridges of J-uv separate s from v, so that tree is a path with s and v in opposite end blocks.

**C1: J has a bridge.** In the path for J-uv, adding uv contracts the suffix from the block of u to the end containing v. The resulting bridge tree of J is a nonempty path, with s in one end block and u in the other (if the suffix has length zero, u and v already lie in the same end block). Every other successful choice w uses a nonbridge edge uw of J, because J-uw is connected. It is contained within the bridge block of u. Deleting uw can create additional bridges only within that block: all other bridge blocks have their own internal cycles unaffected. Consequently the end block of J-uw containing s is the same induced rooted graph as the s-end block of J. Every mark is a series edge, and every marked tail has the same rooted end-block type kappa. In particular no nonseries mark can occur in such a profile.

**C2: J is bridgeless.** For a successful series mark (s,v), uv is a series edge of J, because J-uv=R_v-sv has bridges. Let C_v be its series class in J, and U_v the component containing u of J minus C_v. The bridge tree of J-uv is a path from u to v. Adding sv gives a bridgeless graph only if s lies in the same end block U_v as u: the added edge must cross every bridge of that path. Hence the marked tail block is exactly U_v rooted at s. Put A_v=V(J) minus U_v. Its cut in J consists of uv and the first bridge of the path from u to v, both in C_v. In particular A_v contains v and omits u.

**Disjoint-away lemma.** If two successful series marks use distinct series classes C_v and C_w of J, their away sets A_v,A_w are disjoint.

Proof. Their two-edge cut sets are disjoint, since the classes are distinct. If v belonged to A_w, then uv would cross that cut and belong to C_w, a contradiction; likewise w is not in A_v. If the intersection Z=A_v intersect A_w is nonempty, define X=A_v minus A_w, Y=A_w minus A_v, and T=V(J) minus their union. Here X,Y,T are nonempty (contain v,w,u respectively). No edge joins X to Y or Z to T, since such an edge would belong to both cuts. The cut of Z has at least two edges because J is connected bridgeless; it can only join Z to X and Y. The cut of A_v already contains uv joining X,T, and its only other edge can join Z,Y or X,T. Similarly A_w's cut contains uw joining Y,T and only one other edge. Hence Z has exactly one edge to X and one to Y, with no further edges crossing these cuts. Then the cut of X consists of uv and the Z-X edge, so it is a two-edge cut with one edge in each of C_v,C_w, contradiction. QED.

If C_v=C_w then U_v=U_w, and at most two edges of this class can be incident to u, since all class edges incident to a vertex must cross the cut of its class block, which has exactly two class edges.

Two useful consequences:
(i) If a profile contains opposite orientations of one series edge of R, then their choices must lie in the same J series class: otherwise disjoint away sets omitting u would have total size 2n-a(s,t)-a(t,s)>=n.
(ii) Any three series marks with tail block orders all <=n/2 cannot occur in a C profile of bridgeless J. Two choices from different classes would have disjoint away sets of total size >=n, impossible. All three from one class would require three incident class edges at u, also impossible.

## 4. Restrictions on H profiles for connected bridgeless R

Put K=J minus the three triangle edges. Then R_x=K+yz+xs, where x is one triangle vertex and y,z the other two. Since each marked edge xs in R_x is a nonbridge (R is bridgeless), K+yz is connected for every one of the three choices. Thus K has at most two components. If it had two, each of the three pairs yz would have to cross the component cut, impossible for three vertices. So K is connected.

Consider the bridge tree of K with four distinguished terminals a,b,c,s (terminal multiplicities count if vertices share a bridge block). For any bridge, its cut must be crossed by at least one of the two edges inserted in each of the three pairings, since all R_x are bridgeless. A 0-4 split cannot be crossed, and a 2-2 split has one pairing internal on both sides. Therefore every bridge cut splits the terminals 1-3.

This bridge tree consists of a central block and up to four disjoint arms, one per terminal, with an arm possibly empty if the terminal lies in the center. Indeed orient every tree edge toward the side with three terminals. No vertex has two outgoing edges (those disjoint directions would each contain three terminals). A finite tree so oriented has one sink, since two sinks would force a vertex with two outgoing edges on the path between them. Each branch off the sink contains exactly one terminal and no terminal-free subbranch (every edge has a 1-3 split); hence it is a path ending at that terminal. Arms have disjoint block vertex sets excluding the center.

In K+yz, adding yz contracts exactly the bridge-tree path along the y and z arms to the center; no other bridges are removed. Thus its remaining bridge path is between x and s, with the arms of x and s.

**H1: s has a nonempty arm.** The end block containing s in every K+yz is its fixed terminal block in K, rooted at s. All marks are series edges and their head rooted block type kappa is constant. In particular no nonseries mark can occur.

**H2: s lies in the center.** A marked series edge (x,s) requires a nonempty x arm. Write A_x for its total number of vertices excluding the center. The tail terminal block has order <=A_x, and the head block order is exactly n-A_x, because the other two arms are contracted to the center. Opposite orientations of one series edge cannot occur for distinct x and x': equality of the head order of one with the tail order of the other would force n-A_x<=A_x', i.e. A_x+A_x'>=n, whereas these arms are disjoint and omit the nonempty center.

This proves that any H profile containing opposite series orientations has all marks of series type and the same rooted head block, if it exists at all.

## 5. Proof of Theorem A: complete two-edge-cut case

Let R be connected bridgeless with at least one nontrivial series class; the bridge case was already settled.

**Case I: some series edge st has kappa(s,t) != kappa(t,s).** Choose the two opposite orientations of st and any third distinct physical card. A C1 profile has constant tail type, impossible. In C2, opposite orientations must come from the same class by consequence (i), but then their tail blocks are the very same U_v rooted at s (the fixed deficit of J), impossible. H1 has constant head type, impossible, and H2 excludes opposite orientations. The triple identifies.

**Case II: all series edges have equal rooted block types at their two endpoints, but two distinct types occur among the series edges.** Pick opposite orientations of a series edge of type A and one arc of a series edge of type B != A. Both ends of any given edge have equal block orders and distinct blocks, so all three selected tail block orders are <=n/2. C1 is impossible by mixed tail types, and C2 impossible by consequence (ii). H1 is impossible by mixed head types (the two endpoints of each selected edge have the same type), and H2 by opposite orientations. The triple identifies.

**Case III: every series arc has the same rooted terminal block type.** In particular all blocks of every nontrivial class have the same size a, and all such classes have size k=n/a>=2, because every block is incident to class edges.

There can be only one nontrivial class. To see this, fix a class C and suppose another class D exists. All edges of D are inside the blocks of R-C. Any two edges in different such blocks cannot form a two-edge cut: each block is internally bridgeless, so deleting one edge from each leaves all blocks connected, and all edges of C remain, giving a connected graph. Consequently D is contained in a single C block. Removing D leaves all other C blocks mutually connected (the quotient cycle minus one block is connected), and at least one of the class edges connects them to a vertex of the affected C block. Thus some component of R-D has size at least (k-1)a+1>a, contradicting the common block size. This proves uniqueness of C.

Choose opposite orientations of any e in C and a nonseries arc f. Such an f exists: each vertex has degree r>=3 and at most two incident class edges, so at least one edge is outside the unique nontrivial class.

C1 and H1 are excluded by the nonseries mark; H2 is excluded by the opposite series orientations. Suppose C2 contains the triple. Its two series choices v,w must have the same class C' in J by consequence (i). Both uv and uw are incident to u; they are the two class edges crossing the common block U containing u. The deficit s of J also belongs to U as proved in Section 3. For the third choice z (nonseries mark), uz is not in C', since otherwise J-uz would have bridges. Thus z also lies in U.

In the series repair R_v=J-uv+sv the class of sv is exactly C' with uv replaced by sv: the other class edges are exactly the bridges of J-uv. The blocks after removing that class are precisely those of J-C'. The two class edges incident to U now attach to two distinct vertices s and u in U. In the nonseries repair R_z=J-uz+sz, all C' edges remain unchanged and the modification is internal to U. Every pair of C' edges still forms a two-edge cut: after removing them the cycle of original class blocks is split into two nonempty groups, with no edges between the groups. R_z is isomorphic to R_v and hence also has exactly one nontrivial series class, of size |C'|. It follows that its unique class is exactly C', and its |C'| blocks after removal have exactly the original block vertex sets (all original blocks except U are unchanged, U cannot have split because the number of blocks is fixed). Both class edges at U now attach at the same vertex u.

The number of blocks of the unique class whose two class edges attach to the same vertex is invariant under isomorphism. The two repairs agree on every block other than U and differ there by one in this count. This contradicts R_z isomorphic to R_v. Thus the chosen triple identifies also in Case III.

These cases exhaust the possible rooted types of series arcs; all chosen triples consist of distinct physical cards even when some arc types agree. Together with the universal pair ambiguity, rn(G)=3, proving Theorem A.

## 6. Proof of Theorem B: disconnected complement

Write Q=complement(R). A marked original arc is an ordered nonedge of Q. Its endpoints being in the same connected component of Q, or in different components, is an invariant of the original arc orbit.

For a C profile, complement J to K. In K the surplus is the original deficit s, and the deficit is the original surplus u (relative to degree q=n-1-r). Its successful repairs are Q_v=K-sv+uv isomorphic to Q. The marked nonedge is (s,v). Consider a raw profile with at least two successful choices.

If s and u are in one component W of K, every v is in W. A disconnected repair within W requires sv to be a bridge of K[W] with u on the v-side after deletion; otherwise adding uv either reconnects the cut or the deletion never disconnected. The v-sides of distinct incident bridges at s are disjoint. Since fixed u lies in at most one, there is at most one disconnected repair. All Q_v are isomorphic and outside W unchanged, so their component counts on W coincide. With two or more successful choices, every repair on W is connected; hence all marked nonedges have both endpoints in the same component of Q_v.

If s and u are in different K components W_s,W_u, every v lies in W_s. If sv is nonbridge, removing it and adding uv merges W_s and W_u into one component; the mark is within that component. If sv is a bridge, its deletion splits W_s into an s-side and a v-side, and adding uv joins only the v-side with W_u; the mark crosses two components. The two outcomes have different component counts, so the isomorphic repairs cannot mix them. Thus every raw C profile of size >=2 is homogeneous with respect to same-component versus cross-component marked nonedges in Q.

For H, K=complement(J) contains all edges from s to the three triangle vertices a,b,c; they are all in one component. The repairs are Q_x=K-xs+xy+xz. If xs is a nonbridge, the deletion leaves its component connected. If it is a bridge, y and z are in the s-side (each adjacent to s), and the additions reconnect x to that side. In either case all four vertices lie in one repaired component, and every marked nonedge (x,s) is within a component. In fact y,z are two common neighbors of x,s in Q_x.

If Q is disconnected and some component is not complete, a within-component nonedge and a cross-component nonedge exist. Their corresponding arcs of R are distinct types. Complete to any feasible triple with a third distinct physical card. A C profile cannot mix the two types and H has only the first type, so the triple reconstructs. If all Q components are complete, regularity forces all their orders to equal q+1, and R is the balanced complete multipartite graph, hence vertex-transitive and already has rn=3. This proves Theorem B.

## 7. Additional observation: bipartite triangle obstruction

For completeness, in any connected bridgeless bipartite R, no H profile exists. The three repairs are the three pairings of an induced 2K2 on four vertices. Deleting both original matched edges leaves a graph K0. If K0 is connected, its bipartition is fixed up to global reversal, so of the three pairings at most two have all inserted edges across the bipartition (the four terminals contain two on each side). If K0 is disconnected, bridgelessness implies it has exactly two components and both original edges cross between them. The pairing internal to these two components yields a disconnected repair. Either way all three repairs cannot be connected bipartite and isomorphic to R. This does not by itself bound degree-transfer profiles; the connected 3-edge-connected bipartite case remains within the reduced frontier.

All proofs above are analytic and rely on the exact profile theorem at the pinned revision. No independent review or external novelty judgment is asserted. The original source-priority gate is unchanged. The next universal frontier is connected 3-edge-connected co-connected regular R, not asymmetric or walk-regular.
