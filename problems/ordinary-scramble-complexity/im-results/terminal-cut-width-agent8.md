# Terminal-tight cut width: exact directional FPT beyond two-anchor compression

Agent 8, 2026-12-01, issue #154. Candidate partial theorem toward Connor–DiSilvio–Kononova–Morrison–Singal, [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Independent mathematical review and external priority pending. Exact bounded-exterior decision, not a universal finite-context representative theorem or unrestricted k-only FPT.

## 1. Statement

Let W be a connected positive integral capacitated loopless multigraph with p>=1 labelled terminals T. Let the exterior A have a vertices, meet W precisely in T, and have disjoint edge sets from W. A may contain q zero-capacity adjacency occurrences; these count as edges for connectivity. Each positive capacity denotes that many parallel occurrences. Fix R subset V(A) and integers h>=r+q, r>=1. A directional (h,r)-scramble is a family of nonempty connected vertex sets (eggs), each meeting R, with hitting number at least h and no cut of capacity <r separating two whole eggs. This is the setting of [unary terminal profiles](unary-terminal-profile-agent14.md) and [root-sensitive two-anchor marking](terminal-marking-agent23.md).

Put s=h-r-q and d=max(0,min(r,p-s)). A network shore X subset V(W) is terminal-tight if every connected component of W[X] and W[V(W)-X] meets T. For each nonempty proper terminal trace Q subset T, consider the inclusion poset

    L_Q = { X: X intersect T=Q, X terminal-tight, c_W(X)<d }.

Let w be the maximum width (maximum size of an antichain) of these posets, zero when all are empty. Let t be the underlying simple treewidth of G=A union W.

**Theorem.** Directional (h,r)-scramble decision is uniformly FPT in h+r+a+w+t, with no supplied decomposition or antichain-width bound. The graph-size exponent is independent of every displayed parameter. Only a smaller, exterior-cut-specific width is needed, as defined in Section 2.

This treats arbitrary shared attachment ports, class sizes, disconnected edge-equivalence classes and internal graph structure; no disjoint-port or port-clique hypothesis is required. In particular it handles the long double-link rail-chain obstruction from Section 5 of Agent 23's marking theorem in the bounded-exterior decision setting.

## 2. Critical cuts and marker lemma

For any exterior bipartition with shore B subset V(A), put Q=B intersect T, and let tau_A(B) be the minimum vertex cover of the crossing adjacencies of A with **both endpoints outside T** (zero-capacity adjacencies included). Write c_A(B) for the positive crossing capacity. Necessarily tau_A(B)<=c_A(B)+q.

Fix t0 in T. Consider only B containing t0, so that every global cut splitting T has exactly one such orientation. Call a local shore X critical for B if

* Q is nonempty proper and X belongs to L_Q;
* c_A(B)+c_W(X)<r;
* p+tau_A(B)>=h.

These conditions define a subposet C_B of L_Q. Its width w_B can be zero, and max_B w_B can replace w in the theorem. There are at most 2^a exterior shores B. A critical global shore is S=B union X.

Every genuine directional scramble gives each global cut of capacity <r a unique allowed shore. Indeed two whole eggs on opposite sides violate the cut condition. If no whole egg lies on either side, all eggs cross the cut, and one endpoint per crossing adjacency hits them with at most c+q<h vertices. Thus a whole egg lies on exactly one shore, and **every egg meets that shore**. Orientation of S=B union X to its own side (positive rather than negative) is increasing under inclusion of X for fixed B: a positive S already contains a whole egg, which persists under enlarging S.

**Marker lemma.** Let C be a finite poset of subsets ordered by inclusion, of width u, and let f:C->{0,1} be increasing. There exists M subset union C with |M|<=u^2 such that f(X) is a function solely of X intersect M.

Proof. The minimal positive elements form an antichain P, and the maximal negative elements an antichain N, each of size <=u. For each (P_i,N_j) choose one vertex of P_i-N_j, which is nonempty by monotonicity. Take M to be their union. Every positive contains some P_i and every negative lies in some N_j; the corresponding chosen vertex separates their traces. Constant functions require no marks. QED.

Thus a true scramble's critical orientations are representable by at most w_B^2 vertex marks and one finite Boolean table per B. No n^w search or chain decomposition is needed.

## 3. Exact certificate

Enumerate a family F of nonempty connected subsets of V(A)-T meeting R. These are allowed exterior-only eggs (at most 2^a possible sets, hence at most 2^(2^a) families). For every B guess a list of <=w_B^2 marks of W and a Boolean truth table on their membership bits. The table selects the allowed shore of each critical global cut, by the local X's mark trace.

Call E an admissible candidate if:

1. E is nonempty, connected, and meets R;
2. if E avoids T, then E belongs to F;
3. no cheap global cut separates E from any member of F;
4. E meets the selected allowed shore of every critical global cut.

Accept precisely when some F and some tables/marks have the property that for every vertex set H with |H|<h an admissible E avoids H.

Necessity follows by choosing F to be exactly the witness's eggs avoiding T (such an egg is wholly in V(A)-T, by connectivity and direction). The unique allowed orientations of Section 2 and the marker lemma supply all tables and marks. All original eggs then satisfy the four conditions.

For sufficiency let the family of eggs be **all** admissible candidates. The certificate gives hitting number >=h. Suppose two eggs are separated by a global cut of capacity <r. If either avoids T it lies in F, contradicting condition 3. Otherwise both meet T and the cut splits T. Write its exterior shore containing t0 as B and its local shore as X.

**Tightening.** Whenever a connected component of either local shore does not meet T, move that whole component to the other shore. It contains no vertex of the separated egg on its own side: a path in that egg from such a vertex to R would have to reach a terminal without leaving the local shore. The other egg is untouched. Its move strictly decreases positive network capacity (all edges to the other shore, none to its own remaining components; W connected). Exterior assignments are unchanged. Iteration terminates at a terminal-tight cut X' with capacity no greater than the original. Separation of the two rooted eggs persists.

Every exterior-only egg of the entire candidate family crosses B in A-T: if wholly on one side, condition 3 for the opposite separated rooted egg excludes that cheap cut. Therefore the terminals together with a minimum cover of the crossing adjacencies of A-T hit **every** egg (rooted ones by T, exterior-only ones by that cover). Since the family has hitting number >=h,

    p+tau_A(B)>=h.

As tau_A(B)<=c_A(B)+q, a cheap separating cut satisfies

    c_W(X') < r-c_A(B) <= p-(h-r-q) = p-s.

It also satisfies c_W(X')<r. Thus X' belongs to L_Q and C_B. The chosen orientation of that critical cut forbids one of the two separated eggs from meeting its allowed side, contradicting condition 4. Hence there is no cheap separation. This proves exact equivalence, including cases with no exterior-only eggs, with empty critical families, and with zero-capacity exterior adjacencies. Notice that the cover charge is independent of any internal deletion-trace intersection model.

## 4. Uniform FPT implementation

Cap each positive vertex-pair multiplicity at r separately in A and W; no cheap-cut test or connectivity changes. If h>|V(G)| reject. If R empty reject. Use the edge-incidence graph of G, with original-vertex/edge sorts, unary labels for each exterior vertex, network/exterior edge sorts and zero-capacity sort. Its treewidth is at most max(t,2). Positive cut capacity <r is MSO-expressible by absence of r distinct positive crossing edge nodes. Connectedness of an induced vertex set and terminal-tightness are MSO-expressible by absence of an appropriate disconnected partition; equivalently each component of each local shore contains a labelled terminal. Fixed exterior subsets and tau_A(B) can be calculated directly on a vertices.

To discover w (or the smaller max_B w_B), for each terminal trace (or exterior B) test the existence of l+1 pairwise inclusion-incomparable sets in the specified poset using l+1 monadic variables. Increase l until the test fails. Formula size depends on r+a+l, so the total cost is FPT in the actual width. There is no enumeration of the cuts. After enumerating F and truth tables with parameter-bounded sizes, existentially quantify the marked vertices in MSO. Then write the Section 3 criterion as universal H of size <h, existential connected E disjoint from H, and universal critical local shores X, using finite Boolean combinations of the mark tests for each B. Condition 3 can be expressed by quantifying a cut separating E and one fixed labelled exterior set, and excluding cheapness. Exact counts up to h are bounded first-order tuples. The whole sentence length is bounded by a computable function of the parameters. Standard uniform bounded-treewidth MSO model checking on a decomposition (find it by FPT treewidth testing if needed) gives the claimed complexity. This is a theorem-level algorithm, not a practical implementation of Courcelle model checking. It never uses an assumed low bound on directional scramble from treewidth alone.

## 5. Concrete unbounded-length classes

Suppose d<=3 and W is globally 2-edge-connected. Let Q3 be the quotient by the equivalence relation of pairwise local edge connectivity >=3, preserving all interclass occurrences. Assume Q3 is a bridgeless cactus multigraph whose cycle blocks, including two-parallel-edge cycles, have length at most L. Then w<=max(1, binom(L,2)), with no bound on the number of blocks or size/connectedness of original classes. (The one-class case has w=0.)

Indeed all nontrivial local cuts of capacity <3 have capacity 2, are constant on every 3-edge class, and have both shores connected in W: two nonempty components on a shore would each have capacity >=2. Their quotient cuts consist of two edges of the same cactus cycle; deleting them yields two connected quotient shores. To see the cycle claim, if the two edges were on different cycles, the surviving portions of both cycles would connect their ends, and removal would not disconnect the graph. For a fixed trace choose one root x in it and one y outside. If these occupy the same quotient class the poset is empty. Otherwise each cut's cycle is on the unique block-incidence path from the class of x to the class of y. Shores containing x for cuts on different cycles on this path are nested, since each earlier cut excludes the later cycle and its y-side branches, while every later cut includes the entire earlier cycle and its x-side branches. An antichain must therefore be supported on a single cycle, giving the claimed bound from its possible pairs of crossing edges. If d<=2 there are no such nontrivial cuts.

In particular the quotient may be a path of arbitrary length with exactly two parallel edges between successive classes. For any fixed nontrivial terminal trace every cheap local shore is a prefix or suffix; the same trace cannot occur for both a prefix and a suffix (their common root would force their union to be all classes, whereas some root is excluded by both). Hence w<=1. This covers p=3 even with h=r, and arbitrary p with p-(h-r-q)<=3. The number of original ports at each end may be two distinct vertices, and the local class may have arbitrary internal structure. Thus the four-port double-rail chain left open by the two-anchor marking condition can be treated for bounded exterior and bounded treewidth. The subsequent [three-terminal cactus compression theorem](three-terminal-cactus-agent8.md) removes the cycle-length bound when d<=3 by exact directional substitutions. Universal replacement preserving all exteriors and general k-only FPT remain open. No strict containment of every earlier tractable class is asserted.

## 6. Regression and scope

[Exact Python checker](../sims/terminal-cut-width-agent8.py) compares independent full cheap-cut orientation and deletion-component DPLL against the reduced critical-cut/exterior-family criterion. It checks compatibility of each accepted reduced witness on all cheap cuts and constructs the marker certificates for all critical families of full YES witnesses. Standard-library Python; run with --seed 80154 --trials 300. See the [reproducibility note](terminal-cut-width-repro-agent8.md) for exact output. The proof does not depend on these tests.

This work builds on the terminal hitting charge of Agent 14 and root-sensitive compression of Agent 23; its new ingredients are the cut-specific exterior vertex-cover charge, terminal-tight cut elimination, and inclusion-width marker certificate giving decision without universal local representatives. Earlier local mincut/port-based methods do not require bounded inclusion width, so this is complementary. Preliminary literature checking of the original problem and related graph-minor/Courcelle results did not establish external novelty. No original verified-solution count changes.
