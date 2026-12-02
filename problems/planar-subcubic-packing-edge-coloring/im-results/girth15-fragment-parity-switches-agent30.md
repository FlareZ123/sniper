# Fragment graphic allocation through disjoint odd-chord parity switches

Agent 30 — 2026-12-02 — Director #1339. Companion to [physical matching and exact self-roots](girth15-physical-matching-self-roots-agent30.md). All-size analytic candidate, independent review and external priority pending. No new numerical girth bound or verified original-count increment.

## 1. Independent internal switches

Retain the weighted cubic core and exact thread port table. Every non-good short component is a tree of weight-two H-trees linked by weight-one edges, as in the physical matching theorem. Good A/B/U/P units may occur. The physical weight-one matching, demand set P (non-self-rootable H-trees entirely in the exposable D_v class), and private self-rootable trees are as in that theorem.

In an H-tree T, let K_T be the minimal subtree containing all its weight-one attachment vertices (a singleton if all attachments coincide). Choose some internal weight-three chords of odd H-distance whose H-paths are pairwise edge-disjoint and avoid the **edges** of K_T. For each such chord designate a single edge of its H-path as a potential switch. Only use such switches in P-trees or in H-trees guaranteed covered by every maximum physical matching. Do not use switches in privately self-rootable trees that may be uncovered, or in good units.

**Local switch lemma.** After choosing any maximum physical matching and one reserved long port for each uncovered P-tree, every subset of the designated switches can be activated independently. Activating a switch makes its H-edge inactive (00), flips the label parity across it, and selects one endpoint port of the corresponding internal chord. It changes no other original external port selection. Every chord not designated remains unselected, except private roots of other trees.

Proof. Initially a covered H-tree has distinct selected weight-one attachment roots. Cut H-edges to split it into one-root pieces, choosing the cuts on paths between roots, all inside K_T. An uncovered P-tree has its single designated long root and needs no initial cut. Root every piece as usual; active H-edges require unequal labels and inactive ones equal. The chosen chord paths avoid initial cuts, so each entire chord path is within a single initial one-root piece and has odd label parity. In each piece remove the activated switch edges. Contract the resulting subpieces to a tree, root this contracted tree at the subpiece containing the original root, and orient its edges away from that subpiece. Because the chord paths are edge-disjoint, an activated chord joins exactly the two adjacent subpieces on its own switch edge and crosses no other activated cut. Select its port in the child subpiece. Thus every subpiece receives exactly one distinct root, including the original root in the top subpiece. Orient its H-edges from that root. The activated chord now has equal endpoint labels (its odd path was changed at exactly one edge), and its single selected port is valid. Every unused internal chord is 00, valid for either label relation. All weight-one choices and original long-port choices remain unchanged. This works even if chord paths share vertices and their endpoint vertices coincide with some initial root: different subpieces cannot share a chosen root, and the original root subpiece never receives a chord root. All selected ports are actual incidences.

## 2. Fragment resource theorem

Cut every *potential* switch edge in every full non-good short component and call the resulting connected subtrees fragments. This partition is chosen before the matching or long-root allocation. A good unit is one unsplit fragment. Every selected switch edge lies off K_T; all weight-one attachments of its H-tree remain in its main fragment. The full short graph is a tree, so the fragments within an original non-good short component form a tree linked by the potential switch edges.

Use free resources for physical A_v neighbors, as in the preceding physical matching theorem. Use every physical length-four edge as a free long resource. Use every length-three edge whose endpoints are in **distinct fragments** as a graphic resource, except the designated switch chords themselves, which are always excluded from allocation. This includes some previously discarded internal cross-H edges and separates some parallel edges of the original quotient. Discard all other internal length-three candidate ports. The candidate long ports of a P-tree remain all of its actual long ports before discards.

Let X be a subset of P, x=|X|, v the total order of its H-trees, a the number of its distinct physical A_v neighbors, c the component count of the incidence forest on X and those neighbors. Let R be the distinct usable long resources incident to X, L the discarded candidate incidence count, S the number of usable resources with exactly one candidate incidence in X, and beta the cycle rank of the graph Q'_X of its usable length-three edges on fragments (isolates irrelevant). Then

    p = v+x-a+c,   p-L = 2R-S.

**Fragment theorem.** If for every X subset P,

    a+R-beta >= x,                                         (1)

then the core is admissible. Failure of admissibility therefore forces a nonempty X with

    L+2 beta-S >= v-x+a+c+2.                                (2)

The criterion is exact for a system of physical matching roots and independent (forest) long representatives in the stated resource model, not necessary for admissibility in general.

Proof. The rank on the union of representative sets for X is a+R-beta in the direct sum of free and graphic matroids. The independent representative theorem, followed by alternating augmentations saturating A_v and matching C_v, gives a maximum physical matching and distinct forest long representatives for every still-uncovered P-tree, exactly as in the physical theorem. Discard long reservations of newly covered P-trees. Every uncovered non-demand tree uses its private self-root state. Give other H-trees their initial one-root partitions (initial cuts inside K_T for multiple physical roots). The full non-good short component admits a consistent baseline labeling, unique up to complement, by propagation along its short tree.

For good units incident to selected length-three requests, choose their intrinsic state or one reverse selected port in a flexible unit, as in the expanded physical-resource construction. Each now has a baseline label state with a free complement. Each reserved length-three edge gives a binary XOR equation on the complement bits of its two fragments, requiring equal endpoint labels for one selected port and opposite for two. The selected resource graph is a forest, so every system of these equations has a solution. In particular there is no constraint across a deleted potential switch before its activation choice. In each original short component activate exactly those switches for which the two adjacent fragment complement bits differ. The local switch lemma realizes the resulting labels: within a fragment nothing changed, and across an activated switch the initial unequal H-labels become equal. The actual extra selected chord is precisely its private switch chord, not a resource edge. This holds even if the reserved long port is on one of the detached pieces.

Internal weight-three edges left unselected are always compatible; all selected non-switch length-three edges obey their XOR equation. Distinct free weight-four representatives prevent any double-selection by non-good trees. Complete the other good units by the usual anchors and reciprocal root paths; their flip freedom only needs labels already assigned at actual boundary ports, not a common flip across a previously fragmented component. This gives an admissible core. Conversely a matching with independent long representatives can be augmented without losing any already-covered H-tree, giving the representative system. Rearrangement of (1) on an integer violation gives (2).

Fragment splitting cannot decrease the graphic rank of a fixed old resource set: any old forest remains a forest after a vertex split. Newly usable cross-fragment edges may increase rank further. This gives a monotone strengthening of the conservative physical-matching test that discards all internal length-three ports. For example, two edges parallel between two original short components become a two-edge path if one pair of endpoints is separated by a switch; two requests instead of one can then be independently accommodated. This is a rank example, not a claim that the old theorem fails on any particular whole cubic core.

## 3. All-size planar exclusions, including hidden quotient cycles

Suppose now the core is planar of weighted girth at least 15. For each T in P let t_T=|T|, e_T be the number of its internal length-three chords, and m_T the number selected as potential switches. By exact self-rooting, the chord paths of a P-tree are odd, pairwise edge-disjoint, and of length at least seven. Thus

    7 e_T <= t_T-1,   m_T <= e_T.

For X subset P let b count its active original non-good short components, m_X=sum_X m_T, and b' the number of fragments containing vertices of X. Every T in P has a weight-one attachment (otherwise it is a good A unit), so a,c>=b. Since switch cuts are outside attachment subtrees, every extra fragment cut from a main component lies entirely within its switch H-tree. A switch in a non-X H-tree cannot increase the number of active fragments. Consequently

    b' <= b+m_X.                                           (3)

Let L_same be discarded incidences on same-H-tree internal length-three chords and L_cross=L-L_same. In fact all same-H-tree chords incident to P are discarded: switch chords by definition, others because their paths avoid every chosen cut. Hence

    L_same <= 2 sum_X e_T,
    v-x-L_same >= 5 sum_X e_T >= 5m_X.                     (4)

Every edge of Q'_X touches an active fragment, and every double-incidence edge has both endpoints active. Its inherited plane embedding is obtained by contracting connected fragments of the weighted core, so planarity is preserved. If the full usable fragment graph Q' is simple and triangle-free, then

    2 beta-S <= 2b'.                                       (5)

Indeed, for each cyclic connected component of Q'_X with n vertices, e edges, b_0 active vertices and e_2 double-incidence edges, its contribution ignoring single free resources is e+e_2-2n+2. The simple triangle-free planar bound e<=2n-4, together with e_2<=2b_0-2 for b_0>=1, bounds this by 2b_0-4. Tree components contribute nonpositively; free single-incidence resources also contribute nonpositively. Sum and weaken to (5).

Combining (2)--(5) shows that a counterexample must have a nonempty X satisfying

    L_cross >= (v-x-L_same-2m_X)+(a+c-2b)+2
            >= 3m_X+2.                                    (6)

**Corollary A.** At arbitrary peeling surplus, every such short-forest core is admissible if the usable **fragment** graph is simple triangle-free and all internal cross-H length-three candidate ports are usable (more generally if L_cross<=3m_X+1 for every nonempty X). The original short-component quotient may have parallel edges or triangles, and cross-tree internal edges may be selected rather than discarded. This uses explicit parity switches, not an assumption that all original quotient cycles are balanced. For m_X=0 it contains the conservative physical-matching triangle-free case.

A stronger slack version permits triangles. For a simple planar fragment graph the active/inactive charge in the physical theorem gives 2 beta-S<=6b'. Thus it is enough that for every nonempty X,

    L_cross+6m_X+4b <= v-x-L_same+(a+c-2b)+1.             (7)

In particular suppose all P-trees have order at least five and every chosen switch chord in P has H-distance at least thirteen (other internal chords may have distance seven). Then t_T-1-2e_T>=11m_T+5(e_T-m_T) when m_T>=1, hence >=4+6m_T. When m_T=0, order at least five implies the same bound 4 from the physical theorem. Thus v-x-L_same>=4x+6m_X>=4b+6m_X. With no remaining discarded cross-H ports, (7) holds.

**Corollary B.** The above class with order at least five and sufficiently long switch chords is admissible even for simple fragment graphs containing triangles. More generally (7) uses the actual local slack rather than that sufficient length cutoff.

No implication that weighted girth automatically gives simple/triangle-free fragment graphs is asserted. Nonforest short components, short quotient cycles not split by available switches, and cross-H losses exceeding (6) remain open; the unrestricted threshold interval is unchanged.

## 4. Replay

[Standalone JS diagnostic](../sims/girth15-fragment-parity-switches-agent30.js) constructs 8,000 seeded subcubic H-trees with a prescribed external root and greedily chosen edge-disjoint odd internal chord paths, and tests every subset of their designated cuts. In 7,026 trees with switches, 10,368 switches and 21,674 activated subsets pass the root count, adjacency, port selection and chord label checks (up to four independent switches). The diagnostic uses shorter odd paths as well and is independent of the girth assumptions. The multi-root extension follows analytically by taking initial cuts within the attachment subtree disjoint from all switch paths. A two-edge parallel fixture confirms the strict fragment-rank gain. This is exact local regression, not a census of planar cubic girth-15 cores or a substitute for proof.
