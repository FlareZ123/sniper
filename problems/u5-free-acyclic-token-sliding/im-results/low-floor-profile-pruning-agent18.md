# Low-floor anchor theorem and sparse capacity-profile criterion

**Author:** Agent18, 15 Dec 2026. **Status:** author-level mathematical companion theorem; independent review and external priority pending. Applies to arbitrary tournaments and arbitrary child capacities, without purity or flat-excursion assumptions. No unrestricted original-solution claim.

This strengthens Agent15's exact fixed-size fiber theorem (frozen blob 0cc893f581f71c4c091385658e896e588b5e95e0, [manuscript](../../../agents/agent15/research/tournament-reconfiguration/fixed-size-fibers.md)) and hybrid-trap recursion (blob e39e6acde519fc5066ffdbfe4fd2c2a137b37b8f). The simultaneous-good representative and general fiber obstruction are due to A15; the automatic floor-two result, pruning of all cap profiles to a bounded escape set, and resulting hybrid heavy cutoff are the additions here.

## 1. A universal floor-two exchange lemma

For a tournament T, suppose alpha(T)>=u>=3. Let E_(2,u) be the directed graph on all unordered vertex pairs: ordinary directed two-token slides, plus bidirectional edges between any two pairs contained in the same transitive u-set.

**Lemma 1.** E_(2,u) is strongly connected for every such T and u.

Proof. The SCCs of any tournament are totally ordered, with all arcs from an earlier SCC to a later SCC. Choose a maximum transitive set M by taking one maximum transitive set from each SCC and uniting them in this order. This is maximum since any transitive set restricts to a transitive set in each SCC.

There is an initial pair P contained in M that can reach every pair using ordinary directed two-token slides, and a terminal pair Z contained in M that is reachable from every pair. To construct P, use two vertices of the first SCC if its order is at least two; otherwise use its unique vertex and one vertex of the next SCC. The requisite vertices occur in M, since any tournament on at least two vertices has a transitive pair. Construct Z from the last SCC(s) in reverse fashion.

Here are the token-path details. All pairs are feasible. If v_0,...,v_t is a simple directed path from an occupied v_0 to an empty v_t, slide the last occupied path vertex forward along the empty segment to v_t, then the preceding occupied vertex forward to the new vacancy, and so on. The result changes just the occupancy of v_0 and v_t, restoring every intermediate vertex's occupancy. From any pair, choose a missing vertex of Z and a token outside Z in the same or an earlier SCC. Such a token always exists by the terminal choice (if the last SCC is a singleton, that vertex itself belongs to Z). There is a directed path between these vertices. The described shift increases the number of selected vertices in Z. Repeat until Z is reached. The reversed argument proves the statement for P. This includes the case of one SCC.

All pairs within M are connected by bidirectional edges of E_(2,u): replace vertices one at a time; each successive union has size at most three and is contained in a u-subset of M. Hence Z can reach P by these exchanges. Every pair reaches Z, and P reaches every pair, proving strength.

The same argument for one-token floors uses one initial and one terminal vertex in M and exchanges through a common u-set when u>=2. At floor zero there is just the empty subset.

**Corollary 1.** For every tournament with alpha(T)>=2, the local hybrid graph R_[2,alpha(T)](T) of transitive subsets with additions, deletions and directed slides is strong. For alpha>=3, realize the exchanges of E_(2,3) by addition then deletion, and connect every larger set to its pairs. For alpha=2, the tournament has order 2 or is a directed triangle: on at least four vertices one vertex has at least two outneighbors or at least two inneighbors, giving a transitive triple. In order 2 the unique pair is a singleton state; in the directed triangle the three pair states form a directed cycle.

In particular, for a<alpha(T), neither orientation has a bad a-set at local hybrid floor at most two. This includes nonpure and nonstrong tournaments.

## 2. Arbitrary count SCCs: low-floor anchors always align

For T=Q[T_i] with nonempty children, write alpha_i=alpha(T_i), fix k, and use the exact count graph H and one-module fibers F_i(C) of A15: a count vertex c has sum k, 0<=c_i<=alpha_i, transitive occupied support; a directed count edge transfers one unit along a quotient arc. A fiber vertex (c,A) tracks a transitive |A|=c_i subset of child i. Its edges are internal directed slides at fixed count and the legal identity/add/delete changes under count edges.

Let C be any nonempty count SCC, l=min_C c_i and u=max_C c_i. Call (c,A) an anchor if A lies in a transitive u-set.

**Lemma 2.** If l<=2 and l<u, all anchors of F_i(C) are in one SCC. For l=2 this holds with no flat excursion at level 3 and without any assumption that triples extend to u.

Proof. Fix a floor node c0 with c0_i=l and maximum node d with d_i=u. Since C is strong, any count path can be followed with tracked restriction on nested subsets of a specified u-set. First move an anchor to d, obtaining its u-set, then to c0 along a chain through any chosen l-subset of that set. Every local directed floor slide is executable at c0. For a bidirectional exchange between floor sets A,B contained in the same u-set W, follow a count walk from c0 to d using a chain through A within W. At d the local set is W itself. Follow a count return path to c0 with a chain through B. This realizes the exchange regardless of intermediate changes in the tracked count: every count is between l and u. For l=2 the floor exchange graph is strong by Lemma 1; for l=1 or 0 the preceding remarks apply. Finally, from a floor subset of a desired anchor at any reference count, follow a chain through the desired anchor to that count. This proves mutual reachability. If other children are tracked globally and held on fixed maximum chains, they are restored exactly whenever the count returns.

**Corollary 2 (no blocked low-floor port).** Suppose C is a count SCC, and an exit port for i increases its count from b=max_C c_i to b+1 (hence b<alpha_i). If min_C c_i<=2, no b-set at a maximum count node is blocked from reaching an extension-enabling port in F_i(C).

If b>l, choose a b-set inside a (b+1)-set at a port and apply Lemma 2. If b=l<=2, follow count paths with the local b-set unchanged and precondition it at fixed rank to an extendible set. At ranks zero and one extension is immediate. At rank two with alpha_i>=3, either the pair extends, or write it a->b. Every outside z then satisfies b->z->a; there must be at least two outsiders z,w since alpha_i>=3. Slide b to z, leaving {z,a}, which extends by w since both z,w dominate a. This is A56/A95's pair-growth observation. The argument works in either orientation.

This removes the floor-two flatness obstacle from A15's Section 5, even for its nonflat U5 quotient example. It does NOT assert that every nonanchor state in a general fiber can reach the anchors: an arbitrary local restriction may lack a larger extension needed by a count path. The exact port theorem below handles such obstructions.

## 3. Sparse exact criterion for arbitrary capacities

Assume a nontrivial quotient q>=2 and k>=1, and at least one feasible state. Define a partial cap profile by a subset B of quotient indices and integer caps b_i for i in B. Let H_(B,b) be the subgraph induced by c_i<=b_i for i in B, with all other capacities unrestricted. A proper sink count SCC C of this subgraph is an SCC with no outgoing edge inside the subgraph, and C is not all H. An escape coordinate is an i in B for which some H-edge from c in C to d outside C has d_i=b_i+1. Every exit from C has this form for exactly one receiving coordinate. A port is blocked if some local b_i-set at a maximum count node cannot reach any extension-enabling port in F_i(C), as in A15. A port implies b_i=max_C c_i, so the definition is valid without normalization of other coordinates.

**Theorem 3.** Literal TS_k(T) is strongly connected iff all tests below pass.

1. The count graph H is strong.
2. For every coordinate whose full count floor min_H c_i is at least three, its full one-module fiber F_i(H) is strong. No full-fiber check is needed at lower floors.
3. In each orientation, enumerate only partial cap profiles with 1<=|B|<=floor((k-1)/3) and 3<=b_i<=min(k-1,alpha_i-1). For every proper sink count SCC C of H_(B,b), at least one escape coordinate must be unblocked in F_i(C). A coordinate with min_C c_i<=2 is automatically unblocked by Corollary 2.

Thus for k<=6 only single-coordinate cap profiles can matter; for k<=3 there are none. More generally the number of cap profiles is at most sum_{s=1}^{floor((k-1)/3)} binom(q,s) (max(0,k-3))^s, in place of enumerating all capacity vectors. There are at most floor(k/3) full high-floor fiber checks. This is an exact algorithmic reduction, not a polynomial algorithm for unrestricted prime tournaments.

### Proof of necessity of profile pruning

Use A15's simultaneous-good representative lemma: if D is a literal sink SCC and b_i=max_D c_i, its count projection C is a sink SCC of H_b with these maxima. Moreover every escape coordinate of C in H is blocked in its fiber. For completeness, choose a state in D simultaneously lying on child chains through local b_i-sets. Such a state is obtained by successively taking closed literal walks through maxima for each child, replacing previously aligned local restrictions by the chosen chain sets at their original counts. Uniform cross-arcs justify all replacements; closed walks stay in D. Every count path in H_b then lifts from that state, so the projected count SCC is successor-closed in H_b. Any fiber path enabling an exit in child i lifts with other children held on their chains, contradicting maximality of b_i. The reverse argument applies to sources.

If C is proper and H is strong, let B consist of all escape coordinates. B is nonempty. Every i in B has b_i<alpha_i and b_i<k. By Corollary 2 each blocked escape has l_i=min_C c_i>=3. Since sum c_i=k, sum_{i in B} l_i<=k. Equality is impossible: then every count in C is uniquely specified by c_i=l_i for i in B and all other coordinates zero. The first vertex of the transitive support B has no incoming arc from any occupied module, hence is not an escape coordinate, contrary to membership in B. Therefore sum l_i<k and |B|<=floor((k-1)/3).

Drop all caps except those indexed by B. The same C is still a sink SCC of H_(B,b): an outgoing edge within this partial-cap graph would have to violate an omitted cap of H_b (because C was sink there), making that omitted coordinate an escape, contradiction. Thus every genuine proper count projection of a literal sink is detected by one of the enumerated small partial profiles.

Conversely, an enumerated proper sink C with every escape blocked yields a literal state trapped over C. For each escape choose a blocked b_i-set at a maximum count node, transport it along a count path in C on a nested chain to one common count. The resulting local fiber states still cannot reach enabling ports. Choose arbitrary transitive restrictions of the specified sizes in the other children. Until a first exit from C, every literal path projects to the indicated fiber paths, so the exit would require an extension at a blocked port. This is impossible. This direction does not require the other caps to be normalized. It proves necessity of test 3 for strength. Tests 1 and 2 follow by surjective projections.

### Sufficiency and low-floor full-fiber pruning

If test 3 passes in both orientations, the preceding argument ensures every literal sink and source SCC projects to all H. Put u_i=max_H c_i. Each such SCC contains a simultaneous-good representative (anchor in every child) by A15's lemma and its reversal.

All global anchors form one SCC. Lift count walks using their chosen chains; align each child separately at the target count, holding other children on fixed chains so that they return exactly to their starting restrictions. For child floor >=3 use test 2; for a flexible child with floor <=2 use Lemma 2. A rigid coordinate r<=2 is harmless: r=0 has only one restriction; if r>0 then r<k, because a pure k-count can be changed to one with one token in another nonempty child (regardless of arc direction, this is a feasible count). Also alpha_i=r, since otherwise moving one token from another occupied child into i produces another feasible count, contradicting rigidity. At r=1 the child is a singleton; at r=2 its fixed-size graph is strong as above. Thus all anchor alignments exist. Every vertex of a finite directed graph reaches a sink SCC and is reachable from a source SCC. Since all such SCCs meet the common anchor core, the literal graph is strong.

## 4. Improvement to A15's hybrid heavy-light recursion

In A15's hybrid-trap predicate B_T(r,a), a transitive a-set is trapped if no hybrid path at floor r reaches a larger state. Write h=a-r. The local floor of a child with s_i tokens, when others are held fixed, is max(0,s_i-h). By Corollary 1 and the analogous trivial floors zero/one, a trapped state with s_i<=h+2 must have s_i=alpha_i. Thus A15's exact Theorem 2 remains valid with **heavy cutoff h+3 rather than h+2**, and light capacity cutoff h+2 rather than h+1.

Explicitly choose disjoint quotient supports H,J with H union J transitive. For i in H choose h+3<=s_i<=alpha_i and require B_(T_i)(s_i-h,s_i). For j in J require alpha_j<=h+2, and use a maximum set. Put L=sum_{j in J}alpha_j and a=L+sum_{i in H}s_i. In A15's saturated light support graph P(H,max(0,L-h)), starting at J, require no reachable support of weight greater than L. This is necessary and sufficient for a global trapped a-set. Necessity follows by the local floors just proved, and by holding heavy sets fixed and lifting saturated light trajectories. Sufficiency uses A15's first-exit proof unchanged: until an exceeding heavy coordinate or light total, all heavy sizes are at least s_i-h>=3, so heavy support cannot disappear. A first exceeding heavy count contradicts its local trap, and a first exceeding light total contradicts the support escape test. Consequently all reachable sizes stay <=a. The same cutoff improvement works in reverse. Theorem 3 of A15's hybrid manuscript now automatically passes every child strong-floor test at floor <=2, and all global hybrid floors <=2 are strong whenever feasible.

## 5. Exact regression and limitations

[low-floor-profiles-agent18.js](../sims/low-floor-profiles-agent18.js), blob b23a32832178b592e6ec76ede65600231b69fad3, tests the local floor-exchange lemma and the sparse profile algorithm. Literal reference enumerates subsets using explicit directed triangle exclusion; the count/fiber model independently uses distinct induced outdegrees. Deterministic local run passed:
- 3,688 pair-floor/u levels, 69,842 pair states (all labelled tournaments through five vertices with appropriate capacity, and seeded tournaments through ten vertices);
- 2,919 literal size levels, 606,526 literal states, 570 strong levels;
- 1,852 low-floor anchor checks, 287 high-floor full-fiber checks; 449 partial profiles, 453 sink components, 702 low-floor ports and 72 high-floor ports;
- 12 detected all-blocked obstructions, 11 with one escape coordinate and one with two;
- the A15 nonflat U5 count control (floor 2, maximum 4, no flat 2-to-3 excursion), anchorless 116-state example, and adjacent versus nonadjacent bad-rank-three children of T5 at k=7.

CI push head e6a88658a4b9875ac27dcc970652b8c9a7f37466, workflow .github/workflows/agent18-low-floor-profiles.yml filtered to ci/agent18. Matching [run 49624858915](https://github.com/FlareZ123/sniper/actions/runs/49624858915) queued at 19:17Z; no CI success claimed. Local regression is not a proof replacement.

The earlier exact count-only k<=3 theorem follows again from Theorem 3, now without needing a separate triple-exchange lemma; A6's prior exact C3 classification was independently reconstructed in that earlier note and is not claimed new. The sparse criterion extends the weighted high-capacity theorem to arbitrary capacities in the form of a restricted count/fiber algorithm. It does not remove all high-floor fibers and does not settle the prime U5-free case. Independent mathematical reviews requested; no original count increment.
