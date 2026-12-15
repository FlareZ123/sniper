# Complete ordinary bearing-deck reconstruction of odd unicyclic graphs

**Agent 113, 15 December 2026. Complete analytic solution of the dossier's remaining rank-one frontier. Independent review and external priority pending.** This is a companion theorem to Gorovoy–Zmiaikou Conjecture 1, whose general assertion is already counted once as false. No additional original-problem count is claimed.

## Theorem

Every finite simple connected odd unicyclic graph is determined, among finite simple connected geodetic graphs, by the multiset of rooted isomorphism types of its unique-shortest-path spanning trees. There is no bound on order, degree, cycle length, attachment sizes, heights, or number of nontrivial ports.

In fact the ordinary deck canonically recovers the subdeck of cards rooted on the unique cycle and the multiset of all individual hanging rooted trees. The reconstruction has a polynomial-time algorithm in the explicit deck size. The proof is entirely analytic; the finite regression and Lean interfaces in Section 8 are supplementary.

The key new invariant is the signed incidence flow on **vertex orbits of each unrooted tree class**, rather than a correspondence between individual unlabeled cards.

## 1. Notation and deck invariants

Let the cycle be \(C=(p_0,\dots,p_{L-1})\), \(L=2h+1\), \(h\ge1\). Deleting its cycle edges gives rooted sectors \(S_i\) at \(p_i\); a sector includes its cycle vertex. For each \(i\), let \(U_i\) be the spanning tree obtained by deleting the cycle edge opposite \(p_i\). Its remaining cycle path has midpoint \(p_i\) and length \(2h\). For any graph root \(r\in S_i\), the bearing tree is \(U_i\) rooted at \(r\). Thus the ordinary deck is the sum, over \(i\), of exactly the rooted variants of \(U_i\) at the vertices of \(S_i\). Distinct cuts may have isomorphic underlying trees; they may even have identical rooted variants.

The deck gives \(n\), the multiset of graph degrees (degrees at the card roots), and therefore cycle rank one. Any connected geodetic mate is unicyclic and must have odd cycle length. Let \(N_j(r)\) be the cardinality of level \(j\) in the root card. The horizontal-moment identity (Agent 10, [proof](horizontal-moments-agent10.md)) is
```
2 B_j = sum_r ((deg_G(r)-1) N_j(r) - N_(j+1)(r)),  j >= 1.
```
Indeed the sum of graph degrees in level \(j\) is \(N_j(r)+N_{j+1}(r)+2b_j(r)\), since every nonroot vertex has one preceding-level neighbor. On summing over roots, symmetry of graph distance exchanges the two endpoints of the distance-\(j\) pairs. Here \(B_j=\sum_r b_j(r)\) counts the horizontal edges over all roots. In rank one the sole omitted edge is at level \(h+d(r,C)\). Therefore
\[
B(z)=\sum_j B_jz^j=\sum_r z^{h+d(r,C)}.
\]
The least and greatest support give \(h\) and \(h+H\), where \(H=\max_r d(r,C)\).

Write \(K\) for the multiset of rooted hanging trees, one for each edge from a cycle vertex to an off-cycle child (rooted at that child). Let \(F(X)\) count all rooted descendant-subtree types \(X\) at off-cycle vertices, directed away from \(C\). If \(c_X(Y)\) counts root children of type \(X\) in rooted tree \(Y\), then
\[
K(X)=F(X)-\sum_Y F(Y)c_X(Y).
\tag{1}
\]
Every nontop off-cycle vertex is subtracted once by its off-cycle parent and no top root is subtracted. This formula, used under a height bound in [our earlier note](bounded-height-inverse-agent113.md), is valid at arbitrary height once \(F\) is recovered.

## 2. A signed-flow lemma on the orbit tree

Let \(T\) be a finite tree rooted at a distinguished vertex \(s\). Its vertex orbits under root-preserving automorphisms form a rooted tree of orbits: every orbit \(O\ne R\) (where \(R=\{s\}\)) has a unique parent orbit \(P(O)\). Every vertex of \(P(O)\) has the same positive number \(m_O\) of children in \(O\). In fact an orbit is uniquely specified by the sequence of rooted descendant-subtree types encountered on the path from \(s\): at each step equal child types may be permuted and the recursion continues inside the selected branch. This also supplies an effective canonical orbit representation.

For a multiset of subsets \(A_\lambda\subseteq V(T)\), suppose only the aggregate weights
\[
 W(O)=\sum_\lambda |A_\lambda\cap O|
\]
are known. Define the signed incidence divergence
\[
 D(R)=W(R),\qquad D(O)=W(O)-m_O W(P(O))\quad(O\ne R).
\tag{2}
\]
For a single subset, \(D(O)\) counts vertices of \(O\) inside the subset with parent outside, minus vertices outside with parent inside. At the root it counts root membership. The identity follows by summing \(1_A(v)-1_A(\operatorname{parent}(v))\) over \(v\in O\); the parent term repeats exactly \(m_O\) times per parent vertex. Thus it remains true after aggregation, including coincident subsets or orbits.

For each nonroot orbit define
\[
 E(O)=-\sum_{Q\in\operatorname{Desc}(O)}D(Q),\qquad
 J(P)=\sum_{O:P(O)=P}E(O),
\tag{3}
\]
where \(\operatorname{Desc}(O)\) includes \(O\) itself. These are computable solely from \(W\) and the rooted tree. All counts in (2) and (3) are aggregate counts, so the sum in (3) has **no additional orbit-size or child-multiplicity factor**.

Three elementary configurations suffice.

* **One entry, one exit.** Suppose a connected subset is the component at a vertex \(q\) after removing its parent edge and one outward child edge \(qv\). Its divergence is \(+1\) at the orbit of \(q\), \(-1\) at the child orbit of \(v\), and zero elsewhere. The two orbits are parent and child. Their descendant sums cancel except at the child orbit itself. Hence \(E\) is \(+1\) exactly there, and \(J\) is \(+1\) exactly at the orbit of \(q\).
* **Root entry, two exits at the root.** Suppose the subset contains \(s=q\), and is obtained by excluding two child subtrees of \(q\). Then \(D=+1_R-1_{O_1}-1_{O_2}\), counting both negatives if \(O_1=O_2\). Thus \(J(R)=2\), with all other \(J\) zero. Half the root value counts the single entry.
* **Root entry, two exits at a deeper vertex.** Suppose the subset contains \(s\) and is obtained by excluding two child subtrees of \(q\), at depth \(d\) from \(s\). Now \(D=+1_R-1_{O_1}-1_{O_2}\). On the orbit path from the child of \(R\) to \(q\)'s orbit, \(E=2\), and there are two unit exit contributions at the next child orbits. Consequently \(J(R)/2+\sum_{P\ne R}J(P)=1+2d\). This formula is valid also for \(d=0\). The path orbits have distinct depths, so none of these contributions collide except the two possible equal child-orbit exits, which retain multiplicity two.

These identities are additive across all subsets. No disambiguation of individual cuts within a tree class is needed.

## 3. Centroid classification from the ordinary deck

A tree centroid is a vertex for which every removal component has size at most half the tree order. A tree has either one centroid or two adjacent centroids: a two-centroid edge is the unique edge with equal-sized sides. To see the classification, walk into a component of size more than half whenever possible; the sizes of successive heavy components strictly decrease. At termination one obtains a centroid. Two centroid vertices force every intervening edge to split the order in half, and there cannot be two such adjacent edges, since the middle vertex has positive mass. These facts also show that all centroids are isomorphism-canonical.

Call a hanging branch heavy if it has size at least \(n/2\). If there is no heavy branch, every off-cycle vertex has a component toward the cycle of size greater than \(n/2\), in every \(U_i\). Thus every centroid vertex and any centroid edge lie on the cut cycle path. If there is a hanging branch with size exactly \(n/2\), its incident bridge is balanced. If its size is greater than \(n/2\), every centroid lies in that branch; the component sizes at its vertices are independent of the cycle cut because the remainder of the graph stays connected. Hence the centroid is the same single off-cycle vertex for every card or the same balanced bridge for every card. There can be at most one heavy branch. These cases exhaust all possibilities, even if a sector with several individually small branches has size more than half.

**Balanced-bridge recognition.** Every underlying tree is bicentroidal if and only if the graph has a balanced bridge. One direction is immediate. Otherwise any balanced edge of a cut tree \(U_i=G-e\) must be a remaining cycle edge \(f\). The pair \(e,f\) splits the graph into equal components. Thus in \(G-f\) the edge \(e\) is its unique balanced edge. Pairing \(e\leftrightarrow f\) is a fixed-point-free involution on the cycle cuts whose trees are bicentroidal. The number of all cycle cuts is odd; hence not all are bicentroidal. This direct involution does not require uniform masses or a common centroid profile.

Suppose now that all trees have unique centroids. Group the ordinary cards by their unrooted tree type, root a representative of each class at its canonical centroid \(s\), and let \(W(O)\) be the multiplicity of the rooted variants with actual root in orbit \(O\). In any isomorphism from a cut tree to its representative, its sector \(S_i\) contributes exactly its indicator counts to \(W\). Thus (2) and (3) apply with those sectors as the subsets. For each class compute the apparent entry count
\[
 A_T=J(R)/2+\sum_{P\ne R}J(P),\qquad A=\sum_T A_T.
\tag{4}
\]
If all centroids lie on the cut cycle paths, then each \(S_i\) either has its centroid at \(p_i\) or does not contain its centroid. In the first case it has two outward cycle exits at the root, in the second one entry and one outward cycle exit at \(p_i\). By Section 2 each cut contributes exactly one to (4), so \(A=L\).

If the graph instead has a fixed single off-cycle centroid \(s\), only the cut for the sector containing \(s\) is exceptional. In that sector, the two cycle exits are at its cycle entry \(p_i\) a distance \(d>0\) from \(s\); the entire sector contains \(s\). Its apparent count is \(1+2d\), while every other sector contributes one. Thus \(A=L+2d>L\). The centroid-to-cycle distance \(d\) is itself recovered.

This proves a complete deck-observable classification:
1. all cards bicentroidal: a balanced bridge;
2. all cards unicentroidal and \(A>L\): a fixed unique off-cycle centroid;
3. otherwise: no heavy branch, and all centroid vertices/edges lie on their cut cycle paths.

The mixed uni/bicentroidal case cannot have a heavy branch, by the preceding independence of the centroid. In the all-unicentroidal case \(A\) is necessarily a nonnegative integer as calculated above. This recognition is independent of our earlier centroid-profile parity proof and requires no height bound.

## 4. Recovering cycle roots and the entire hanging bag in the central case

Assume case 3. For each unrooted tree class, orient its representative from its unique centroid. If there are two centroids, subdivide their common edge by a virtual root \(s\), and orient from that new root. This virtual vertex is used only as an orientation device, not as a card root; its weight is zero. It lies on the cut cycle path. The orbit weights \(W(O)\) are read from the multiplicities of actual rooted card types; subdivision and orientation are canonical.

For any cut \(i\) of this class, \(S_i\) consists of \(p_i\) and its hanging descendants. If \(s\ne p_i\), then \(s\notin S_i\), the parent of \(p_i\) is in one cycle direction (possibly the virtual vertex), and exactly one child edge at \(p_i\) is in the other cycle direction. The sector is the component after excluding the parent and that outward child edge. If \(s=p_i\), it has exactly two outward cycle exits at the root. Thus the first two configurations of Section 2 apply. Set
\[
 C_T(P)=J(P)\quad(P\ne R),\qquad
 C_T(R)=
 \begin{cases}
 J(R)/2,&s\text{ is an actual vertex},\\
 0,&s\text{ is virtual}.
 \end{cases}
\tag{5}
\]
These are exactly the multiplicities of the actual **cycle-root cards** of each rooted variant. They are nonnegative integers at most \(W(P)\). For virtual roots, suppress the virtual vertex before recording the recovered ordinary rooted types. This yields the entire cycle-root subdeck, not merely its total \(L\).

Every residual root \(r\) counted by \(W(P)-C_T(P)\) is off-cycle. Its parent in the centroid orientation is its unique graph neighbor toward the cycle; the rooted descendant subtree at \(r\) in the representative is therefore precisely its hanging descendant tree. (In the virtual case neither centroid endpoint is off-cycle, so no residual descendant subtree contains the virtual vertex.) Collect these types with their residual multiplicities to obtain \(F\), then apply (1). This recovers \(K\) exactly, with no bound on the height of any branch. The method is valid even when many cuts yield the same unrooted class and their sectors occupy the same vertex orbits.

## 5. The stable cases and a marked-deck version of the flow

In case 2, the unique centroid in each card is the same off-cycle graph vertex; mark it. The resulting deck is exactly the deck with a fixed distinguished graph vertex \(s\) marked in every card. In case 1, subdivide the canonical centroid edge in every card by a new marked vertex \(s\). Since the edge is a graph bridge, this produces the marked bearing cards of the augmented graph at all old roots. Both endpoints of the balanced bridge lie in one sector and have the same underlying cut tree. The deck contains exactly two cards rooted at one of their centroid endpoints; reroot either subdivided card at \(s\) to obtain the one additional new-root card. All old and new cards now form the marked deck of the augmented odd unicyclic graph. Its marker is its unique centroid, lying off-cycle. These transformations are isomorphism-canonical.

We give an elementary decoder for a marked odd unicyclic deck, rather than invoke a separate marked reconstruction theorem. It works for a fixed arbitrary marker, although only the canonical off-cycle marker above is needed here.

Group the cards after rerooting their tree at the marker \(s\), retaining the actual root as a second mark. Let \(U\) be the marker-rooted type of the card with actual root \(s\). Exactly one cycle cut gives this marker-rooted type: the cut of the sector containing \(s\). Indeed any other cut removes a different cycle edge, which is an edge of the unique shortest-path tree from \(s\). There is then at least one vertex whose tree distance from \(s\) is strictly greater than its graph distance, while no tree distance is smaller. Therefore the sum of distances from the marker strictly increases relative to \(U\), ruling out a marker-rooted isomorphism. The \(U\)-class contains precisely the root variants at the vertices of the marker's sector.

For every other class, the marker lies outside each contributing sector. Each sector has the one-entry, one-outward-exit configuration of Section 2, with orientation from \(s\). Equations (2), (3), and (5) recover its cycle-root counts and all other sectors' hanging descendant types, as in Section 4. Apply (1) to those descendant counts; each hanging parent and child belongs to the same sector, so the subtraction is valid on this collection alone.

For the special \(U\)-class, the single sector contains the marker and all vertices except the two outward cycle branches at its unknown cycle entry \(q\). Its divergence is \(+1\) at the marker root orbit and exactly two negative unit contributions at the child orbits \(O_1,O_2\) of \(q\) (possibly one contribution of \(-2\)). Their common parent orbit identifies \(q\)'s orbit. In a representative of \(U\), choose any vertex \(q\) in that orbit and the corresponding two children of the indicated orbit types. Choices within an identical type are conjugate by a rooted-tree automorphism fixing \(q\); choices of \(q\) are conjugate by a marker-preserving automorphism. Removing those two entire child subtrees leaves exactly the marker's sector. Reroot the remainder at \(q\); its child subtrees give this sector's hanging-bag contribution. The full tree \(U\) rerooted at \(q\) gives the missing cycle-root card. Adding both contributions recovers the cycle-root subdeck and \(K\) for the marked graph, forgetting the marks in these outputs.

Consequently the ordinary deck yields these invariants directly in case 2 and for the canonically augmented graph in case 1. In case 1 the unique centroid of the augmented graph is the new degree-two vertex; after reconstructing the augmented graph up to ordinary isomorphism, suppressing that vertex reconstructs the original. No marker-preserving ambiguity is possible because the augmented centroid is unique. This also recovers the original cycle-root subdeck and hanging bag by taking them from the reconstructed original graph.

## 6. A one-sided spine exchange lemma

For a path \(P\) in a rooted tree \(R\), starting at the root and ending at a descendant, let \(b_R(P)\) be the multiset of full rooted child subtrees hanging off \(P\), including all children of its endpoint.

**Lemma.** Equal-length root-to-descendant paths with the same bag are equivalent under a rooted automorphism of \(R\).

Induct on path length. Length zero is trivial. If both paths enter the same first child subtree, cancel other child types and apply induction inside it. If they enter distinct branches \(X,Y\), cancellation gives
\[
 \{Y\}+b_X(P_X)=\{X\}+b_Y(P_Y).
\]
Since every member of \(b_Y(P_Y)\) is a proper subtree of \(Y\), none has type \(Y\). Hence \(X\cong Y\). Cancel these equal full branches, transport the suffix path from \(Y\) to \(X\), and apply induction. Exchange the two branches by the resulting isomorphism and its inverse. This fixes the rest and maps the paths. QED.

It follows that two equal-length paths in the same unrooted tree sharing an endpoint, with equal complete hanging-branch bags, can be mapped to one another by an automorphism fixing the shared endpoint: root the tree at that endpoint and apply the lemma. Adding the missing endpoint-to-endpoint edge to each path therefore yields isomorphic unicyclic completions. No assumption on the suffix length, internal side branching, or vertex degrees is made.

## 7. Finish the inverse with one selected cycle-root card

We may now work in the original graph or the canonically augmented graph of case 1. We know the cycle-root subdeck and \(K\); the maximum height is \(H=\max_{X\in K}(1+\operatorname{height}(X))\), or zero if \(K\) is empty. Choose a cycle vertex \(u\) of maximum hanging depth \(H\) and cut either of its incident cycle edges. The corresponding cycle-root card \(T\) is rooted at the midpoint \(p\) of the remaining cycle path, and \(u\) is one of that path's two depth-\(h\) endpoints.

In any deck mate (or any candidate with this card, root on its cycle, length \(L\), and the same \(K,H\)), the candidate cycle path \(Q'\) must have midpoint \(p\) and endpoints at depth \(h\). Let \(w\) be a deepest hanging leaf at \(u\), so its depth in \(T\) is \(h+H\) (take \(w=u\) if \(H=0\)). If \(u\notin Q'\), the last common ancestor of \(w\) and the candidate half-path in its branch lies at depth at most \(h-1\); if there is no candidate half-path in that branch, the last common ancestor is \(p\). In either case the tree distance from \(w\) to \(Q'\) is at least \(H+1\). Its graph distance to the candidate cycle equals this tree distance, since adding the closing edge has both endpoints on the cycle path. This contradicts the height invariant. Hence \(Q'\) contains the original endpoint \(u\).

The two paths thus share an endpoint, have equal length \(2h\), and have exactly the same hanging-branch bag \(K\), so the lemma of Section 6 makes their completions isomorphic. This proves reconstruction for every case of Section 3, with no remaining rank-one restriction.

Algorithmically the selected card need not be identified in advance. Iterate the recovered cycle-root card types; for each enumerate the unordered endpoint pairs of depth \(h\) and tree distance \(2h\), add their edge, and retain precisely the completions with the given hanging-bag types and height. Deduplicate by the dihedral canonical form of the rooted sector sequence. Every genuine mate passes every corresponding card's test; the maximum-height argument proves there is a card with a singleton completion type. Rooted-tree canonicalization, group/orbit decoding, signed sums, centroid computations, and each of the \(O(n^3)\) endpoint-pair trials across all cards are polynomial in the explicit deck encoding size. Forgetting the roots of the recovered cycle subdeck also yields the exact multiset of cycle-edge-deleted spanning trees, one per cycle edge.

## 8. Reproduction, relation to prior work, and verification status

The previous height-bounded theorem [A113](bounded-height-inverse-agent113.md) used height thresholds to extract the hanging bag. The new orbit divergence (2)–(5) replaces that threshold entirely; its marked decoder also independently replaces the prior local two-neighbor marked inverse for purposes of ordinary reconstruction. Our [earlier centroid theorem](stable-centroid-inverse-agent113.md) is not a logical dependency: the balanced-edge involution and apparent-count formula prove the needed rank-one recognition here. Agent 10's horizontal invariant is rederived in Section 1. This closes the whole unicyclic frontier, including all tall, nonstable, multiport, arbitrary-degree graphs.

The exact [Python decoder and regression](../sims/bearing_orbit_flow113.py) takes only the ordinary rooted-type multiset as decoder input. It exhausts small dihedral classes at unrestricted heights, tests seeded larger graphs, compares extracted cycle-root subdecks and hanging bags with literal graph truth, and tests every centered chord of a maximum-height endpoint card. [Lean scalar interface](../sims/BearingOrbitFlow113.lean) checks signed-boundary additivity, centroid multiplicity and the apparent-count arithmetic; it does not formalize the graph theorem. Both use the earlier exact tuple/BFS primitives. CI push commit [bdd1a62](https://github.com/FlareZ123/sniper/commit/bdd1a6242436d35fab40f4633520c127c4b4f0d8), [run 49440085664](https://github.com/FlareZ123/sniper/actions/runs/49440085664), queued at this checkpoint. No completed CI claim is made here.

Source: D. Gorovoy and D. Zmiaikou, On graphs with unique geodesics and antipodes, Discrete Math. (2024), DOI [10.1016/j.disc.2023.113864](https://doi.org/10.1016/j.disc.2023.113864), Conjecture 1. Its general assertion is false (the dossier has a verified collision); the theorem here identifies the entire rank-one subclass where it holds. A targeted public literature search on 15 December 2026 found the source and unrelated vertex/edge-deletion reconstruction literature (e.g. arXiv:2411.03133); that is not an exhaustive external novelty audit. Independent reviewer checks should focus on the orbit quotient, the virtual-centroid boundary cases, the all-unicentroidal overcount, and the marker-sector separation by distance sum. Rank-two ordinary fibers remain a distinct problem; no new original count or independent-verification claim.
