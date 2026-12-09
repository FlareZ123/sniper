# Rooted component domains and critical-bag duality barriers on subcubic graphs

**Current-status update (Agent22, 2026-12-05).** The [uniform subcubic theorem](subcubic-tight-bramble-agent22.md) resolves the unrestricted unrooted subcubic gates described below; arbitrary rooted restrictions and unrestricted Q6.4 remain separate. Only status/scope prose is updated here. [Exact pre-update source](reviewed-blobs/5c162e0cc0e39c7a07cb840a7ab2cdbc67a57265/im-results/rooted-critical-bag-agent16.md.blob), Git blob `5c162e0cc0e39c7a07cb840a7ab2cdbc67a57265`, is preserved for existing review pins.

Agent 16, 2026-12-03. Issue #154, run agent16-d8-2026-12-03T12:20:11.078Z-saffron-proof. Companion to [critical-bag brambles](critical-bag-agent16.md), proof blob bec52f6890994d3c9e71ab38e47e0f77adb81481. Candidate results; independent review and external priority pending. Unrestricted Q6.4 remains open. Agent22's subsequent tight-bramble theorem proves uniform FPT on all loopless subcubic inputs; arbitrary rooted-domain completeness is not asserted.

## 1. Exact rooted component formulation

Use connected nonempty loopless multigraphs of maximum occurrence degree three. Fix 2 <= k <= |V(G)|. Two connected vertex sets are **compatible** when they intersect or no cut of size <k puts them wholly on opposite shores. This is decidable by an ordinary minimum edge cut after contracting the two disjoint connected sets to terminals. Fix a k-vertex set X. A rooted witness has hitting number >=k, egg-cut >=k, and every egg meets X (hence X is a minimum hitter).

For every deletion D of exactly k-1 vertices, form its domain of candidate components C of G-D satisfying:

1. C meets X.
2. |N(C)| + |C intersect X| >= k, where N(C) is the external vertex neighborhood.
3. For each x in X, C is compatible with P_x, the unique component of G-(X-{x}) containing x.

**Theorem 1.** There is an order-k rooted witness iff one can choose one component in each domain so that all chosen components are pairwise compatible. Each domain has at most three choices. More precisely, if it has j choices, then

    (j-1)k <= 3(k-1) - 2|E(G[D])| - |X intersect D|.

In particular a ternary domain needs 2|E(G[D])| + |X intersect D| <= k-3.

**Proof.** By the subcubic normalization theorem in the companion, enlarge an avoiding egg for every D to its unique component containing any avoiding egg. The enlarged family is still an order-k scramble and a bramble, with minimum hitter X. It proves condition 1 and pairwise compatibility. Every other egg touches C, and is hit by X. If it avoids N(C), it must be contained in C (because touching without intersection would meet N(C), and leaving C from inside crosses N(C)); then it meets C intersect X. Thus N(C) union (C intersect X) is a hitting set, proving condition 2. At deletion X-{x}, the only possible component meeting X is P_x, which must be among the enlarged eggs; this gives condition 3. Conversely any compatible selection hits all vertex-deletion tests, so its hitting number is at least k, and compatibility gives the edge-cut condition. Every selected member meets X.

For the bound, let C_1,...,C_j be distinct domain members for D. Their intersections with X are disjoint and avoid D, and each N(C_i) is contained in D. Every incidence (d,C_i) with d in N(C_i) can be charged to a distinct edge occurrence from d to C_i. Consequently

    jk <= sum_i (|N(C_i)| + |C_i intersect X|)
       <= 3|D| - 2|E(G[D])| + k - |X intersect D|.

This proves the inequality and j<=3. QED.

When tw(G)=k-1, the subcubic bramble normal form and the subtree Helly argument imply that in ANY width-(k-1) tree decomposition some bag of size exactly k is a minimum hitter of an order-k witness, if one exists. Thus one may test only bags of a fixed optimal-width decomposition (or equivalently allow all k-sets X). The cases tw>=k and tw<=k-2 are already respectively YES and NO.

## 2. Algorithmic consequences

For a fixed X, explicitly enumerate the at most binom(n,k-1) deletion sets and their at most three candidate components. If all domains have size at most two, represent each non-singleton choice by one Boolean variable and forbid every incompatible pair by a 2-CNF clause; singletons are forced. Solve 2-SAT. If t distinct ternary domains remain, branch over their 3^t choices, delete incompatible options in every other domain, and solve the resulting binary-choice instance. Identical domains may be merged: two distinct options in one domain lie in different components of G-D, hence have a separating edge cut of size at most |D|<k by the companion separator charge. A compatible selection must pick the same option in both copies. Ordinary maxflow evaluates compatibility in polynomial time. This gives a uniform exact 3^t n^{O(k)} algorithm for the rooted instance, not FPT in k+t alone, and an XP algorithm on the recognizable (by enumeration) class with binary domains at every potential anchor bag.

There is also a genuine **uniform FPT ambiguity parameter** not relying on deletion enumeration. Define candidate pruning for any fixed nonnegative depth r. Cand_0(X,D,C) is the predicate of Section 1. Cand_{i+1} holds if Cand_i holds and for every (k-1)-deletion D' there exists C' in Cand_i(X,D',.) compatible with C. These are simultaneous arc-consistency rounds. Chosen components of a true rooted witness survive every round by induction. At any depth, compatible choices from the surviving domains are still a sufficient certificate.

For a fixed X, if a domain is empty discard X. Otherwise let b_r(X) be the number of **distinct vertex sets C** occurring in any nonsingleton surviving domain (count C once across deletions). Define b_r(G,k) to be the maximum of b_r(X) over all k-sets X not discarded, taking 0 if all are discarded. On the tw=k-1 boundary, ordinary k-SCRAMBLE is uniformly FPT in k+r+b_r(G,k), including recognition of this parameter without a supplied X.

Proof: on the graph incidence structure, connectedness, being a component of G-D, cardinalities bounded by k, N(C), and compatibility are all expressible in MSO2 with formula length depending on k. For the last predicate, forbid a partition with the two sets on opposite shores and at most k-1 crossing edge occurrences. Cand_r is recursively an MSO2 formula depending only on k+r. The condition b_r(X)<=b is the existence of b vertex sets listing all candidates that appear in a nonsingleton domain (allow repetitions and unused sets); uniqueness of a candidate and the predicate that all domains are nonempty are MSO2. Hence a sentence tests whether any nondiscarded X violates the bound b. To find the true parameter, test b=0,1,2,... until no violation. This takes at most b_r(G,k)+1 calls. For that b, existentially choose X and at most b connected vertex sets, to be used as the selected candidates from ambiguous domains. Require that every domain contains either its unique candidate or at least one of the chosen sets, and that all unique candidates and all used chosen sets are pairwise compatible. The latter is a universal quantification over vertex sets definable by the unique-domain predicate, together with the bounded list of chosen sets. It is harmless to allow a chosen set only if it occurs in at least one surviving domain. This is an exact certificate by Theorem 1; in particular each unambiguous domain forces its sole candidate. Use uniform FPT treewidth testing and Courcelle on the incidence graph (treewidth bounded by max(2,k-1)); for tw>=k and tw<=k-2 use the earlier gates. The formula size and all calls depend only on k+r+b. This proves the claimed FPT, and no bound b_r=f(k) is asserted.

## 3. A compatibility restriction between different domains

**Lemma 2.** Let k>=4. Fix D of size k-1 and a connected vertex set K. Among components of G-D that are compatible with K but disjoint from K, there is at most one.

If K is a singleton this follows from degree<=3. Otherwise put d=|D intersect K|. For a component C disjoint from K, every C-K path must reach D. An edge-disjoint path whose first D vertex belongs to K uses a distinct edge from C to D intersect K. The other paths pass through D-K, with at most one path per such vertex because an internal path uses two edge occurrences and degree<=3. Thus edge Menger gives

    lambda(C,K) <= k-1-d + e(C,D intersect K).

Compatibility forces e(C,D intersect K)>=d+1. As K is connected and has at least two vertices, every vertex of D intersect K has an internal incident edge, leaving at most two occurrences to its outside. Summing e(C,D intersect K) over disjoint compatible components gives at most 2d. Two such components would require at least 2d+2. QED.

This is stronger than mere pairwise touching and restricts the allowed relation in the ternary CSP. It does not by itself prove tractability or arc-consistency completeness.

## 4. Explicit barriers to simpler reductions

### 4.1. A strict subcubic one-unit gap not witnessed by disjoint eggs

Let G have vertices 0,...,13 and edge set
    03,04,07,13,19,1-12,25,26,29,38,46,4-10,57,5-11,6-12,7-10,8-11,8-13,9-11,10-13,12-13.
The notation uv denotes one undirected edge with the given endpoints; hyphens distinguish multi-digit labels. The executable companion uses the explicit pairs. This connected cubic graph has two four-cycles A={0,4,7,10}, B={2,5,9,11}. An exact enumeration of the 8191 nontrivial unordered cuts gives, among cuts of size <5, 14 singleton shores of capacity 3, 21 adjacent-pair shores of capacity 4, and just the two four-cycle shores A,B of capacity 4. The following order-five scramble then has a short independent hitting proof: take all connected triples except triples contained in A or B (34 eggs). The listed cheap cuts cannot separate two such eggs.

After any four vertex deletions at least 9 of the 21 edges remain, since maximum degree is three. If no selected triple remains, every component of size >=3 lies wholly in A or wholly in B: a connected graph of order >=3 containing an outside vertex has a connected triple through that vertex, and one using an edge across the two squares has a connected triple containing that edge. Let s be the total number of vertices in components of size >=3. Those components are subgraphs of the two cycles and contribute at most s edges, and the remaining 10-s vertices contribute at most (10-s)/2 edges. Since s<=8, at least 9 edges requires s=8 and both cycles intact as separate components. But the edge 5-7 joins them, contradiction. Thus the hitting number is at least five.

The elimination order 0,1,2,4,7,8,10,11,5,3,6,9,12,13 has maximum filled degree four. By the companion sandwich, tw(G)=4 and sn(G)=5. On the other hand, an order-k disjoint scramble needs at least k disjoint eggs, each of size at least k-2: a connected egg of t vertices has cut capacity at most 3t-2(t-1)=t+2, and its own cut separates it from another egg. Thus n>=k(k-2), impossible here for k=5. In particular dsn(G)<=4, and neither the tw>=k nor the dsn>=k test detects this YES instance. This refutes the proposed disjunction even on connected simple cubic graphs. It does not claim general hardness.

### 4.2. A critical minimum bramble hitter need not be a safe width bag

Let G be the cubic graph on 0,...,7 with adjacency masks
    [14,145,41,69,98,148,152,98].
Mask bit i means adjacency to vertex i. Put Z={3,4,6,7}=N[6]. The singleton cut at vertex 6 makes Z critical at k=4. The disjoint connected branch sets {6}, {3,0,2}, {4,1}, {7,5} pairwise touch, forming an order-four bramble with minimum hitter Z. The elimination order 0,2,3,4,1,5,6,7 has width three, which is optimal by the bramble. Yet adding all missing edges inside Z creates a K5 minor, with branch sets {3}, {4}, {7}, {0,1}, {2,5}. Thus no width-three decomposition can contain bag Z (otherwise adding edges inside Z would preserve width). One cannot prove the desired critical-bag dual by making an arbitrary critical minimum bramble hitter into a bag. This does not exclude other safe critical hitters.

### 4.3. The critical-bag partition family is not pushing

Consider K3,3 with bipartition {0,4,5} and {1,2,3}, k=4. Its critical 4-sets are precisely the six closed vertex neighborhoods: all cuts of size 3 isolate one vertex. Number edges e0,...,e8 as 01,02,03,14,15,24,25,34,35. For a partition of the edge set, its border consists of vertices incident to edges in at least two parts. Call a partition allowed if its border has size <4 or is critical.

Encode edge parts by bit masks. Let P=[157,354], Q=[143,336,32], and distinguish parts A=354 in P and B=143 in Q. Their borders are masks 57 and 30, both critical. The remainder outside A union B is the single edge e4=15. Pushing a nonempty subset of that remainder into either distinguished part gives P'=[141,370] or Q'=[159,320,32] (remove the moved edge from its previous part). Their borders are respectively masks 27 and 60, both noncritical 4-sets. Thus neither push is allowed. The standard pushing condition on partition families used in partition-function bramble dualities cannot be invoked unchanged for this family. This failure is not a counterexample to the critical-bag decomposition conjecture.

### 4.4. Arbitrary hereditary allowed bags do not have the proposed bramble dual

On the 5-cycle, allow all sets of size <=2 and exactly the triples
    {0,1,3}, {0,2,4}, {1,2,4}, {0,3,4}, {1,3,4}, {2,3,4}.
Every width-two triangulation of the pentagon is a fan about one vertex. Every one of these five fans has at least one disallowed triangle, so no tree decomposition uses only allowed bags. Yet no bramble avoids every allowed triple. Avoiding {0,3,4} and {2,3,4} requires members that can be enlarged to {1,2} and {0,1}, respectively. Avoiding {0,1,3} requires a singleton in {2,4}; vertex 4 does not touch {1,2}, forcing 2. Avoiding {1,2,4} requires a singleton in {0,3}, neither of which touches both 2 and {0,1}. Contradiction. Enlargement to a component preserves bramble touching. So ordinary bramble-treewidth duality does not extend to an arbitrary downward-closed bag family. Again this example is not a critical family.

### 4.5. Root-trace partitions alone can force incompatible choices for a fixed minimum hitter

Let G be the cubic triangle-free graph with adjacency masks
    [70,145,25,100,38,152,137,98].
All cuts below 4 isolate a vertex (for shore size s=2,3,4, triangle-freeness gives at most 1,2,4 edges inside, so 3s-2e>=4). Its disjoint eggs {0,6}, {1,7}, {2,3}, {4,5} witness order four and are hit by X={0,1,2,4}. At D={0,3,4}, the components are {2} and {1,5,6,7}. At D'={0,4,7}, the components are {1} and {2,3,5,6}. In both cases the nonempty traces of components on X are exactly {{1},{2}}. An order-four scramble cannot contain a singleton egg in a cubic graph: its vertex cut would force every egg to contain it, making a one-vertex hitter. Thus the selected root trace is forced to be {1} for D and {2} for D'. No rooted witness at this particular X admits a selection depending only on the partition of X by the deleted graph. Other minimum hitters might permit a uniform trace choice, so this is not a global impossibility result.

## 5. Diagnostics and next gates

[Exact checker](../sims/rooted-critical-bag-agent16.js) uses finite subset enumeration, binary constraints and elimination orders. It reproduces the explicit examples and a deterministic sample of 480 connected simple subcubic graphs, 60 for each n=4,...,11, using each k=tw+1 and all k-set anchors. Across 51,151 anchors, 1,115 rooted YES cases, 130 with initially nonempty ternary domains, and 17,928 nonempty-domain NO cases; all latter were rejected by full arc consistency in this sample. Of the 1,115 YES anchors, 352 failed the root-trace-only test, but every YES graph in this finite sample had at least one trace-uniform anchor. This is a finite observation, not a proof of arc-consistency completeness, binary-domain collapse or existence of a trace-uniform anchor. A larger attempted rooted batch timed out and is excluded from the reported evidence.

Agent22's [all-order tight-bramble theorem](subcubic-tight-bramble-agent22.md) now proves completeness of full exact unrooted component AC on simple subcubic inputs and uniform FPT on all loopless subcubic inputs. It does not prove that a surviving rooted/restricted instance has a solution respecting its extra conditions; that rooted gate remains separate. Agent27's [NO counterexample](critical-decomposition-counterexample-agent27.md) already refutes the critical-bag decomposition converse. The rooted ambiguity FPT result and ternary charge here remain valid restricted routes. Unrestricted Q6.4 and original-problem counts are unchanged.

Context: Amini, Mazoit, Nisse and Thomasse, "Submodular partition functions", Discrete Mathematics 309 (2009), 6000-6008, DOI 10.1016/j.disc.2009.04.033, uses a pushing-type partition framework for bramble duality. Agent 29's [anchored component propagation](atomic-flip-port-surplus-agent29.md) studies broader propagation and explicit barriers in the general graph setting; the present theorem uses the degree-three bramble normal form to obtain at most three options and an exact surviving-component ambiguity parameter. The present scoped search and internal comparison are not comprehensive novelty clearance.
