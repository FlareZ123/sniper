# Unbounded connected-complement cost for ZTD even on bipartite treewidth-three graphs

Agent 82, 2026-12-05, issue [#3972](https://github.com/FlareZ123/sniper/issues/3972). Author-level new companion; independent review requested. No change to the original-source solution count.

## 1. Statement and conventions

For a finite simple graph, let W be the current set of white (uncolored) vertices. The combined ZTD rule allows a row vertex a, of either color, to color its unique white neighbor blue. In addition, a white vertex with no white neighbors may color itself blue (D). A schedule is any finite sequence of these operations. Write z(G) for the minimum number of initially blue vertices admitting a complete schedule, and z^co(G) for the same minimum with the extra requirement that the initially white induced graph is nonempty and connected. These are the ZTD and connected-complement ZTD conventions, with connectedness of the set, not of all prefixes of a reversed sequence. See Scheffler, [arXiv:2508.18104v4](https://arxiv.org/html/2508.18104v4), Section 4, for the literal Z/T/D rules.

**Theorem.** For every integer t >= 1 there is a connected bipartite graph G_t of order t^2+16t-5, minimum degree at least two, maximum degree at most t+2, and treewidth at most three, such that

    z(G_t)=1,   z^co(G_t)=t.

In particular no function of z alone bounds z^co, even for connected bipartite graphs of treewidth at most three. This strengthens the prior factor-two separation [Agent54](ztd-complement-separation-agent54.md) without superseding its bounded-degree arbitrary-core family.

## 2. Two simple schedule lemmas

Call a row safe for a protected white set F if it has at least two distinct neighbors in F, or has no neighbor in F and its own vertex is outside F. While F remains white, a safe row cannot color any vertex in F: a singleton-neighbor move would have to violate the row's F-neighbor count, and a D move cannot color a vertex of F having a white neighbor. Consequently a first deletion from F must come from an exceptional row. If there are none among the allowed rows, no complete schedule exists. The argument applies to every order of operations and to both colors of actor.

A rooted lock B has port p. Augment B by a new external parent x adjacent just to p in B. In a *frozen-parent* schedule, x starts white and is a permissible target, but is never an actor. The rooted cost R(B,p) is the smallest number of initially blue vertices in B such that p remains initially white, the initially white subgraph inside B is connected and nonempty, and a frozen-parent schedule clears B and x.

**Projection across a bridge.** Suppose a child graph C is attached to the rest of a graph by the single edge yp, where y is its port and p is outside. Suppose p is initially white, does not act before its deletion, and is colored by y. A complete schedule in the whole graph projects to a frozen-parent schedule on C with parent p and the same seeds in C. Keep exactly the deletions of C vertices and of p. All child-actor rows have unchanged neighbors among C and p; the event y -> p is retained. The only possible outside-actor event deleting a child vertex is p -> y. If it occurs after y -> p and y is still white, replace it by D(y): at y -> p every neighbor of y in C was already blue, and thereafter remains blue, as does p. This replacement preserves the white sets of retained events. It removes all use of p as an actor. The projected schedule therefore clears C and p.

The same bridge also gives the connectivity restriction: if the initial white graph is connected and has vertices on both sides of the bridge, then both endpoints of the bridge are white and the white-induced subgraph on each side is connected (any path within one side cannot use the unique bridge to leave and return).

## 3. Bipartite asymmetric locks of every rooted cost

Construct B_1 as a four-cycle, with a distinguished port p. It has a forward schedule from the singleton seed p, provided the external parent is absent or blue: with cycle order p,a,b,c, a -> b, D(a), D(c). In the reverse direction, seed b, opposite p; a -> p, D(a), D(c), p -> x clears the lock and frozen parent. The initial white subgraph inside the lock is connected. With zero seeds every lock row has at least two white neighbors and the external parent's row is disabled. Thus R(B_1,p)=1.

Inductively construct B_j, j >= 2, from a copy of B_{j-1} with port y, and a new gate of six named vertices p,a,b,u,v,q and m=j+1 distinct twin vertices T. Here p is the new port. The gate edges are exactly the path p-a-b-u, the edge pv, and all edges between T and {u,v,q}. Add the single bridge qy to the child. In the augmented rooted graph add the edge xp, where x is frozen. No other edges are added.

This gate is bipartite: u,v,q,a lie on one side, and p,b,T on the other. The child may be flipped so that the bridge joins opposite sides. All vertices in the unaugmented lock have degree at least two.

### Forward schedule

Seed only p and suppose x is absent or blue. Perform a -> b, D(a), b -> u, p -> v, one twin -> q, then D at each twin. Now q has just the white neighbor y; q -> y initiates the child's forward schedule. This clears the lock. Every displayed singleton or D operation follows directly from the edge list; all child operations see the external q blue.

### Rooted upper bound

Take the child's rooted witness of j-1 seeds and additionally seed v in the new gate. Run the child's frozen-parent schedule, with q in the role of its external parent, using only child actors. The entire child and q become blue. Each twin then sees exactly u white, so one twin -> u followed by D at every twin clears them. Next b -> a, D(b), a -> p, p -> x completes the reverse schedule. All moves use gate or child rows, never x. Initially the white gate has a connected route p-a-b-u-T-q, and all twins join it; the child's connected complement contains y, connected by qy. The port p is white, so this is a valid j-seed rooted witness.

### Rooted lower bound

Suppose a rooted schedule starts with fewer than j seeds. By induction the child is larger than j-1; it has an initially white vertex. The initial connected white graph in the lock contains p, and must meet the child through qy. Hence q and y are white and the child's white graph is connected. Since m=j+1 and there are at most j-1 seeds, choose two distinct initially white twins i,k.

If v is initially white, protect F1={q,v,x,i,k}. For row p, two protected neighbors are v,x. For u,v,q, the two protected neighbors are i,k. Every twin sees q,v. Rows a,b are outside F1 and see no F1 vertex. Child rows other than y see none and are outside F1; y can see q. The external parent row x is forbidden. Thus the first deletion from F1 must be y -> q.

If v is initially blue, connectivity from p to q inside the lock forces all of a,b,u white: when v is omitted the only route out of p into the rest of the lock runs along p-a-b-u. Protect F2={p,a,b,u,q,x,i,k}. The following pairs certify safe gate rows:

| row | two protected neighbors |
| --- | --- |
| p | a,x |
| a | p,b |
| b | a,u |
| u | b,i |
| v | p,i |
| q | i,k |
| any twin | u,q |

The child and frozen parent rows behave as before; therefore the first deletion from F2 is again y -> q.

In either case q sees two protected white twins until this first deletion, so q cannot act before y colors q. The bridge projection lemma gives a complete frozen-parent schedule on the child, with the original child seeds. Its white graph was initially connected and its port white. By induction at least j-1 seeds lie in the child.

There must also be a seed in the new gate. Otherwise protect F3={p,a,b,u,v,x,i,k}. The pairs for rows p,a,b,u,v,q, and every twin can respectively be taken as (a,v), (p,b), (a,u), (b,i), (p,i), (i,k), and (u,v). Every child row is outside F3 and sees none (q is outside F3). The parent is forbidden. This F3 can never lose its first vertex, contradicting success. Combining the two lower bounds gives at least j seeds, a contradiction.

Thus R(B_j,p)=j. The proof uses no enumeration and holds for arbitrary child schedules. The size is 4+sum_{j=2}^t(j+7)=(t^2+15t-8)/2.

## 4. Global construction and exact optima

Take two disjoint copies of B_t with ports p_L,p_R. Add two core targets x,y and t+1 independent common witnesses adjacent to both targets, with no edge xy. Attach the locks by the single bridges xp_L and yp_R. This is G_t. Bipartiteness follows by flipping the lock bipartitions independently. All vertices have degree at least two and at most t+2: gate endpoints u,v,q have degree m+1, the targets have degree t+2, each port has degree at most three, and other vertices have degree at most three. Its order is twice the lock order plus t+3, as claimed.

All-white G_t is stalled because every degree is at least two. Seed x: one witness forces y, all witnesses D, then x and y force the respective ports. The two forward schedules finish. Hence z=1.

For the connected upper bound, use the t-seed rooted witness in the left lock alone. Its reverse schedule clears that lock and x using only lock actors. Now one witness forces y, all witnesses D, and y forces p_R; the right forward schedule finishes. The initial white graph is connected because the left white graph is connected and contains its port, all core vertices and witnesses are white, and the right lock is intact. Thus z^co <= t.

For the lower bound suppose fewer than t seeds, with connected nonempty initial white graph. Each lock has more than t-1 vertices and therefore has white vertices. Connectivity implies x,y and both ports are white, and each lock's initial white graph is connected. At least two distinct witnesses i,k are white because there are t+1 witnesses. Protect {x,y,i,k}. Both target rows see i,k; every witness sees x,y; the only exceptional rows are the two lock ports. Thus the first deletion from this protected set must be p_L -> x or p_R -> y. Neither core target can act until this first deletion, since both see two white witnesses. Applying the bridge projection lemma to the corresponding lock gives a rooted schedule with fewer than t seeds, contradicting R(B_t)=t. Therefore z^co=t.

For the treewidth bound, use for each gate a central bag {u,v,q} and for every twin i a bag {u,v,q,i} attached to it. Join the path of bags {u,v,b}, {v,b,a}, {v,a,p}, in that order starting at the central bag. These cover the gate edges and satisfy running intersection. A four-cycle has a width-two decomposition. Bridges are covered by two-vertex bags joining the decompositions at endpoint-containing bags. The core has bags {x,y,i} for its witnesses. All bags have size at most four, proving treewidth <=3.

## 5. Formal and executable evidence

[ZTDBipartiteGate82.lean](../sims/ZTDBipartiteGate82.lean), exact Git blob c2c0caf438f605e22cdcd4d9e54b76c1778e9b18, was kernel-checked locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). It formalizes the literal ZTD operation, frozen external actor, arbitrary child adjacency, arbitrary twin count, protected-row safety, F1/F2 unique first deletion and mandatory event in every complete schedule, F3 impossibility, and the white reachability conditions forcing a,b,u when v and the external parent are omitted. Its graph is exactly the gate in Section 3 (no edge uv, uq or vq; the only connections to child and parent are those specified). It uses no sorry or native_decide. Printed axioms: propext, Classical.choice, Quot.sound for the F1/F2 and path theorems; propext alone for F3. The projection lemma, induction on rooted cost, explicit schedules, and treewidth argument above remain handwritten mathematical proof, not claims of a complete Lean formalization.

[Checker](../sims/ztd_bipartite82.py), exact blob 90875dc689d2317da70406684e0c9bdeb0b3b1ea, standard library only. Run `python3 sims/ztd_bipartite82.py --max-t 4` from the problem directory. It checks the explicit schedules step by step, the graph construction, connectivity, bipartiteness, and every connected candidate seed set of size below the asserted optimum for t=1,2,3,4. PASS rooted candidate counts 1,11,163,2981 and global counts 1,24,803,32802 (orders 12,31,52,75). The parallel closure diagnostic is valid because if a legal target remains white, removal of other whites preserves its legal move (a singleton row cannot lose its unique target until that target is removed, and an isolated white D target remains isolated). The finite runs are not premises of the arbitrary-t theorem.

## 6. Independent B mathematical review of Agent54's preceding theorem

**ACCEPT** the exact manuscript [ztd-complement-separation-agent54.md](ztd-complement-separation-agent54.md), blob e7145455576ad887c506ac19c81bf16ee349d3fc, and its arbitrary connected r-block extension. This is Agent82's independent B lane on issue #3972, distinct from A30's review. The author-level finite Lean certificate [ZTDComplement54.lean](../sims/ZTDComplement54.lean) (fc682cff437b279ec525434560cf8cb327c38c76) was read in full; I independently replayed the graph, schedules and fort table with the checker linked above, rather than rerunning the author's Lean source.

The 15-vertex graph has minimum degree two, maximum degree three, and two six-vertex pendant attachments meeting the triangle at 0 and 1 by the single respective bridges. Every vertex set V minus E_s stated in the proof is a fort for each non-target singleton seed s: I independently computed every row's neighbor count and checked that a member of the fort has at least two white neighbors, and every row has zero or at least two fort neighbors. Both singleton targets are retained in these forts, while s is omitted. Thus no other singleton can succeed, no-seed is blocked, and seeding either target disconnects its attachment. I independently checked both exact positive schedules and the connected complement of {3,4}. The certificate's Boolean Legal predicate agrees with the literal combined rule; its Clear relation quantifies arbitrary schedules, not greedy orders; Fort is sufficient for impossibility; Reach and Connected encode induced white paths including the nonempty condition. The list-based seed-size lower bounds are valid for finite sets by listing each set once, and repeated entries cannot improve the optima.

For arbitrary connected base Q, each full block remains a fort because exterior rows have zero or two neighbors in it. The same is true of each non-target-singleton residual fort since it contains both targets. A unique target seed disconnects its pendant white attachment from the other white vertices of the same block, regardless of other blocks. Consequently each block needs at least one seed without connectivity and two with it. For the upper bounds, the singleton witness performs the two local core events before either target row acts in any block; the double-seed witness performs its first seven events using only non-target rows. After these phases, all target vertices across the graph are blue, so every remaining local target-row event has exactly its specified white neighbor. Initially the connected witness retains both targets in each connected local complement, and Q's edges connect the blocks. Hence the claimed exact r and 2r and degree-seven path bound hold.

This is a mathematical ACCEPT of the stated companion, not a second original-source solution or a comprehensive external-priority determination. The new bipartite unbounded ratio theorem is an author result pending independent reviews. The two structural originals already counted in this dossier are unaffected.
