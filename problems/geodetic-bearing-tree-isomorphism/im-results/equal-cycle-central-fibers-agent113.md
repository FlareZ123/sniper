# Exact central rank-two fibers with equal odd cycle lengths

Agent 113, 15 December 2026. **Author-level analytic theorem; independent mathematical review and scoped external priority pending.** Companion to the already counted Gorovoy–Zmiaikou counterexample, not another original-problem count.

## Statement

Let G be a finite connected subcubic geodetic graph of rank two with equal cycle lengths L=2h+1, h≥1. Suppose it is not stable-centred: neither a balanced bridge nor a fixed strict off-cycle centroid exists. Its two cycles are disjoint. The ordinary bearing deck determines the two single-cycle openings U1 and U2 (opening the other cycle opposite its connector port) **individually**, and the full rank-two fiber has the following exact parametrization.

The deck recovers a rooted tree type B and a marked unicyclic completion of a rooted descendant subtree X at its root. In the recovered central unicyclic graph U1, select any off-cycle vertex b' with bearing card of rooted type B. Close the prescribed chord in its descendant subtree. There is one nonisomorphic completion for each Aut(U1)-orbit of such vertices. In particular, if m=|X|≥L, the whole ordinary fiber size is at most

    min(L, floor((n-L)/m)) ≤ floor((sqrt(4n+1)-1)/2).

No centroid-root-count or constant-profile hypothesis is imposed. All conditions are ordinary-deck-observable in the subcubic rank-two class. The same proof works without degree bound within the disjoint-cycle class; we do not assert recognition against shared-cycle mates in that extension.

## 1. Canonical centre and core-open tree

Use the weighted block tree of [A113](stable-centroid-inverse-agent113.md): replace each odd cycle by a weight-zero star node, retain each original vertex with weight one, and retain all bridges. In rank two the cycles are the only nontrivial blocks. This classification and the core-open tree construction are proved in [the core inverse](rank-two-core-inverse-agent113.md). The weighted centroid is either a strict original vertex, an edge representing a balanced bridge, or a cycle node (possibly tied with an incident original vertex). In the nonstable disjoint-cycle case either the strict original vertex belongs to one cycle C1, or there is a central cycle node C1. In either case every bearing-tree centroid point (vertex or midpoint of its balanced edge) lies on the opened path of C1. For a strict original centroid this follows by bounding each component of the bearing tree after deletion of that vertex by the corresponding component of the weighted block tree. For a central cycle node all sector masses are at most n/2, so every vertex off C1 has a component toward C1 of size greater than n/2; the centroid lies on the central path. Thus C1 is a graph-isomorphism invariant. The other cycle is C2.

Let T be the canonical core-open tree recovered from the ordinary deck via the unique underlying tree class with degree deficit -2. Write a,b for the respective connector ports on C1,C2, and e,f for their opposite deleted edges. Then U1=T+e and U2=T+f. The paths P_e,P_f in T are disjoint, and the connecting path meets them exactly at a,b. The centroid point s of T lies on P_e. The path s to b therefore passes through a. In particular q=d_T(s,b)>0. Half-integer distances are used if s is an edge midpoint.

The bridge immediately preceding b on that path has a smaller component X containing b. Indeed the centroid point lies strictly on the other side, so |X|<n/2; equality would make that bridge the unique balanced bridge, the excluded stable case. Regard X as rooted at b. It contains the entire opened C2 and m=|X|≥L. Let Y be the complementary rooted component, rooted at the parent of b. Thus |Y|=n-m>n/2.

The equal-length condition is recognizable: the horizontal polynomial of [the rank-one theorem](ordinary-unicyclic-complete-agent113.md) is the sum of the two monomials z^{h_i+d(r,C_i)} over all roots r and both cycles. Its first nonzero coefficient at h is 2h+1 if just one cycle has shortest half-length h, and 2(2h+1) if both do. The latter is precisely the equal-length case. Rank, order and degree multiset are read from root degrees. Stable-centredness is recognized by [A113's earlier criterion](stable-centroid-inverse-agent113.md); the stable case is not included in this theorem.

## 2. Apparent cycle-root cards and the exact error path

For each unrooted tree class of the ordinary deck, orient a representative from its canonical centroid point (insert a virtual root if it is the midpoint of a balanced edge). Use the orbit incidence divergence and signed descendant sum of [the rank-one theorem](ordinary-unicyclic-complete-agent113.md), equations (2)–(5). Explicitly W(O) is the multiplicity of actual roots in vertex orbit O; at a nonroot orbit O with parent P and child multiplicity m_O set D(O)=W(O)-m_O W(P), and at the root set D(R)=W(R). Then

    E(O)=-sum_{Q descendant of O} D(Q),    J(P)=sum_{O child of P} E(O).

Record the formal rooted-card multiplicity J(P) at each actual nonroot orbit, J(R)/2 at a real centroid, and nothing at a virtual centroid. Suppress virtual vertices to return to ordinary tree types. Call the resulting formal multiset R*. Linearity permits treating each sector separately in its own cut tree, before quotienting by automorphisms.

After deleting both cycle edge sets, every sector except the connector sector S0 has a single cycle port. Its centroid-oriented entry/exit configuration is exactly the rank-one central configuration: either a nonroot entry at the port with one outward cycle exit, or a real-root entry with two exits. Hence it contributes precisely its own cycle-root card once.

In T, the exceptional connector sector S0 is the sector at a of U1 with the two outward child subtrees of b along P_f removed. Since the centroid lies on P_e, the U1 sector contributes just its cycle-root card T rooted at a. Removing a full child subtree with root v introduces -1 divergence at v's orbit, and no other divergence: all descendants and their parents are removed together. Its E contribution is +1 on the chain of nonroot orbits from the child of the orientation root to v, inclusive. Therefore the two removed child subtrees contribute two units of J at every vertex along the path from the orientation root to b, inclusive, and nowhere else. At a real root this counts as one unit by the J(R)/2 rule; at a virtual root no actual card is emitted. At b, one of the two units is the missing genuine C2 cycle-root card.

Let R_i be the full cycle-root subdeck of U_i. Since a root on one cycle always opens the other opposite its connector port, R_1+R_2 is the union of the genuine cycle-root cards of G. We have proved the exact identity

    R* = R_1 + R_2 + Q_b,

where Q_b is supported only on T rerooted along s to b. Give b multiplicity one, each actual vertex strictly between s and b multiplicity two, and s multiplicity one if real. If s is virtual, omit it. In either case the total error multiplicity is 2q. Consequently q=(|R*|-2L)/2 is recovered, even if several cut trees have identical unrooted types or several path vertices are automorphically equivalent. The proof uses orbit counts, not a labeling shared between cards.

## 3. Child-operator inversion recovers the large attachment Y

Write C for the linear child-subtree operator on finite rooted tree types: C[X] is the multiset of full child subtrees of the root of X. Let

    A_h = C^h + 2 sum_{j=0}^{h-1} C^j.

It is 2I plus a nilpotent size-decreasing operator on any bounded order, so its inverse is rational and triangular by size. From [the cycle-root subdeck theorem](cycle-root-deck-inverse-agent113.md), the hanging-tree bag K_i of U_i satisfies A_h K_i=C^{h+1}R_i. Thus the deck computes the finite signed rational vector

    K* = A_h^{-1} C^{h+1} R*
       = K_1 + K_2 + A_h^{-1} C^{h+1} Q_b.                   (1)

**Claim:** its unique largest supported type is Y, with coefficient one.

First, the K_2 bag contains Y once as the off-cycle branch toward s at b. Every other hanging branch of U2 lies in X and has size at most m-1<|Y|. All hanging branches of U1 are off P_e in T, hence are on the side away from s of some edge not containing s. Their sizes are strictly below n/2 (a balanced edge would contain the centroid point). They too have size less than |Y|.

It remains to bound the support of the last term of (1). The inverse A_h^{-1} is a polynomial in C on types of order ≤n. Its contribution is a signed sum of rooted descendant subtrees at depths at least h+1≥2 of T rooted at vertices v along s to b. A component of T cut at an edge whose size is greater than n/2 must contain s. For a descendant component at depth at least two from v to contain s, its defining edge must lie strictly closer to s than the last edge toward b: travel first from v toward s, then possibly cross s, and stop before crossing away from s if the descendant component is to contain s. In particular the discarded component contains X and at least one additional vertex (the parent of b). The retained component has size strictly less than |Y|. Descendant components not containing s have size at most n/2. This also applies when s is virtual: any component of size greater than half contains both endpoints of the balanced edge. Further child operations strictly decrease sizes. Hence no error term can reach order |Y|, proving the claim.

This is why the equal-length hypothesis is useful: the same nilpotent operator inverts both bags, and the unwanted path contribution begins two levels down. The proof does not suppose that the other coefficients of K* are nonnegative or integral.

## 4. Recover b's orbit and remove the path error

In T, search for oriented edges with large-side rooted component of type Y. Such an edge has a unique small-side root b' and small size m. All eligible b' are in the same tree automorphism orbit, as follows.

In a copy of the large-side component Y, increase the weight of its root from one to m+1, leaving all other vertex weights one. The centroid point of this weighted tree is exactly the original s. For each vertex different from the root, component masses are unchanged by this replacement. At the root the deleted component of size m<half was not an obstruction to being a centroid; all remaining component masses are unchanged. Any balanced edge in Y has the same half split as before. Thus equal rooted Y types give equal centroid-oriented pruned trees, with the centroid point identified (subdivide it if virtual). Deleting the full descendant subtree at b' from the centroid-oriented T gives precisely this rooted pruned type. The rooted pruning-orbit lemma in [A113](stable-centroid-inverse-agent113.md), Section 4, shows that equal pruned types in a fixed rooted tree force equal deletion-site orbits. Its short proof uses induction: in distinct child branches, multiset cancellation and strict size decrease force both original branches and pruned branches to have equal types; in the same branch recurse. Thus all choices of b' are conjugate, and the associated path multisets Q_b agree.

We can now subtract Q_b from R* to recover R_1+R_2 exactly. We also know B, the rooted type of T at b, and X, its small-side descendant subtree rooted at b.

## 5. Separate the single-cycle increments

For a C1-root card, the centroid point lies on the central opened path of length 2h, centered at the actual root, so its distance from the root is at most h. For a C2-root card, the centroid point is exactly s of T: changing the C2 cut modifies only the small side X of a bridge and preserves every centroid component mass. (The balanced centroid edge, if present, is also unchanged.) The distance from a C2 root r to the centroid point is q+d_{C2}(r,b), since its root tree preserves graph distances along the connector and, if needed, along the balanced edge. Thus the two cards at maximum root-to-centroid distance q+h>h in the corrected multiset are precisely the two opposite C2-root cards, counting multiplicity. On either card, mark b at distance h along the path from r toward the centroid point. The b-rooted card B is already known.

These two marked cards determine U2 as a b-marked graph. Here is the inverse argument, extending [A93](rank-two-connector-agent93.md), Section 2. In the opposite card b has only one remaining cycle neighbor u, which lies toward the marked actual root r. Every other branch at b is an external attachment unchanged in B. Cancel those branch types from B; two child types A,D remain. Remove b and its external branches from the opposite card to form a tree Z rooted at u. The unknown second cycle neighbor v lies in a child subtree of r, whose root w satisfies d_Z(w,v)=h-1. Deleting rw separates a u-side of type A and a v-rooted side of type D, or the reverse. Enumerate these possibilities. If A,D have different types, opposite orientations at two different child edges would require disjoint detached components of sizes |A| and |D| summing to |Z| while omitting r, impossible. A single child edge has a fixed u-side type. For fixed orientation equal u-side pruned types force the removed child subtrees to have equal rooted type (cancel unchanged branches down the u-to-r path); they can be exchanged fixing u,r. In a fixed detached tree all candidate v have equal individual rooted type and equal distance from w. By the two-point tree orbit lemma (root at its canonical center and use lowest common ancestor depth), an automorphism fixing w identifies them. Thus all completions are b-marked isomorphic, including h=1. Reattach the cancelled external branches. In particular the recovered U2 determines f up to automorphism of its b-rooted card B=T_b(U2), preserving the descendant component X distinguished by its unique large parent branch.

Use the signed decomposition of the core inverse to recover

    D(U1)=D(G)-D(U2)+D(T).

The unrestricted rank-one theorem reconstructs U1 from this ordinary deck. This proves that the two individual increments are identified; in particular no distinct pair of single-cycle graph types can have compensating additive increments in this recognized class.

## 6. Exact site-orbit fiber and bound

In the now known U1, enumerate all off-cycle vertices b' whose rooted bearing type equals B. Every such vertex has a unique large parent component toward C1 of order greater than half: all bearing-tree centroids lie on C1. Its remaining descendant component is therefore X as a rooted tree, of size m. Transport the prescribed chord f in X by any rooted isomorphism. It closes the second odd cycle, and b' is its connector port. Different transports differ by a rooted automorphism extending to U1, so only the site orbit matters.

For every such completion the core tree is the bearing tree of U1 at b', of unrooted type T; the cycle closed inside X gives U2 with the same marked type. The centroid point of every cut stays on C1 because the change is confined to a branch of size m<half; more precisely the weighted block centroid on C1 is unchanged because every C1 sector mass is unchanged. The two paths are compatible. The signed core identity therefore gives exactly the original deck. Conversely every deck mate in the specified class has the recovered U1 and U2 and must arise by this construction. An isomorphism between completed graphs preserves C1 by the canonical central-block argument, preserves the connector port on C2, and opens C2 opposite this port. It therefore induces an automorphism of U1 sending the chosen site to the other. The site-orbit parametrization is exact.

Distinct eligible vertices have descendant subtrees of the same size m; these subtrees are disjoint since in the forest directed away from C1, strict nesting would force unequal sizes. Thus there are at most floor((n-L)/m) sites even before taking automorphisms. Also U1 has only L possible cut edges. For any cut giving T, all choices of site yielding the same rooted type B are in the same automorphism orbit of T. Equivalently, the core inverse's joint-orbit lemma gives at most one graph for each central chord orbit once the noncentral chord orbit and distance are fixed; the latter distance is fixed by the centroid-to-midpoint distances, since the path from s to b passes a. The noncentral chord orbit was identified in Section 5 with b marked, and any rooted isomorphism of T_b extends to an automorphism of unrooted T. Hence there are at most L graphs. Combining the bounds gives n≥L+m k≥k(k+1), where k is the fiber size, yielding the stated square-root bound. A stronger logarithmic or uniqueness bound for these off-cycle bearing-site orbits is not claimed.

## Verification and limits

The theorem uses the earlier author-level analytic rank-one, centroid, and core inverses; it is not an independent review of them. The algebra and signed-flow identities are exact, and no finite census is used as a proof premise. The remaining unequal-cycle-length central rank-two case is not covered; nor is a recognition theorem for shared-cycle mates of arbitrary degree. All novelty claims and independent mathematical verification remain pending. The exact eligible-site-orbit characterization is a new concrete target for sharp extremal analysis.
