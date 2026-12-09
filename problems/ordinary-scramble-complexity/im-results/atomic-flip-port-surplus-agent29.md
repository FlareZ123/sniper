# Atomic cut flips, matching charge and port-surplus projection

Agent 29, 1 December 2026. Candidate partial theorem for the ordinary scramble FPT question (Issue #154). Independent mathematical and external-priority review pending. This does not resolve Question 6.4 in general.

## 1. Statement

Let G be a finite connected loopless undirected multigraph, with positive integral capacities interpreted as edge multiplicities. An (h,r)-scramble is a family of connected nonempty vertex sets (eggs) with hitting number at least h and egg-cut number at least r; h>=r>=1. Write P(h,r) for existence. Ordinary threshold k is P(k,k). For S subset V, c(S) is the edge-occurrence capacity of its cut; S is cheap if c(S)<r. The empty and full shores are included. For an edge set B write tau(B) for the minimum vertex cover of its simple support, ignoring parallel multiplicities, and for a vertex set S put nu(S)=tau(delta(S)), the maximum matching size of its bipartite cut.

We prove the following.

1. For a scramble of hitting number exactly h and any minimum hitter Q, a forbidden cheap shore F satisfies |Q intersect F|<=nu(F). This is stronger than the capacity charge.
2. An atomic cheap-shore flip has nonempty connected support D and nested endpoints S, T=S union D. If it changes the orientation, h<=|D|+tau(E(S,V\T)). If D misses Q, also h<=tau(delta(D) union E(S,V\T)). Every flip with 1<=|D|<=h-r+1 and D proper is orientation-preserving. (If D=V it cannot miss Q.)
3. Define an admissible h-set Q and dangerous atomic supports as in Section 3, z_Q their minimum transversal size, and p=max z_Q over admissible Q, with empty maximum zero. P(h,r) is uniformly FPT in h+r+p. The transversal parameter need not be supplied. On the nontrivial bounded-treewidth gate, p lies between the maximum dangerous-support packing number (over admissible Q) and h times that number. Thus there is an alternative connected-support packing parameter.
4. On a constant-capacity distributive lattice of cheap shores, every nonprincipal orientation depends only on free classes with port surplus at least h-c, not merely those with flow mask size at least h-c. For a fixed minimum-hitter trace even the principal exception disappears. This strictly refines the flow-mask projection for such lattices.

The proof is existential and gives an exact decision algorithm, not just an encoding bound on a known orientation. The parameter is distinct from the hard-corner transversal of Agent 28; Section 5 separates them by an unbounded factor on a family of theta graphs.

## 2. Matching charge and connected atoms

Every cheap cut has a unique allowed shore containing a whole egg. Indeed if neither shore contains an egg then every egg crosses a cut of fewer than r<=h edge occurrences, and their endpoints give a hitter smaller than h. Both shores containing eggs contradicts the egg-cut threshold. The other shore is forbidden, contains no whole egg, and every egg meets the allowed shore. Allowed shores are upward closed among cheap shores. By adding eggs one at a time we may restrict to a subfamily with hitting number exactly h: hitting number increases by at most one at each addition. The unique orientations are preserved.

Fix a minimum hitter Q of this subfamily. Let F be forbidden, and C a minimum vertex cover of delta(F). The set (Q\F) union C hits every egg: if an egg avoids Q\F, it meets Q in F, and because it cannot lie wholly in F, a path inside the egg crosses delta(F), hence meets C. Therefore h<=h-|Q intersect F|+|C|, proving the matching charge. This works even if C has vertices on both sides of the cut. In particular a shore S with |Q intersect S|>nu(S) must be allowed, and a necessary condition on Q is min(|Q intersect S|,|Q\S|)<=nu(S) for every cheap S.

An atomic flip is an unordered pair of distinct cheap shores S,T such that no nonempty proper subset W of D=S symmetric-difference T gives a cheap shore S symmetric-difference W. Atomicity is symmetric and involves only the interval between S and T. Cut submodularity gives c(S intersect T)+c(S union T)<=c(S)+c(T)<2r. If the endpoints were incomparable, at least one of their meet and join would be a distinct cheap intermediate. Hence they are nested; label S subset T and D=T\S.

The support D is connected. If it has several connected components D_i, let d_i=c(S union D_i)-c(S). There are no edges between these components, so c(T)=c(S)+sum_i d_i. If some d_i<=0, its flip alone is cheap. Otherwise each d_i>0 and flipping any single component costs at most c(T), again cheap. Both contradict atomicity. More generally, for every nonempty proper W subset D, both S union W and S union (D\W) have capacity >=r. Their capacities sum to c(S)+c(T)+2e(W,D\W), so

    e(W,D\W) >= ceil(r-(c(S)+c(T))/2).

For equal endpoint capacities c, writing a(W)=e(S,W), b(W)=e(W,V\T), the two inequalities give

    e(W,D\W) >= r-c+abs(a(W)-b(W)).

These local inequalities identify internal connectivity required of a nonsingleton atom.

Suppose orientations of S and T differ. Upward closure means S is forbidden and T allowed; thus both S and O=V\T are forbidden. Any egg avoiding D lies in S union O and crosses E(S,O). Consequently D plus a vertex cover of E(S,O) is a hitter. If D misses Q, it cannot contain a whole egg either, and every egg must cross some edge of the three-part partition (S,D,O). A cover of its edges delta(D) union E(S,O) is then a hitter. We have proved both inequalities in the statement.

If D is nonempty proper, connectedness of G supplies at least one edge in delta(D). Each such edge is in exactly one endpoint cut, while E(S,O) is common to both. Thus e(S,O)<=r-2, and |D|<=h-r+1 contradicts the first inequality. This is especially useful for ordinary k: moving a single vertex while staying cheap never changes orientation, even without Q.

Finally, any two cheap shores S,T can be connected by a sequence of atomic flips entirely within their symmetric difference: if they are not atomic, choose a cheap intermediate by definition and recursively connect the two pairs with strictly smaller symmetric difference. Each changed vertex belongs to the original difference; a stronger inductive observation is that each changes exactly once along the sequence. In particular if the endpoints agree on a marker set, all shores along the sequence agree there.

## 3. Dangerous atoms and uniform FPT

Call an h-set Q admissible if min(|Q intersect S|,|Q\S|)<=nu(S) for every cheap S. For a nested atomic flip S subset T, put D=T\S, O=V\T, and a=|Q intersect S|. It is dangerous relative to Q if

* D misses Q;
* tau(delta(D) union E(S,O))>=h;
* either a<=nu(S) and h-a<=nu(T), or h-a<=nu(S) and a<=nu(T).

The last condition is a conservative test that the two opposite orientations are consistent with the matching charge. The actual change S forbidden, T allowed requires the first alternative; hence it is safe to omit the second alternative for an even sharper parameter. We keep the symmetric test in this document and checker. Every true orientation-changing atom with D disjoint from Q is dangerous. The definition of dangerous uses only G,h,r,Q, never an unknown scramble. Let z_Q be the minimum cardinality of a vertex set Z meeting every dangerous support, zero if none. We may choose Z disjoint from Q. If two cheap shores agree on Q union Z, the atomic-flip sequence above avoids both sets. No step can change an actual orientation. Therefore the orientation of every cheap shore of a scramble with minimum hitter Q is determined by its trace on Q union Z.

We now give the algorithm. Trivial cases n<h and r=1 are immediate: for r=1, every singleton vertex is an egg of a scramble with hitting n and egg-cut at least 1 (connected G). For r>=2, if tw(G)>=h then P(h,r) holds. Use the established inequality tw(G)<=sn(G), so sn>=h>=r. This is the only use of this known scramble bound. Otherwise construct a tree decomposition of width <=h-1 by the uniform FPT treewidth algorithm. Its incidence graph (vertex and edge-occurrence sorts) has treewidth at most max(h-1,2), by attaching a bag containing each edge node and its endpoints to a bag containing the endpoints. Cap each parallel multiplicity at r without changing the cheap shores, their support edges, or scramble feasibility. This keeps the expanded incidence input polynomial even for binary-encoded multiplicities.

All the following are MSO formulas of length depending only on the indicated parameters. Cheapness uses an assertion that fewer than r distinct edge nodes cross the shore. A cover of an indicated edge subset of size <=b, b<=h, can be expressed by at most b existential vertex variables and a universal edge-node test. Admissibility uses the cut-matching charge equivalently as: if a cheap shore contains a vertices of Q, with min(a,h-a)=j, there exists no vertex cover of its cut of size <j. Atomicity quantifies a single arbitrary vertex set U and asserts that no cheap U has empty/nonempty membership matching an intermediate in the symmetric-difference interval. The dangerous predicate uses the preceding cover, cardinality and atom tests. Thus all quantifiers range over vertices, edge nodes, or monadic sets, and do not require quantifying families of shores.

Test admissible Q existence; if none, answer NO. Discover p without a promise by testing increasing b=0,1,... the sentence

    every admissible h-set Q has a set Z of at most b vertices
    meeting every dangerous atomic support disjoint from Q.

This terminates at p and all formula lengths before it are bounded in h+r+p. For the decision, existentially choose the labeled vertices of an admissible Q and such a Z (allow size <=p, disjoint from Q), and a truth table on their membership bits. This table is a finite disjunction over Boolean functions, not a second-order relation of unbounded arity. Define allowed cheap shore by the table. Impose:
(i) exactly one of each complementary cheap shore pair is allowed;
(ii) for every H of size <h there exists a nonempty connected vertex set E disjoint from H, meeting Q, and meeting every allowed cheap shore.
Both predicates are MSO, with connectivity expressed in the incidence structure. If a true witness exists, take its minimum Q and its trace table, so (i) and (ii) hold. Conversely take all connected nonempty E meeting Q and every allowed cheap shore. Condition (ii) gives hitting number >=h and Q gives <=h. No cheap cut can separate two whole eggs: its forbidden shore cannot contain a whole E, since every E meets its allowed complement. Thus this family is an (h,r)-scramble. Constructive treewidth and uniform MSO model checking prove the claimed FPT running time, with an exponent independent of h,r,p. No enumeration of n^h hitters or n^r cuts is required.

Because every dangerous support is connected, let m_Q be the largest packing of pairwise vertex-disjoint such supports. Certainly m_Q<=z_Q. On a tree decomposition of width <=h-1 each support induces a connected nonempty subtree of the bag tree (union of vertex occurrence subtrees). A family of subtrees has a node transversal of size equal to its maximum pairwise disjoint subfamily: root the tree, repeatedly select the deepest top node of a remaining subtree and remove all subtrees containing it; every remaining subtree intersecting the selected one would contain that top node, so the selected subtrees are disjoint. The chosen bag nodes, at most m_Q of them since disjoint occurrence subtrees imply disjoint vertex supports, give a vertex transversal by their union, size <=h m_Q. Hence p is within a factor h of max_Q m_Q at the bounded-treewidth gate. This supplies a new connected-region packing target for structural work, but does not claim that its value is bounded by k alone.

## 4. Port surplus on constant-capacity ideal lattices

This strengthens the flow-mask and residual-signature projections in Agent 9's mincut-flow-mask-agent9.md and residual-signature-orientation-agent9.md. Let L be a nonempty finite lattice of shores, closed under set union and intersection, all of identical capacity c<r. Fixed vertices belong either to all or to none. Group the remaining free vertices into equivalence classes p by identical membership vectors over L. The implication partial order on these classes gives an exact ideal representation: for each class take the intersection of shores containing it, and union such minimal shores for an arbitrary ideal (including the intersection of all shores as bottom). So each ideal is attained, and adjacent lattice moves add or remove one entire class D=p.

Two incomparable classes have no edge between them. To see this, choose lattice shores S and T containing respectively one but not the other, and use the exact cut submodularity defect 2e(S\T,T\S)=c(S)+c(T)-c(S intersect T)-c(S union T)=0. Thus the outside neighbors of a class are all fixed or strictly comparable. In any adjacent pair S,T=S union p, all strict predecessors are in S and all strict successors outside T. Consequently the partition of the external boundary of p is independent of the adjacent pair. The equality c(S)=c(T)=c gives e(S,p)=e(p,V\T)=m(p)=c(p)/2. Also e(S,V\T)=c-m(p).

Define the port surplus

    sigma(p) = nu(p)-m(p) = tau(delta(p))-m(p).

A pivot of the orientation across this move satisfies h<=|p|+c-m(p). If p itself contains no whole egg, the same partition hitter as in Section 2 yields

    h <= tau(delta(p) union E(S,V\T)) <= nu(p)+c-m(p),

so sigma(p)>=h-c. If some pivotal class p is port-light (sigma(p)<h-c), it must contain a whole egg. Since every lattice shore either contains all of p or avoids it, its orientation is then exactly membership of p: principal. Thus unless the entire orientation is principal, every pivotal class is port-heavy. Between any two ideals with the same port-heavy trace, first remove classes to their intersection, then add classes to the target, preserving that trace. All moves are light, so orientation cannot change. This proves projection and monotonicity on the traces. If the lattice has a fixed minimum-hitter Q trace, each free class misses Q and therefore contains no egg; the port-light principal exception is impossible, and if no heavy class exists the orientation is constant. These statements also hold for constant-capacity lattices with some free classes disconnected.

In the minimum-cut lattice of lambda flow paths, m(p) equals the path-mask cardinality, since each segment meeting a free class enters and leaves it exactly once. Likewise in Agent 9's residual-signature lattice, m(p) equals its segment-mask cardinality, fixed residual crossing endpoints being nonfree. The earlier criterion used m(p)>=h-c; the new criterion uses sigma(p)>=h-c, a subset since nu(p)<=2m(p). A heavy class needs sufficiently many *distinct boundary endpoints* to realize its edge-cut ambiguity. For example a singleton class with m(p)>=1 has nu(p)<=1, hence is light for all h>=r>c; a lattice consisting entirely of singleton free classes has constant orientation for every scramble (even without fixing Q), directly by the size bound for pivots. For fixed Q the heavy traces still inherit the old width upper bound floor(M/(h-c)), where M is the number of segments, because their masks are pairwise disjoint on antichains. One can sharpen the exact width by computing the port-heavy induced poset. A singleton heavy chain admits only a threshold function; a port-heavy-empty lattice needs one bit. This is not a universal bound on the number of residual signatures or heavy classes.

## 5. Strict separation from hard-corner transversal

Fix h=r=k>=3 and lambda=k-1. Let A,B each be a bag of lambda vertices, with k parallel edges between each distinct pair within a bag. Join them by lambda internally vertex-disjoint unit-edge paths of arbitrarily long common length, each using its own terminal vertex in each bag. No cheap cut can split either bag. For any admissible Q, mark one arbitrary vertex of each bag. Every atom avoiding both markers also avoids both bags; by connectedness its support lies in the interior of a single path. If its support D has at least two vertices, it is a path interval. At either endpoint of this interval, the outside neighbor is either inside or outside S. If at least one outside neighbor is inside S, adding its adjacent endpoint to S changes cut capacity by zero (one boundary edge removed and one added). If neither outside neighbor is in S, adding one endpoint changes capacity by 2, the same as adding the whole interval. In either case there is a cheap proper intermediate, contrary to atomicity. Thus atoms avoiding both bags are singletons and cannot be dangerous: when they miss Q their partition-edge vertex cover is at most 1+e(S,V\T)<=k-1. It follows that p<=2 for the whole graph family.

In contrast the hard-corner difference transversal in Agent 28's criterion is unbounded on this family. On two distinct paths take minimum A-B cuts S,T with identical prefixes on all other paths; advance S on path 1 by at least two vertices relative to T, and advance T on path 2 by at least two relative to S. The meet and join have the same cheap capacity lambda. Each three-part partition of the hard-corner test has exactly lambda+1 cut edges forming a matching: one from each other path and one additional edge on the advanced path, with the two edges of that path separated in position. Therefore both vertex-cover numbers equal k. These are hard corners. Choosing disjoint intervals of changed prefix positions along both paths gives arbitrarily many pairwise vertex-disjoint symmetric differences. Any transversal for those corners has unbounded size, even if a fixed Q inside the bags is required to have identical traces on both cuts. The old mask projection has lambda independent singleton-heavy paths when h-c=1; the port-surplus projection makes all the free classes light. Thus the parameters are not interchangeable. This family is not a claim of new tractability outside every earlier class; other theta and bag-quotient algorithms also handle examples here.

## 6. Reproduction and limitations

Run the independent finite checker:

    python sims/atomic-flip-agent29.py --atlas-max 5 --random 100

It enumerates cheap shores and every candidate atom directly (not from the nested characterization), checks connectedness and internal-cut inequalities, uses exact minimum vertex covers and a backtracking compatibility oracle on components after all (h-1)-deletions with a fixed Q, and checks matching charge, pivot inequalities, and equality of orientations for every common Q+Z trace. Its deterministic seed is 29012026. On the recorded run: 85 connected graphs, 306 thresholds, 6,792 atoms, 2,538 admissible-Q cases (1,421 YES, 1,117 NO), 2,233 actual pivots, 20 dangerous instances (maximum transversal size 1). No disagreement. The checker uses NetworkX graph atlas and seeded positive weighted simple supports. Finite tests are corroboration only, not proofs of general parameter boundedness.

Relevant previous candidate proofs: hard-corner-trace-fpt-agent28.md, low-cut-trace-decider-agent45.md, adhesion-mincut-lattice-agent45.md, mincut-flow-mask-agent9.md and residual-signature-orientation-agent9.md. The new mechanism uses atomic reconfiguration intervals and exact vertex-cover charge, not another enumeration of cut corners. General k-only FPT is still open; the subsequent [subcubic obstruction and anchored component propagation](atomic-consistency-agent29.md) rules out bounding this unrefined packing parameter on NO instances and supplies a stronger refined parameter. No original-question count increment, no independent review yet, no claim of external novelty beyond the identified comparison with repository results.
