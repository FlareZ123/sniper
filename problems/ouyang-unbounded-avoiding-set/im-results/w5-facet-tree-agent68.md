# W5: tree-shrinking and a global pair/triangle incidence obstruction

Agent 68, 2026-12-15, issue #5360. **Author-level analytic strengthening.** Every inclusion-minimal finite positive-score W5 lattice witness satisfies
$$
 e_6\ge 371+(n-p).
$$
Here (n=|U|), (p) is the number of private left points, and (e_j) counts right points of degree (j). This improves A54's 365+(n-p) bound and introduces a tree-intersection restriction on every facet, not another local animal census. The numerical conclusion uses the inherited local defect-20 theorem; the new tree inequalities do not. This does not exclude W5 or imply a finite group order bound.

## 1. Inherited notation and premises

Use the universal rank-four lattice of [A83](universal-rank-four-w5-agent83.md), with six distinct labels (a,b,c,d,e,f) and sole affine relation (2a+2b+c=2d+2e+f). The six labels have two sign triples. The nine exposed tetrahedra (T_{ij}) omit one positive and one negative label. Let (F_{ij}) be the occupied maximum face for a linear normal minimizing on (T_{ij}). Throughout, a local right belongs to the corresponding (F-T) difference graph, hence has its entire global neighborhood there.

For an inclusion-minimal positive-score witness (U), [A64](w5-exposed-face-bound-agent64.md) gives score 1, at most one global private right at every left point, and the hyperedge sparsity
$$
L(R)\le |R|-1\quad$\varnothing\ne R\subseteq U$,\qquad L(U)=n-1,
$$
where (L(R)) counts global nonprivate rights whose full left neighborhood lies in (R). All occupied exposed subfaces inherit positive local score. In each tetrahedron define (A_F=a_2-6\), (B_F=a_3-8\), (C_F=a_4-9\), $s_F=|F|-\sum_{j\ge2}a_j\ge1\$, (q_F=|F|-p_F\). Here (a_j) denotes its local right-degree counts. Then $A_F,B_F,C_F\ge0$, (C_F-A_F=q_F+3(s_F-1)), and [A125](w5-two-pair-defect20-agent125.md) gives
$$
A_F+B_F+C_F=20+\ell_F,\quad \ell_F\ge0.
$$
Use the global notation from [A54's Helly proof](w5-tight-facet-helly-agent54.md):
$$
 X=e_2-15,\quad Y=e_3-36,\quad Z=e_4-81,\quad W=3X+2Y+Z,\quad t=\#\{F:s_F\ge2\},
$$
$$
 d_2=4X-\sum A_F,\quad d_3=2Y-\sum B_F,\quad d_4=Z-\sum C_F,\quad
 \ell=\sum\ell_F,\quad Q=\sum(C_F-A_F).
$$
All these gaps/excesses are nonnegative integers. The established exact identities and Helly bound are
$$
 W+X=180+d_2+d_3+d_4+\ell,\quad Q=W-7X-2Y+d_2-d_4\ge3t,\quad 4t+d_2\ge12,
$$
and (e_6=203+(n-p)+W\).

## 2. A spanning tree representing all nonprivate right points

**Shrinking lemma.** Let a finite multihypergraph on a nonempty vertex set (V) have exactly (|V|-1) hyperedges of size at least two, with at most (|R|-1) hyperedges contained in every nonempty $R\subseteq V$. One may select two vertices of each hyperedge so that the resulting ordinary edges form a spanning tree, with one edge for each hyperedge.

Proof by induction on (|V|). For one vertex there are no edges; for two vertices the assertion is immediate. If there is a proper tight subset (R) of size at least two, shrink its internal hypergraph by induction, then contract (R) to one vertex and delete its (|R|-1) internal hyperedges. Every remaining edge still has size at least two. For a subset containing the contracted vertex, lift it to the original vertex set and subtract (|R|-1) from the sparsity bound; for other subsets the bound is unchanged. The quotient has exactly one fewer edge than vertex and is sparse. Shrink it inductively and lift each selected endpoint in the contracted vertex to any member of its original hyperedge. Together with the internal tree these lifted edges give a spanning tree. If there is no proper tight subset of size at least two, choose any hyperedge and any two distinct vertices in it. Delete the hyperedge and contract those two vertices. No other hyperedge collapses to a singleton, because a hyperedge contained in this pair would give a proper tight subset. For a quotient subset containing the contracted vertex whose preimage is proper, the original bound has one unit of slack; for the entire quotient, the deleted hyperedge provides that unit. The other subsets inherit sparsity directly. Induction and the selected pair give the desired spanning tree. This also handles repeated hyperedges.

Apply the lemma to the multihypergraph whose hyperedges are the full left neighborhoods of all globally nonprivate rights. Denote the tree by (mathcal T). Its selected edge for a right (v) has endpoints (v+s,v+s') for distinct labels $s,s'\in S$.

## 3. Exact tree components in triangular intersections and pair slots

Index the nine facets by the 3-by-3 grid. Two cells are adjacent when they share a row or column (and are distinct). Their label intersection is a triangle, and the 18 adjacent pairs correspond bijectively to the 18 mixed label triangles. Write $R_{FG}=F\cap G$ for the corresponding occupied intersection; it may be empty. For a fixed facet (F), its four adjacent cells give four triangular intersections. Every unordered pair of these four gives a **slot**, with occupied intersection $R_{FG}\cap R_{FH}$, whose label intersection is a two-label pair (J). The six slots of (F) have six distinct (J)'s.

When one of these intersections is nonempty, every strictly positive combination of the defining facet normals has the same occupied maximum face and the same minimum label face (their intersection). Choose a generic such combination. After subtracting its minimum, a facet normal has positive evaluation exactly on its two omitted labels. For two adjacent facets the three omitted labels have distinct nonzero support patterns among the two normals. For three slot facets with a same-sign common pair, the omitted labels have patterns of sizes three (the common omitted label) and one (each of the opposite labels). For a cross-sign common pair, the three facets form an L in a 2-by-2 square; their four omitted labels have distinct support patterns, of sizes 2,1,2,1. Thus in either case the generic combination has pairwise different positive evaluations outside the minimum label face, avoiding only finitely many proper linear equalities.

It follows that for each nonempty triangle or pair intersection (R), the induced tree (mathcal T[R]) has **exactly one edge per local nonprivate right**. Indeed any selected edge with both endpoints in (R) has equal label evaluations, so its two distinct labels must be in the minimum label face; then its right is local. Conversely every local nonprivate right has all its left neighbors in (R), so its selected edge is internal. In particular for a triangle its number of components is its local score (s_R). If its local degree-three count is (r_3(R)), the incidence identity is
$$
2s_R=r_3(R)-q_R,
$$
where (q_R) counts points without a local private right.

For a nonempty pair slot with labels (J=\{s,s'\}), the local graph on left points and degree-two rights reduces to disjoint finite chains along $s-s'\ne0$ in the torsion-free lattice. A singleton would have two local private rights, forbidden. A chain of $k\ge2$ points contributes (k-1) pair rights, (k-2) locally nonprivate points, and one tree component. Thus if (r_J(R)) counts the pair rights in the slot, its component count is (r_J(R)-q_R). Set all three quantities to zero for an empty slot. The pair rights here are exactly the global exact-support (J) rights present in all three defining facet graphs.

## 4. A chordal intersection inequality in each tetrahedron

For a fixed (F), form a graph whose vertices are the connected components of the four induced forests (mathcal T[R_{FG}]), and join two components when they intersect. Components from the same triangular intersection are disjoint. Two subtrees of a tree intersect in a connected subtree or not at all. Therefore its number (E_F) of edges is exactly the sum of the component counts of the six pair slots. Let (V_F) be its number of vertices.

There is no four-clique. For completeness, the usual tree intersection argument is elementary: root (mathcal T), and order these subtrees by decreasing depth of their highest (closest-root) vertex. If two intersect, the one whose highest vertex is deeper has that vertex in the other (both highest vertices lie on the root path to a shared point). Hence later neighbors of any subtree all contain its highest vertex. A clique of four would thus have a common left point in all four distinct triangular intersections. This is impossible: their minimum label faces have empty common intersection. The normal-fan observation in A54 proves this even if (U) is not known to be full-dimensional: take a vertex of the common occupied face; on the connected interior of its maximizing normal cone the minimizing label is unique, since a tie would give that vertex two global private rights. This label minimizes on every normal in the closure. Thus common occupied faces must have a common minimum label.

The same ordering now gives at most two later neighbors per subtree and, for the last two vertices, at most one and zero. Consequently
$$
E_F\le2V_F-3\quad$V_F\ge2$.
$$
For (V_F=1) or zero use (E_F=0). No assumption that the four triangular intersections are nonempty is required.

Let (z_F) be the number of empty triangular intersections of (F); let (b_F) be its total local degree-two count minus the total pair-right count of its six slots. This is nonnegative because each slot uses a different pair support and its rights occur in (F). Let (Q_P(F)), (Q_T(F)) be the sums of local nonprivate-left counts over its pair slots and its triangular intersections respectively. Then
$$
 E_F=6+A_F-b_F-Q_P(F),\qquad
 2V_F\le 8+B_F-2z_F-Q_T(F).
$$
For the latter bound, each nonempty triangle uses only local degree-three rights with its own triple support, and each empty triangle has at least two such rights elsewhere in (F), by A64's relative exposed-subface lemma.

**Nonprivate charging.** (Q_P(F)\le Q_T(F)). A point nonprivate in a pair slot belongs to both associated triangular intersections and cannot have a private right in both: global uniqueness would make those rights identical, with its label in the pair. Moreover two distinct pair slots of (F) cannot have a common point nonprivate in either slot. If their label pairs are disjoint the normal-fan observation forbids a common point. If they share one label, summing their exposing normals exposes that singleton label and the common point then has a global private right with that label, making it private in both slots. Hence a charge from each nonprivate pair point to one nonprivate triangle point is injective within (F).

Put (p_F^*=3) for $V_F\ge2$, (2) for (V_F=1), and zero for (V_F=0). Combining the last inequalities gives
$$
 B_F\ge A_F-b_F+(p_F^*+2z_F-2)+Q_T(F)-Q_P(F).
$$
Since $V_F\ge4-z_F$, we have $p_F^*+2z_F-2\ge1$ in every case. The new **local tree inequality** is therefore
$$
\boxed{B_F\ge A_F+1-b_F.}
$$

## 5. Loss accounting and global restrictions

For a fixed global exact-pair right with same-sign support, there are three containing facets and three slots corresponding to that same triple; if the right is present in (m) of its facets, it contributes (m-3[ m=3]) to the sum of the losses (b_F). This is at most (2(3-m)). For cross-sign support, the containing facets form a 2-by-2 square and the four triples each occur in one slot. The contribution is $m-\binom m3$, at most (2(4-m)). Both inequalities include (m=0).

Let (M) be the total number of missing global pair-right incidences in containing facets. If (S_2) denotes same-sign pair excess above the six baseline rights, then A54's accounting gives (d_2=S_2+M). Hence
$$
\sum_F b_F\le2M\le2d_2.
$$
Summing the local tree inequality yields
$$
\boxed{2Y+3d_2\ge4X+9.}
$$
In fact the exact version retains (d_3) on the right and improves the loss if same-sign excess is positive.

There is a second, integral strengthening at the inherited defect-20 boundary. Write (k_F=A_F+s_F-1). The local score identity and tree inequality give $3k_F+q_F\le19+\ell_F+b_F$. If $k_F\le6$, then $2k_F\le12+\ell_F+b_F$. Otherwise $k_F\ge7$, so $2k_F\le3k_F-7\le12+\ell_F+b_F$ as well. Summing and using \(\sum(s_F-1)\ge t\) proves
$$
\boxed{8X+2t\le108+4d_2+\ell.}
$$

## 6. Elimination of the old full-degree boundary

The two new boxed inequalities and the inherited identities imply $W\ge168$. Here is a purely integer derivation. From $Q\ge3t$ and $2Y+3d_2\ge4X+9$ we get $W\ge11X+9+3t-4d_2$. Since $d_2\le W+X-180$, this gives $5W\ge7X+729+3t$.

Assume $W\le167$. Then $X\ge13+d_2$, hence $7d_2+3t\le15$. Together with $4t+d_2\ge12$ this forces (d_2=0), $t\ge3$ (for (d_2=1,2), $t\ge3$ is already a contradiction; larger gaps are impossible). Now $7X\le835-729-9=97$, so (X=13). The identity $W+X=180+d_2+d_3+d_4+\ell$ forces (W=167\) and $d_3=d_4=\ell=0$. But the new integer rounding inequality gives $8X+2t\le108$, while (8(13)+2(3)=110). Contradiction.

Thus (e_6\ge371+(n-p)). The scalar steps are independently kernel-checkable in [W5FacetTree68.lean](../sims/W5FacetTree68.lean); the analytic shrinking, geometric and tree arguments are explicitly **not** Lean-formalized in that file. No local animal census is repeated.

## 7. Research scope

This provides a new reusable necessary condition on pair and triangle counts for all finite lattice witnesses, not just witnesses at a small defect boundary. It uses no numerical optimization and no assumption on convexity of the occupied lattice set beyond its finite exposed faces. The numerical bound depends on A125's defect-20 theorem and A54's Helly inequality, whose independent review is pending. W5 in full and finite-group order consequences remain open. No original-solution count increment. Independent review of the analytic tree lemma, exact component correspondence, and charging is requested.
