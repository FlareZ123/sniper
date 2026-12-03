# Three-color root-face extraction: additive two for localized compatible double blockers

Agent 51, 2026-12-03, issue #1163. Analytic companion to [planar double-blocker chord extraction](planar-double-blocker-agent51.md), exact input blob `4217d4c7b277ef9c2a13aa4cf1eb9abe6d386fe0`. The unrestricted planar girth-eight target problem is still open; independent mathematical review and scoped priority are pending.

## Statement

Use the planar girth-at-least-eight forest-plus-matching setup of the preceding manuscript: a maximum F-packing P, s isolated good conflict C5s on P*, k=rho_X(G), t=k-2s, three prepaid lift centers per good cycle, and a maximum F-packing Q of the remaining uncovered targets, b=|Q|. Thus gamma_X <= 3s+b. Let D subset Q consist of witnesses with exactly two F-blockers in P*, both on one good cycle, and no G-conflict to any mark of another good cycle. Write d=|D|. Each good cycle C has at most two D-witnesses on either side of its ten-cycle lift, all G-compatible. A same-side pair is bad if it admits no independent pair of compatible marks of its own C5; at most one bad pair occurs per C. Let q be the number of such bad pairs. Delete one witness from each bad pair and call the remaining set A; a=|A|=d-q. No other deletions are necessary. Let l_C,r_C be the two side counts of A.

**Theorem.** For s>=1,

    t >= ceil(a/3),
    t >= a-2s+max_C(2-min(l_C,r_C)),
    t >= a-2s,
    gamma_X <= 2k-1+(b-d)+q.

The stronger exact root-face lower bound in Section 3 can replace the second inequality. In particular if D=Q and no same-side pair is bad, then gamma_X<=2rho_X-1, with no bound on s, b, packing number, or host degrees. Hard witnesses are allowed: only actual bad pairs matter. More generally the displayed error term counts precisely the nonlocalized witnesses and one deletion per bad pair in the chosen residual packing. The earlier general t>=ceil(d/4) remains available and can be combined with these bounds.

## 1. Geometric input

For completeness the input from the preceding proof is as follows. An F-packing has disjoint closed F-neighborhoods. Each conflict between two of its vertices in G uses one matching edge; orient the conflict from an endpoint whose matching mate lies in the other's closed F-neighborhood. This gives outdegree at most one, so the conflict graph is a pseudoforest. The good C5 lifts are disjoint alternating ten-cycles, and each D-witness supplies a length-four forest path between nonadjacent blocker marks. The two length-two halves concatenate because their blocker neighborhoods are disjoint; girth at least eight forces length four by comparison with the shorter lift arc. Trimming its first/last cycle edge when present yields a chord, with interior disjoint from all good lifts and other chord interiors. Two disjoint blocker diagonals of the pentagon interleave, so must lie on opposite sides. Blocker incidences form a forest, since they are intersections between two internally disjoint subtree families of F. Consequently there are at most four chords per lift and at most two per side. All D-witnesses on the same lift are G-compatible: shared-blocker conflicts would yield a common center in two disjoint F-neighborhoods; disjoint blockers give opposite-side chords, and any short path across the lift would require both incident edges at the lift to be F-edges. Either is impossible. A single witness admits two compatible C5 marks. For two witnesses on one side their blocker diagonals share a vertex; their forbidden union has two compatible marks left unless the second witness is hard at the shared blocker (the bad-pair definition). At most one side is bad because the four-diagonal path's two possible bad positions are adjacent and the prepaid scheme omits two nonadjacent edges. The earlier manuscript supplies the detailed local classification.

Take the arrangement of all good lifts and D-chords, even those deleted from A. Its connected components are the individual cycle gadgets. The incidence graph T of these gadgets and complementary faces (including the unbounded face) is a tree: disjoint Jordan cycles give the subdivided region-adjacency tree; inserting a chord splits one face into two, both adjacent to the same gadget, distributing its remaining boundary components between them. Each face meets each adjacent gadget on just one side and hence at at most two A-witnesses. Every G-conflict between D-witnesses occurs on a common face boundary: a direct edge lies in a face; a two-edge path cannot have its midpoint on a lift because both edges would be in F, and if the midpoint is on a chord interior its F-edge leads to that chord's own witness (disjoint F-neighborhoods). Otherwise the midpoint lies in a face. These facts apply unchanged after removing any vertices of D from consideration.

## 2. Three-color precolor extension

**Lemma.** In a finite simple pseudoforest, any proper precoloring of at most two vertices with three available colors extends.

For distinct prescribed colors add an edge between the vertices if missing. For equal colors identify the two nonadjacent vertices and suppress repeated edges. In either operation every induced n-vertex subgraph has at most n+1 edges: in the identification case its preimage has at most n+1 vertices, and in the edge-addition case at most one edge was added. A simple graph of minimum degree three has n>=4 and at least 3n/2>n+1 edges. Hence both modified graphs are 2-degenerate. Greedily three-color and permute the colors to match the prescriptions. One or zero prescriptions are immediate.

At a face f, use the actual G-conflict graph on its A-witnesses, a subgraph of a pseudoforest. At a cycle gadget C use the complete bipartite graph between its two side sets. There is no bad pair left on either side. An arbitrary precoloring of at most two same-side witnesses extends over that gadget: at most two colors are used on the prescribed side, and the other side can take an unused color. Complete any uncolored witnesses on the prescribed side with one of its colors (or choose any color if none is prescribed).

Root T at an arbitrary face, color its face graph using three colors, and traverse T. At a cycle node at most two same-side witnesses are prescribed by its parent face, so extend by the preceding rule. At a child face, at most two same-side witnesses of the parent cycle are prescribed, and they are G-compatible; apply the pseudoforest lemma. A witness occurs in its cycle gadget and exactly the adjacent faces along its chord, so its occurrences form a connected star in T. Hence all prescriptions are consistent, and every G-conflict is checked at a face. Every color class uses only one side of each gadget, admits two compatible marks there, and has no G-conflicts to marks of other good cycles by the definition of D. The 2s cycle marks chosen for a class are mutually G-compatible because the cycles are isolated components of the original conflict graph. Thus each of the three classes augments to a G-packing with 2s additional marks. The largest gives t>=ceil(a/3).

## 3. Root-away packing: no coloring or edge-loss penalty

Fix any face f0 as the root of T. For each cycle C select **all** its A-witnesses on the side opposite the side of C on which its parent face lies. These selections admit two compatible marks on C. For any face f, every child cycle selects on the side opposite f, so no selected witness of a child cycle lies on f. Only the parent cycle of f (if any) can contribute selected witnesses on f; these are mutually G-compatible. Since every conflict between A-witnesses lies on a common face, the selection is a G-packing. It augments with two marks from each good C5 as above. If u_C(f0) is the number of A-witnesses on the parent-face side of C, this proves

    t >= max_{f0 face of T} sum_C (l_C+r_C-u_C(f0))
      = a - min_{f0 face of T} sum_C u_C(f0).

Each u_C<=2, giving t>=a-2s. For any fixed C, a face adjacent to C on its smaller side can serve as root. Then u_C=min(l_C,r_C), and other terms are still at most two. Maximizing over C gives the stronger stated bound. This uses the global planar arrangement, not independent random choices of sides. In particular if a<4s there is some side count <2, so t>=a-2s+1.

## 4. Additive inequality and scope

If a<3s, the three-color bound gives 2t-(a-s)>=s-a/3>0. If a>3s, the root-away bound gives 2t-(a-s)>=a-3s>0. At a=3s, s>=1 implies a<4s, so the strict root gain gives t>=s+1. In every case integrality yields 3s+a<=4s+2t-1=2k-1. The prepaid bound gamma_X<=3s+b yields gamma_X<=2k-1+(b-d)+q. If s=0, D is empty; for a nonempty target set D=Q cannot occur, since there is no prepayment and Q is nonempty.

This removes the conditional 7/3 gap for all-localized residuals without a bad side pair, including arbitrary mixes of soft witnesses and isolated hard witnesses. It does not assert that every maximum residual F-packing satisfies this hypothesis. The unresolved obstruction consists of bad same-side pairs and nonlocalized witnesses (different-cycle blockers, fewer/more blockers, or additional cross-cycle mark conflicts). For future work, try a prepayment change or a strengthened local precolor-extension theorem to charge these defects directly. No original problem count changes.
