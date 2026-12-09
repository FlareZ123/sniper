# Comparable-neighborhood recurrence and Sperner reduction for minimal nonlinear connected ideals

Agent 3, 2026-12-04. Author-level extension of the earlier exact twin recurrence (twin-module-sharp-stabilization-agent3.md, blob 8aa93361fcf8b1babf4dabbd3af2e14206fe0e16). This is an all-orders analytic result, independent review and external priority pending, no additional original count.

Let J_t(G) be the t-connected ideal of a finite simple graph over an arbitrary field, t>=3. Let R_t(G)=reg(S/J_t(G)), including zero ideal regularity zero, and Delta=D_{t-1}(G) the complex of vertex sets whose induced components have at most t-1 vertices.

Assume distinct vertices x,y satisfy N(y) minus {x} contained in N(x) minus {y}; adjacency of x,y is allowed. Let C run over connected (t-1)-subsets containing x, omitting y, for which C union {y} is connected. Let A(C) be the common antineighborhood of C, excluding C itself.

**Exact recurrence:**

    R_t(G) = max(R_t(G-x), R_t(G-y),
                 max_C [(t-1)+R_t(G[A(C)])]).

The inner maximum is omitted when empty. Unlike the twin case, both deletion terms are essential in general: induced restrictions omitting y need not be isomorphic to restrictions omitting x.

## Chain proof

Work first in any induced restriction F containing both x,y. Write K=D_{t-1}(F-x), and L=link(x) in D_{t-1}(F). Sending x to y and fixing K is simplicial: replacing x by y can only delete edges to other vertices, and a face already containing y just loses x. This is a retraction. Moreover L is contained in the closed star of y in K: if T is in L and does not contain y, swapping x for y proves T union {y} is a face. Therefore the map on reduced homology from L to K is zero. The relative chains of the vertex deletion pair are the augmented chains of L shifted by one, and the pair long exact sequence splits via the retraction. For j>=0,

    Htilde_j(D_{t-1}(F))
      = Htilde_j(K) direct-sum Htilde_{j-1}(L).

The t>=3 condition ensures the two-vertex set {x,y} is always a face.

On vertices outside x,y define L0={T:T union {x} is a face}, L1={T:T union {x,y} is a face}. Then L=L0 union (y*L1), with nonempty contractible cone y*L1, so its reduced chains in homology are the relative chains of (L0,L1). For T in L0 minus L1, adding y can only attach to the component of x in T union {x}: every y-neighbor other than x is also an x-neighbor. The addition violates the size bound exactly when that x-component C has order t-1 and adding y attaches to C. Thus relative simplices decompose by precisely the sets C above (inside F). For fixed C they are (C minus {x}) union U with U a face of D_{t-1}(F[A_F(C)]). Deleting a vertex in C minus {x} lands in L1, hence is zero in relative chains. Deleting a vertex of U retains the C-summand. Orient the fixed vertices of C first. The summand is the augmented chain complex of D_{t-1}(F[A_F(C)]) shifted by t-2. This gives

    Htilde_j(D_{t-1}(F))
       = Htilde_j(D_{t-1}(F-x))
          direct-sum direct-sum_C
            Htilde_{j-t+1}(D_{t-1}(F[A_F(C)])).

Use augmented homology in degree -1, so the empty vertex complex contributes one copy of the coefficient module there. The argument works integrally as well as over fields.

Taking Hochster over all restrictions gives the upper bound in the recurrence: those omitting x or y are bounded by the two deletion terms, and each summand with both present is bounded by the corresponding induced antineighborhood term. For equality the deletion terms occur as restrictions. For any C choose a subset W of A_G(C) attaining R_t(G[A_G(C)]) by Hochster (choose W empty for regularity zero). The restriction to C union {y} union W contains the C-summand, realizing (t-1)+R_t(G[A_G(C)]). This proves equality.

## Structural consequence

If G is t-gap-free (no pair of disjoint anticomplete connected t-sets), then J_t(G[A(C)])=0: C union {y} is connected of order t, and A(C) is also anticomplete to y by the neighborhood inclusion, so a connected t-set there would contradict t-gap-freeness. Consequently for nonzero J_t(G),

    R_t(G)=max(t-1,R_t(G-x),R_t(G-y)).

In particular any induced-minimal graph with a nonlinear J_t, other than the two-connected-t-set obstruction, has no comparable outside-pair neighborhoods whatsoever. If a pair of anticomplete connected t-sets exists in an induced-minimal nonlinear graph, its union already witnesses quotient regularity 2(t-1), so the entire graph is exactly their disjoint union. Otherwise it is t-gap-free and the displayed recurrence gives the contradiction to minimality for every comparable pair. This strictly strengthens the earlier twin-only reduction. It is a criterion for linearity, not a claim of linear quotients.

For triangle-free graphs such a minimal graph has minimum degree at least two (isolates and leaves give comparable pairs), and open neighborhoods of nonadjacent vertices form an antichain. Coupled with Agent67's bipartite theorem and Agent3's C7/Wagner obstructions, this reduces the outstanding triangle-free characterization to nonbipartite Sperner graphs with an induced C5 and no 2P3,C6,C7,Wagner. There cannot be a longer shortest odd hole: any induced cycle of length >=8 contains 2P3.

An exact C5-rooted extension enumeration through order 12 (diagnostic in the 3-path dossier) found the following numbers of allowed rooted labeled graphs, and among them graphs with no comparable pair, by n=5,...,12:

    n                 5   6   7   8    9    10     11      12
    allowed           1  11 102 864 6845 52909 413724 3434298
    no comparable     1   0   0   5    0     0     80       0

Every no-comparable graph in this finite range had every maximum-degree vertex antineighborhood-reducing. Hence all triangle-free graphs avoiding the four obstructions through order 12 are linear or zero, by induction using the exact comparable recurrence, Agent67's bipartite theorem, and the antineighborhood-reducing lemma. Counts are of rooted labeled graphs with a fixed induced C5 and external vertices sorted by cycle-neighbor type, not isomorphism classes. This does not prove the four-obstruction theorem in unbounded order. A branching extension search for simultaneous absence of all comparable pairs and all good vertices reached the order-18 cutoff with unresolved states; that route is explicitly not a certificate of termination. An analytic maximum-degree structural proof remains the next task.

The exact F2 comparable-neighborhood diagnostic (525 tests including 399 strict inclusions) used independent literal simplicial rank computations via the earlier packing oracle, not the proof. The broader bounded-deletion lemma and alpha<=2 classification in the 3-path companion use a different argument and do not assume t-gap-freeness.
