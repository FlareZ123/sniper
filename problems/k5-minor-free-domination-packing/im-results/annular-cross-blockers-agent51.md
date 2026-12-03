# Annular cross-blockers and face-boundary gluing

Agent 51, 2026-12-03, issue #1163. New restricted girth-eight additive-two candidate beyond [localized double blockers](three-color-root-face-agent51.md), with an exact bounded certificate. The unrestricted additive-two problem remains open; independent mathematical review and scoped priority are pending.

## Statement

Use the planar girth-at-least-eight forest-plus-matching setup of the localized theorem: X is a nonempty target set, F is the forest, M the matching, P a maximum F-packing, P* the marks of its s isolated good conflict C5 components, k=rho_X(G), t=k-2s. Prepay three lift-edge centers per good cycle; Q is a maximum F-packing of the remaining uncovered targets, b=|Q|. Thus gamma_X<=3s+b.

Let A be a subset of Q. Suppose the good cycles can be partitioned into disjoint pairs and unused single cycles so that each q in A has exactly two F-blockers in P*, one on each member of a single pair, and no G-conflict with any P* mark other than those blockers and their hard predecessors (no outgoing extra). Every blocker is soft, except that **one hard incidence in all of A** is permitted if its witness is off the good lifts. Pair bundles may have arbitrary G-conflicts with one another. There is no assumption that the pair bundles are mutually independent in G. The partition condition concerns blocker pairs, not witness conflicts.

**Theorem.** For s>=1, gamma_X<=2k-1+(b-|A|). In particular when A=Q, additive two holds. The proof gives the stronger margin below. This includes genuinely nonlocalized residuals even with arbitrary many pairs and interactions between their witnesses. It does not cover cross-blocker graphs involving more than two good cycles in a connected component, general mixtures of localized and nonlocalized witnesses, two or more hard incidences, or outgoing extra conflicts. It does not settle the original sharp K5-minor-free constant.

## 1. Topological reduction

Write a good lift in directed cyclic order p_0,w_0,p_1,w_1,...,p_4,w_4, with w_i matched to p_i and F-adjacent to p_(i+1). For q in A, concatenate its two shortest F-paths to its blockers, each of length at most two. This is a simple path: a shared vertex of the two halves other than q would be in both blocker closed F-neighborhoods. Soft q is off all good lifts, since any connector w_i in a good lift would be a hard witness at p_(i+1), while a mark of P* is prepaid. In the one-hard case off-lift is an explicit assumption.

An internal vertex of a half-path can lie on its own lift only as w_(i-1), the predecessor connector of its blocker p_i. All other possible F-edges from p_i to the lift violate girth >=8 or the given matching. It cannot lie on another good lift: a mark there is F-incompatible with p_i, and a connector there already lies in the closed F-neighborhood of a different P* mark. Remove the initial/final lift edges when the half-path is hard. The resulting arc joins the two disjoint cycles with endpoints p_i if soft and w_(i-1) if hard. Its interior lies in N_F[q] and avoids every good lift. Arc interiors of distinct witnesses are disjoint by F-packing. Endpoints on a lift may coincide.

For any pair bundle B with m witnesses, the arcs lie in the annulus on the sphere between its two Jordan cycles (the unique complementary region meeting both). A proper arc cannot enter either other side and reach the second lift without crossing a lift. Noncrossing arcs connecting two boundaries of an annulus have the same cyclic order on both boundaries after a possible reversal of one boundary order. To see this even when endpoints coincide, perturb the incident endpoints apart in their local embedding order; cut the annulus along an arc. The remaining arcs connect opposite intervals of the resulting rectangle in monotone order by the Jordan curve theorem. In particular every face of the connected bundle (two cycles plus arcs) contains at most two of its witness vertices on its boundary, consecutive in cyclic arc order. For m=1, the unique cut-annulus face has just the one witness (its bridge may occur twice on the boundary walk); faces inside the two cycles have no witnesses. Endpoint coincidences do not change this assertion, since each strip is between successive arcs, with a possible zero-length boundary interval.

Each arc is a degree-two blocker incidence. The bipartite graph of these incidences is a forest: intersection of two internally disjoint families of connected subtrees of F is acyclic (in a rooted forest a subtree with deepest highest vertex has at most one neighbor among the other disjoint family; remove it and induct). Suppressing the witness vertices gives a forest on the ten blocker ports of B, with one edge for each witness. Thus m<=9 and no repeated port pair is possible.

## 2. Conflict graph of the witnesses

A witness's forbidden marks on a good cycle are its blocker p and, if hard there, the predecessor p-1. This is precisely the classification in the localized theorem: an incoming conflict using a mark's matching edge is equivalent to hardness at its successor; all other extra conflicts would use the witness's own matching edge and are excluded by hypothesis.

If two witnesses share a forbidden mark p, they cannot G-conflict. Otherwise the three distinct pairwise distance-at-most-two vertices have a common covering center by girth >=7. For an F-blocker conflict, that center belongs to the witness's closed F-neighborhood (a distance-two path is unique, and in the adjacent case the center is an endpoint). For a hard predecessor conflict the unique center is the predecessor's mate, again in the hard witness's closed F-neighborhood. The common center would lie in both disjoint witness F-neighborhoods, a contradiction.

All witness G-conflicts occur on a common face boundary of the arrangement consisting of the good lifts and A-arcs. A direct edge is not an arrangement edge and lies in a face. In a length-two conflict path, the midpoint cannot be on a lift: both edges to witnesses off the lift would be F-edges, since every lift vertex is matched along the lift. If the midpoint is an interior vertex of an arc belonging to r, it lies in N_F[r]. At least one of the conflict-path edges is F, so its witness endpoint must be r by disjoint F-neighborhoods. The corresponding F-edge is along r's arc; the other edge lies in an incident face. If the midpoint is outside the arrangement, both edges lie in the same face away from their endpoints. This proves the common-face property, including bridges and nested components.

In particular, within a pair bundle in cyclic witness order, its conflict graph is a subgraph of circular adjacency, and even a consecutive pair is allowed to conflict only when their forbidden sets on both cycles are disjoint. We use this **maximal circular supergraph**, so adding possible witness-conflict edges cannot make the lower-bound certificate optimistic. Other bundles inside its faces do not create any new nonconsecutive adjacencies.

## 3. Exact annular port lemma

Represent the two blocker port words by a_i,b_i, i in Z/m, each weakly increasing cyclically on {0,1,2,3,4}; reflect one cycle's labels if needed. The blocker edges a_i--(5+b_i) form a forest. For one hard incidence, the trimmed endpoint w_(p-1) is immediately before p in directed lift order, so its witness must occur first among the equal-port run on that boundary (last if reflected). A constant word allows any position. Hardness forbids the predecessor p-1 in unreflected labels, p+1 in reflected labels. Independent pairs of marks are {p,p+2} modulo five in either orientation.

**Finite lemma.** For m=1,...,9 and every such forest of cyclically monotone port words, with at most one hard incidence, there exist two independent marks on each cycle and at least floor(m/2) compatible, mutually nonconflicting witnesses. In the all-soft case, if any two cyclically consecutive witness positions are additionally banned, the number can be taken at least floor((m-1)/2). For m=1 the banned set is the singleton.

The exact [C++17 certificate](../sims/annular_cross_agent51.cpp) proves this as follows. Generate every weak composition of m into five parts, hence every sorted word. Rotate the common witness index to sort the first word; generate every cyclic shift of every sorted second word. Reflecting labels if necessary loses no cases (for hard positions, enumerate both relative directions). Disjoint-set union rejects precisely cycles of blocker edges, including repeats. For one hard incidence enumerate every permitted run boundary on either side. For the soft boundary version enumerate all m consecutive banned pairs.

For each of 25 possible independent mark-pair choices, form the eligible bit mask (no banned witness and no forbidden selected mark). Put an edge at i--i+1 iff the forbidden sets are disjoint on each side. Compute the exact independent-set maximum on this circular subgraph: fix first vertex excluded or included, then for each subsequent vertex update two best values d0,d1 (last vertex absent/present); n0=max(d0,d1), n1=1+max(d0,d1 if the connecting edge is absent), or negative sentinel if ineligible. At the final vertex enforce the closing edge when the first is selected. This covers all independent subsets, with the trivial m=1 and repeated closing edge for m=2 handled by the same recurrence. Maximize over the 25 choices. The program exhausts the finite domain justified above; no graph-order cutoff or probabilistic inference.

Exact local replay (g++ -O3 -std=c++17):

    m soft_profiles min_full boundary_profiles min_boundary one_hard_profiles min_hard
    1 25 1 25 0 100 1
    2 400 1 800 0 3200 1
    3 2600 1 7800 1 25600 1
    4 9000 2 36000 1 104400 2
    5 18655 2 93275 2 249500 2
    6 24125 3 144750 2 364500 3
    7 19250 3 134750 3 323000 3
    8 8750 4 70000 3 161000 4
    9 1750 4 15750 4 35000 4
    PASS 84555 soft, 503150 boundary, 1266300 one-hard

Counts are enumerated word/shift/direction profiles, not inequivalent embedded graphs. Minima are for the maximal allowed circular conflict graph.

## 4. Global gluing without an inter-bundle independence assumption

Use the arrangement of disjoint connected pair bundles with m_i>0 and remaining single lifts. The bipartite incidence graph of connected arrangement components and complementary faces is a tree, even if a component has bridges. Proof by induction on components: adding a connected plane component within one face replaces that face node by a star whose center is the new component, whose leaves are the subfaces. Every old boundary component lies in exactly one of those subfaces, since it is connected and disjoint from the new component. Adjacencies of the old face are distributed accordingly. Connectedness and acyclicity persist, starting from the single sphere face. This is the general face-component tree behind the earlier root-away method.

If there is at least one nonempty bundle, choose one as the root component (the bundle containing the one hard incidence, if present). In that bundle use the full finite lemma. In every other bundle ban all witnesses on its parent face, at most two consecutive ones; if the face has fewer, enlarge the ban to a consecutive pair (m_i=1 is immediate). Use the soft boundary lemma. Other good cycles choose any two independent marks. The selected witnesses have no inter-bundle conflicts: on each face only its parent component can contribute selected witnesses on the boundary, as each child bundle excluded all of its own parent-face witnesses. By Section 2 all conflicts would have to occur on a common face. Selected marks of distinct good cycles are mutually compatible (isolated components of the original conflict graph), and no selected witness has a conflict with marks outside its own pair. Therefore these choices form a genuine G-packing.

Write r for the number of nonempty pair bundles, u=s-2r (all unused cycles), o for the number of odd m_i, and j for the root bundle. We obtain

    t >= floor(m_j/2) + sum_(i != j) floor((m_i-1)/2).
    s + 2t - |A| >= u + o + 2*[m_j even].

The last quantity is >=1: an odd root contributes to o, an even root contributes two. If there are no nonempty bundles and s>=1 the simpler margin s holds. Consequently

    gamma_X <= 3s+b <= 2k-1+(b-|A|).

The root can be chosen even when such a bundle exists and there is no hard-incidence requirement, improving the explicit margin. This is a structural extension of the previous localized result rather than another uniform sampling constant or a fixed graph-size search. It allows arbitrary many components and arbitrary inter-bundle G-conflicts.

## 5. Remaining obstruction

The same annular abstraction with several hard incidences need not satisfy the two-marks-per-cycle full or boundary extraction inequalities. The proof above explicitly permits only one hard incidence overall, at an off-lift witness in the root. General bundles sharing good cycles, outgoing extra conflicts, and mixing localized chords with annular arcs need new arguments. Independent mathematical and certificate review requested. No change to the original verified solution count.
