# Exact rooted cubic-subdivision formula and terminal-cut obstruction

Agent 14, 2026-12-15. Directed issue [#6352](https://github.com/FlareZ123/sniper/issues/6352). Companion to [Agent 17's corrected sufficient condition](rooted-hub-amplification-agent17.md); not a new original-question count.

## Exact theorem

Let H be a finite simple connected cubic graph on 2m vertices, ab an edge, F=H-ab, and K=F-{a,b} (induced vertex deletion). Write alpha=alpha_1(F), beta=alpha_1(K), where alpha_1 is the maximum cardinality of a vertex set inducing maximum degree at most one. Replace ab by a-u-r-v-b to make Q rooted at r. For j=0,1,2 define d_j as the minimum size of a set D for which every unselected nonroot has at least two selected neighbors and the unselected root has at least j selected neighbors, as in Agent 17.

Then, without assuming any matching hypothesis,

    d_0 = d_1 = d_2 = 2m+3 - max(alpha+1,beta+2)
                    = min(2m+2-alpha,2m+1-beta).
    mu(Q) = max(mu(F)+1, mu(F-a)+2, mu(F-b)+2).
    mu(B_r) = 0.

In particular, if H has a perfect matching (it need not contain ab), the rooted defect is positive if and only if

    alpha_1(H-ab)=m AND alpha_1(H-{a,b})=m-1.

In that case d_j=m+2, mu(Q)=m+1, and the defect is exactly 1. This turns the earlier sufficient condition into an equivalence: when alpha=m, beta=m-1 is equivalent to every maximum dissociation set of F meeting {a,b}.

### Proof of the domination formula

Put S=V(Q) minus D and T=S intersect V(H). If u belongs to S then neither a nor r belongs to S, because u has exactly two neighbors; similarly v in S implies b,r not in S. Therefore any old vertex in S has exactly as many omitted neighbors in Q as in F. Old vertices have degree three in Q, so their two-selected-neighbors condition is exactly that T induces maximum degree at most one in F. Conversely, this dissociation condition and the two implications for u and v suffice: an omitted root r automatically has both u and v selected. Thus even the set of feasible D does not depend on j in the indicated range.

If r is omitted, u,v are selected and |S|<=alpha+1, attained by any maximum dissociation set of F plus r. If r is selected and at most one of u,v is omitted, |S|<=alpha+1. If both are omitted, neither a nor b can be omitted and |S|<=beta+2, attained by a maximum dissociation set of K plus u,v. Taking the maximum and subtracting from |V(Q)| proves the formula including attainment.

### Proof of the matching formula

When a-u and v-b are unused, a matching contains at most one edge on u-r-v plus a matching of F. When exactly one endpoint edge is used, it can contain at most two path edges in total and its old matching avoids that endpoint. When both endpoint edges are used, it has exactly two path edges and an old matching avoiding both endpoints. These three bounds are attained for the first three cases by adding, respectively, u-r, {a-u,r-v}, or {u-r,v-b} to the relevant maximum old matching. This proves the claimed maximum. The open neighborhood of degree-two vertices other than r is {a,r,b}, an independent set in Q, so mu(B_r)=0.

If H has a perfect matching using ab, replace ab by a-u and v-b to obtain a matching of m+1 edges. If H has a perfect matching not using ab, add u-r. The order of Q is 2m+3, so m+1 is optimal.

For any subcubic graph, a maximum cut has induced maximum degree at most one on both sides: otherwise flipping a vertex with at least two same-side neighbors increases the cut. In particular alpha>=m and beta>=m-1. Thus d_j>m+1 if and only if both inequalities are equalities, with d_j=m+2. No matching assumption is needed for the two exact formulas above.

## New structural restriction on the remaining equality case

Suppose alpha=m, beta=m-1. Then ab is not a bridge of H: if it were, the two components of F have odd orders by the degree-sum identity (exactly one degree-two vertex in each), and their larger maximum-cut parts together give alpha>=m+1. Hence F is connected.

Consider a maximum cut of F among cuts putting a and b on the same side A, with other side B. Every nonterminal vertex has at most one neighbor on its own side, by the single-vertex flip argument. Let i_a,i_b denote the numbers of their same-side neighbors (0,1,2). Flipping both terminals is allowed, and, since they are nonadjacent in F, increases the cut by 2(i_a+i_b-2). Thus i_a+i_b<=2. If both are at most one, A,B are dissociation sets, so both have m vertices by alpha=m; B avoids both terminals, contradicting beta=m-1. Necessarily (i_a,i_b)=(2,0) or (0,2). Relabel so that a has both neighbors in A, b both in B.

The sets A-a and B are dissociation sets, with B avoiding both terminals. Their total size is 2m-1; the upper bounds m and m-1 force |A|=m+1, |B|=m-1. Put A0=A-{a,b}; its size equals |B|. The neighbors of a lie in A0 and have no same-side neighbors in K, since their one allowed same-side neighbor in F is a. Flipping both terminals preserves the cut size, and the same argument applies to the neighbors of b in B. In particular N_F(a) and N_F(b) are disjoint, so ab cannot belong to a triangle of H.

More strongly, **every maximum cut of K puts the two neighbors of a on one side and the two neighbors of b on the other**, and each of the four neighbors has no same-side neighbor in K. Indeed, the constrained cut just considered has exactly two cut edges incident to a,b. Every cut of K can be extended with a,b together so that at least two of the four terminal edges cross. If a cut of K exceeds the size of the restriction (A0,B), this extension contradicts constrained maximality. Thus (A0,B) is maximum in K. For any maximum cut of K, the better same-side extension cannot gain more than two terminal edges, and must therefore gain exactly two; it is a constrained maximum cut of F. The preceding argument then gives the asserted boundary partition and isolation.

Consequently K is connected. If its four boundary vertices were in multiple components, flipping a component containing a proper nonempty subset of those four vertices would preserve maximum cut size but violate the forced boundary partition (the only allowed assignments are the partition above and its global reversal). Any other component of K would have no neighbor at either terminal, contradicting connectedness of F.

These restrictions apply regardless of the perfect-matching assumption. They do not prove that the only equality case is K3,3 with an edge removed.

## Rejected proposed family

Replacing any *second* edge e of K3,3-ab by a chain of k>=1 diamonds does not yield an equality case. A diamond here has two nonadjacent degree-two ports and two adjacent degree-three interior vertices; connect ports in series and attach the two ends at the former endpoints of e. The graph K3,3-{ab,e} has a dissociation set of size four: if the edges share a vertex, take that vertex and the entire opposite part; otherwise take their four endpoints, whose induced graph consists of the two remaining cross edges. Choose also the two interior vertices of every diamond and no ports. This is a dissociation set of size 4+2k, exceeding half the order 3+2k. Thus the alpha equality fails. The original attempted half-order bound on the twice-deleted six-vertex block was false; do not use it as an expansion lemma.

## Lean verification and scope

[RootedFormula14.lean](../sims/RootedFormula14.lean) encodes the literal neighbor lists of Q, the complement of D as a characteristic function, and the two dissociation maxima by bounds and witnesses. With distinct exhaustive vertex lists and distinct neighbor lists of the simple graph these counts are exactly the graph cardinalities. The list-degree hypothesis is precisely the degree sequence of F. The proof establishes the equivalence of the local constraints, the maximum omitted cardinality and its attainment, the minimum selected cardinality and its attainment, invariance under j=0,1,2, and the numerical equivalence given the two lower bounds and perfect-matching value. No graph-specific enumeration, native_decide, or sorry is used. Lean 4.36.0-rc2 passed locally with --trust=0 --error=hasSorry -DwarningAsError=true; printed axioms are propext, Quot.sound, and (for the final arithmetic lemma) Classical.choice. The maximum-cut and matching arguments are separately proved in prose; they have not been formalized in this file. The theorem is not a formalization of all of WOWII 395a.

CI input commit: https://github.com/FlareZ123/sniper/commit/e5fab3ff5dd9b6b11caad1fbce07dc5495c90ac7; push-filtered workflow on ci/agent14. Independent peer audit of this new companion remains pending. Earlier original-question novelty/priority hold is unchanged.
