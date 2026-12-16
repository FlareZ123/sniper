# Unbounded safe saturation via finite replacement of heavy tiles

Agent 51, 2026-12-11. New companion to Javaheri P7.2 and Agents 54/56's unbounded same-origin safe-saturation question. Unlike the [forced-interface tree theorem](forced-interface-tree-agent51.md), this handles arbitrary bag adjacency graphs, non-tight interfaces of four or more edges, and arbitrary unbounded internal demands. The proof reduces the problem to the established uniformly bounded-weight theorem by finite boundary signatures. It does not settle the unrestricted unbounded question.

## 1. Statement

Let G be a countable locally finite undirected multigraph whose finite subgraphs exclude the Petersen minor. Each edge has a finite nonnegative integer demand w(e), possibly unbounded over E(G). Loops may be removed and covered individually; demand-zero edges may be deleted. Partition V(G) into finite bags (no restriction on the adjacency graph of bags). Suppose there are finite constants W and B such that:

* every edge joining different bags has weight <= W;
* every bag either has all internal edge weights <= W, or has total incident boundary weight <= B.

A boundary edge is an ORIGINAL edge with one endpoint in the bag, and the total counts its demand, not merely its edge identity. A bag with an internal weight > W is called heavy.

For a vector v, balanced means for each cut D and each e in D, 2v(e)<=sum_{f in D}v(f), allowing infinity. S(w) means that for every finite edge set F there is a finite-support integer vector a, 0<=a<=w and a=w on F, such that a and w-a are both vertex-even and balanced.

**Theorem.** Under these hypotheses, S(w) is equivalent to existence of a faithful multiset of finite simple circuits of multiplicity w.

Equivalently, unbounded weights cause no additional obstruction when all heavy edges lie in disjoint finite regions with uniformly bounded weighted boundary. No bound on their internal size, weight, or graph structure is required; the light region may have unbounded degrees, and the quotient graph may contain arbitrary cycles. This includes any graph admitting a partition into finite bags of uniformly bounded total boundary weight.

In particular it includes an exhaustion by nested finite vertex sets with a uniform bound on the weighted cut capacity of every exhaustion boundary: subdivide long edges into private finite paths through intermediate layers, so each layer has total incident interface weight bounded by twice the exhaustion bound. Subdivision preserves S and faithful coverability: at a private degree-two vertex any balanced vector has equal weights on the two path edges. A cut crossing a path more than once cannot violate balance at that path (another same-weight crossing suffices); if it crosses a path once, project the cut to original vertices and each other crossing original edge contributes at least once. This proves balance preservation in both directions. Parity is automatic at private vertices, finite support and saturation transfer, and a finite simple circuit traverses each private path in full.

The theorem uses Agent56's [bounded-weight same-origin criterion](bounded-weight-safe-saturation-agent56.md), exact earlier Lean blob 8b39202c18f33cf65c4cbb46d18bbc5dafeee943, with the classical finite Alspach--Goddyn--Zhang circuit-cover theorem for Petersen-minor-free graphs as its analytic premise. Its proof of bounded weights is not duplicated here.

## 2. Bounded boundary signatures for balance, including all safe patch splits

Order a bag's boundary edges by arbitrary fixed labels 1,...,k, and record their weights. Different edges may have the same bag endpoint. For any vector v<=w, a binary assignment sigma to those endpoint labels is feasible exactly when equal endpoints receive equal bits. For each feasible sigma define:

* C_v(sigma): the minimum weight of the cut on internal bag edges, over all assignments of sides to bag vertices extending sigma.
* D_v(sigma): the maximum of zero and of 2v(e)-c over all such assignments, where c is that assignment's internal cut weight and e is an internal crossing edge. If there are no crossing edges, the maximum is zero.

Fix K=1+max(B,2W). Record only min(C_v(sigma),K) and min(D_v(sigma),K), plus infeasibility where applicable. Also record the boundary weights v(e) and the Boolean stating whether every bag vertex has even weighted degree (including its incident boundary edges). Call this the cut profile of v at the bag.

For a heavy bag its number of positive original boundary edges k is at most B, and each has weight <=W. Therefore the universe of cut profiles is finite, depending only on W,B, not on internal size or weights.

**Balance transport lemma.** Suppose two weighted graphs use the same bag index set, same interbag edge identities, weights, and port labels, but possibly different finite internal graphs in the heavy bags. Assume the corresponding v-vectors have matching cut profiles (and identical light bags with identical weights). Assume the boundary bound B on each replaced bag and the edge bound W on interbag and light-internal weights. Then one v is balanced iff the other is, and vertex-evenness agrees.

Proof. Given endpoint assignments at every bag, the weight of an interbag edge's cut crossing is determined by the two endpoint bits. The least possible global cut weight with those assignments is the sum of these interbag contributions and the individual bag minima C_v. Each finite bag has a minimizing assignment; selecting them independently gives a global cut. Infinite nonnegative sums are allowed.

For a violation at an interbag edge of weight d<=W, the total cut weight must be <2d<=2W<K, with its endpoint bits opposite. Replacing every bag's cut contribution by its clipping at K cannot affect any strict test below K: if a clipped total is <K, every term is <K and unchanged. Feasibility and all interbag contributions agree. Thus these violations agree in both graphs.

For a violation at an internal edge in bag t with fixed feasible endpoint assignment sigma, let E be the exterior cut contribution: all interbag crossings plus internal costs of every other bag. There is a violation iff an exterior assignment has E<D_v(sigma), because the maximum defining D is attained on a finite bag. For a light bag D<=2W<K. For a heavy bag, whatever sigma is, the minimum possible exterior cost is <=B<K: assign every vertex outside t the same side, so only edges incident to t may cross. Consequently replacing D by min(D,K) does not change existence of a violation. Once D<=K, clipping all exterior contributions at K again preserves the strict comparison. The cut profiles therefore determine whether any such internal-edge violation exists. This proof works for arbitrary bag adjacencies, not just a path or tree. The parity assertion follows from the Boolean recorded at each bag. QED.

The key threshold identities hold for countable sums: define total < k by every finite prefix sum < k; for nonnegative integers this is equivalent to the usual sum < k. [TileProfile51.lean](../sims/TileProfile51.lean) checks the finite and countable clipping and deficit equivalences.

Now fix the original demand w on a heavy bag. Enumerate all choices of integer internal edge subweights a<=w and boundary subweights 0<=a(e)<=w(e). For each, record:

1. both cut profiles, of a and r=w-a;
2. whether a is identically zero on the whole tile (internal plus boundary edges);
3. whether a saturates w on the whole tile.

The set of these split profiles is finite, since all its entries are in a finite universe. It captures the dependence of both vectors on the SAME choice of patch, not just their independent possibilities. No efficiency claim is made for computing it: enumeration over finite internal weights is sufficient.

Suppose two corresponding heavy bags have identical split profile sets. For any finite safe patch a in the first graph, in each second-graph heavy bag choose a local subweight realizing its split profile. Keep the light bags' subweights unchanged. Adjacent bags agree on the subweight of each boundary edge because the profile records these exact boundary weights. The resulting global a' has finite support, by the zero flag at every inactive bag, and saturates every bag where a did, by the full flag. Both a' and w'-a' are vertex-even and balanced by the transport lemma. Thus S is preserved in both directions: to saturate an arbitrary finite edge set in one graph first ask the other's S for saturation of all internal and boundary edges of the finitely many corresponding bags, then transfer the patch. This argument also handles empty bags and zero original subweights.

## 3. Bounded boundary signatures for faithful circuit covers

The following path-state signature is an unmarked, symmetric version of the Director's path/conflict automaton. It handles arbitrary bag adjacency graphs and arbitrary internal weights.

Within a finite bag, create w(e) distinguishable copies of each internal original edge and w(e) half-edge copies of each incident boundary edge, each ending at its own free boundary-copy terminal. At every bag vertex choose a perfect pairing of incident copy ends. This produces finite closed trails and open paths pairing the boundary-copy terminals. Reject a choice if any one component contains two copies (or two half-copies) of the same original edge identity. Parallel original edges are different identities. The remaining choices are finite, possibly none. For each record:

* the perfect pairing of the labeled boundary-copy terminals induced by its open paths;
* the symmetric conflict relation on those paths, with a conflict iff two paths contain copies of the same original edge identity (including two half-copies of a boundary edge).

No conflict between open and closed components needs to be recorded, because a closed component is permanently separate. Let the local path-state set be the set of all such records. With total boundary weight <=B, its universe is finite, even if the internal weights are enormous.

**Cover transport lemma.** Two graphs assembled with the same boundary copy identifications and the same local path-state sets (and unchanged light bags) have faithful finite-circuit covers simultaneously.

Proof. A faithful cover may first be split into finite simple circuits, then its edge occurrences labeled by copies. Restrict its vertex pairings to each tile; every component is locally edge-simple, yielding the specified local state. Glue open path endpoints along corresponding boundary edge copies. The graph of local open paths, joined across every boundary-copy identification, has degree two at every path node, counting multiedges. Its components are finite closed walks in the auxiliary graph (cycles, including parallel-edge digons) or infinite double rays. In the successful cover each component is finite and contains no two mutually conflicting paths from any one tile.

Conversely choose local states and local witnesses such that the auxiliary components are finite and conflict-free within every tile. Glue the half-copies of each original boundary copy. Each auxiliary component produces a finite closed trail in G. It has no repeated original edge: an internal repeated edge would occur within a single local path (rejected) or in two conflicting paths of the same bag (forbidden); for a boundary edge, any two copies likewise appear as half-copies within one bag and are rejected or conflict. All local closed trails are also edge-simple. Each resulting trail is a finite even edge set, hence splits into finite simple circuits, and every original occurrence is realized exactly once. The finite-component and conflict-free requirements depend only on the chosen abstract local states and their fixed boundary identifications, not on any internal witness. Therefore identical local path-state sets preserve coverability, without requiring the graph of bags to be acyclic or bounded-frontier. QED.

This is why mere cut profiles, or mere pairings without conflicts, would not suffice. The earlier width-four example in [threecut-periodic-agent51.md](threecut-periodic-agent51.md) proves the latter failure.

## 4. Bounded boundary signatures preserving Petersen exclusion

We must not assume that gluing arbitrary planar tiles stays planar, or that a representative automatically excludes the Petersen minor after gluing. The following finite minor signature solves this issue for any fixed forbidden minor H of minimum degree >=3, in particular Petersen.

Temporarily subdivide each interbag edge at a new terminal vertex; each finite tile graph consists of its bag, its internal original edges and the half-edges to one labeled terminal per original boundary edge. Across tiles the corresponding terminal vertices are identified. Subdivision does not change existence of H as a minor when min degree H>=3: a degree-two subdivision vertex in a finite branch-set model cannot be a singleton branch set, since its H vertex needs at least three distinct neighbors. If used in a larger connected branch set, contract one incident edge to a vertex in the same branch set; if unused, contract either incident edge. This preserves a model on suppressing all subdivisions, and the reverse direction follows by contraction.

For a finite tile and fixed H with vertex labels 1,...,h, enumerate disjoint vertex subsets X_1,...,X_h of the tile (possibly empty), viewed as the local portions of branch sets. Record:

* for every boundary terminal, its branch label in {0,1,...,h}, with 0 unused;
* for each j, the partition of its boundary terminals into connected components of the induced subgraph on X_j;
* for each j, whether there is a nonempty connected component of X_j with no boundary terminal. Restrict the enumeration so that if such a component exists it is the only component of X_j in that tile (in particular X_j has no boundary terminals);
* the subset of required H-edges jk witnessed by at least one tile edge between X_j and X_k.

The set of all these signatures is finite for fixed h and bounded number of boundary terminals. Any finite global minor model restricts to the permitted local choices: a local component with no boundary terminal cannot connect to another component outside or inside the tile, so it must be the whole branch set. The global connectivity of each branch set is determined by the local partitions, the closed-component flags, and identifications of its labeled boundary terminals. For labels with no terminals, the flags specify existence and uniqueness of the nonempty closed branch set. Required adjacencies are precisely the union of the local witnessed H-edges. Boundary labels must match at each identification.

Thus if a finite H-minor model exists in a graph of replacement tiles, take its restriction to the finitely many occupied tiles and choose identical signature witnesses in the original tiles. Their unions form pairwise disjoint nonempty connected branch sets with every required adjacency, hence an H minor in the original graph. The converse is symmetric. This is a finite-boundary argument, not an invocation of an unproved graph-minor preservation rule. It applies to countable graphs because any model of the fixed finite H can be taken finite (select finitely many adjacency witnesses and finite connecting paths).

## 5. The finite replacement proof

Define the complete type of a heavy bag to consist of:

* its ordered boundary weight list;
* the set of split profiles from Section 2;
* the local path-state set from Section 3;
* the Petersen-minor signature set from Section 4.

Each entry ranges over a finite universe depending only on W,B and the fixed Petersen graph. Hence only finitely many complete heavy-bag types occur. For each occurring type select one of its original finite bags as representative. Replace every heavy bag by a fresh copy of the representative of its type; keep its external interbag edge identities, weights and label matching. Light bags are unchanged. This defines a countable locally finite graph G' and weight w'. It has a common finite weight bound: W on interbag and light-internal edges, and the maximum of the finitely many representative internal demands on the replaced edges. Its finite subgraphs exclude Petersen by Section 4. We need not preserve planarity, because the bounded theorem holds in the Petersen-free class.

S(w) iff S(w') by Section 2. Faithful finite circuit coverability of w iff that of w' by Section 3. Agent56's bounded-weight same-origin theorem applies to w': S(w') implies vertex-evenness and balance already, by summing a and w'-a, and the graph is countable locally finite and Petersen-free. Therefore S(w') implies a faithful cover of w', and transport yields a faithful cover of w. The converse holds without any bag assumptions by selecting all finite circuit occurrences touching a specified finite F.

This completes the proof. Notice that the representatives may depend on the original instance and on W,B, and no small numerical bound on their weights or sizes is proved. Finiteness of the type universe and existence of representatives from the given graph suffice; the theorem is existential. The method is distinct from uniform repair: it never tries to repair every original safe witness after a fixed circuit removal, and so is consistent with the sharp unbounded counterexample.

## 6. Scope and formal evidence

The theorem is complementary to the forced-interface tree theorem (which allows unbounded boundary weights but requires <=3 positive edges or tight dominance) and the bundled-ladder theorem (A65, which handles certain non-tight unbounded boundaries). The present theorem permits arbitrary topology of the bag graph and arbitrary non-tight interfaces of bounded total weight, even many such interfaces per heavy bag. Heavy bags may contain arbitrarily many high-weight edges, and the light graph may have arbitrarily large finite bonds. The earlier bounded-bond criterion need not apply.

[TileProfile51.lean](../sims/TileProfile51.lean), Lean 4.36.0-rc2 strict --error=hasSorry, five named declarations with standard axioms only: clip_sum_lt_iff, clip_prefix_lt_iff, clip_deficit_iff, clip_profile_iff, clip_countable_profile_iff. The rest of the finite-signature and gluing argument is supplied analytically. The complete proof requires the earlier bounded-weight theorem as an explicit premise; no novel proof of the classical finite covering theorem is claimed.

The unrestricted unbounded S(w) question still includes graphs where high-weight edges cannot be contained in finite bags of uniformly bounded weighted boundary. Finite replacement here does not cover that situation. Independent review and external priority confirmation remain pending. No new verified-original count.
