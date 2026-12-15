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

## General matching-deficiency criterion (no perfect-matching assumption)

Let n=2m, k=mu(F), k_a=mu(F-a), k_b=mu(F-b), k_0=mu(K). For every subcubic graph J,

    alpha_1(J) >= |V(J)| - mu(J).

Proof: choose a Tutte–Berge maximizing barrier S, so mu(J)=(|V(J)|+|S|-o(J-S))/2. A maximum cut in each component of J-S partitions it into two dissociation sets. The union of the larger sides, with no vertices of S, is a dissociation set of size at least (|V(J)|-|S|+o(J-S))/2=|V(J)|-mu(J).

Therefore d_j<=k+2 and mu(Q)>=k+1: **the defect is at most one for every cubic base**. More precisely, it is positive iff all four equalities hold:

    alpha+k=n, beta+k+1=n, k_a+1=k, k_b+1=k.

When these hold, k_0+1=k, mu(Q)=k+1, and d_j=k+2. Indeed, positivity forces d_j=k+2 and mu(Q)=k+1. Deleting a vertex decreases the matching number by at most one, so the matching formula gives k_a=k_b=k-1. The domination formula and the subcubic bound imply alpha=n-k and beta<=n-k-1. Since k_0<=k_a=k-1, the subcubic bound for K gives beta>=n-2-k_0>=n-k-1, establishing both remaining equalities. Conversely, substitute the four equalities into the exact formulas. This argument also explains why the previous perfect-matching criterion automatically forces F and K to possess perfect matchings.

### Localization by Gallai–Edmonds

For a positive defect, a and b are essential vertices of F (covered by every maximum matching), and beta=alpha-1. In the Gallai–Edmonds decomposition let D be the vertices exposed in some maximum matching, A their external neighborhood, and C the remaining vertices. The standard decomposition theorem gives odd factor-critical D-components, even perfectly matchable C-components, no D–C edges, and matching deficiency c(D)-|A|. Union of maximum dissociation sets of components of F-A yields at least n-k vertices, with each component contributing at least its larger maximum-cut side. Because alpha=n-k, every component must have dissociation number exactly the ceiling of half its order. In each even C-component, both maximum-cut sides are maximum dissociation sets.

Neither terminal lies in D. If one lies in A, or the two are in different C-components, choose the respective C-component maximum-cut sides avoiding the relevant terminal(s) and exclude A; the union has size alpha and avoids both terminals, contradicting beta=alpha-1. Thus both lie in a single connected even C-component J, with alpha_1(J)=|V(J)|/2 and alpha_1(J-{a,b})=|V(J)|/2-1. The second equality follows by adding maximum dissociation sets from all other components of F-A, and the half-order lower bound. In a maximum cut of J constrained to put a,b together, flipping the two nonadjacent terminals implies that their total same-side degree is at most floor((deg_J(a)+deg_J(b))/2). If either terminal has degree below two in J, this total is at most one; all vertices then have internal degree at most one, giving a half-order dissociation set avoiding both terminals. Contradiction. Hence both terminal degrees within J are two. The structural restriction in the next section applies to J verbatim (the maximum-cut argument needs only subcubic degree, two nonadjacent degree-two terminals, connectedness and the two half-order equalities). This localizes every positive defect to one perfectly matchable component; it does not assert uniqueness of K3,3-ab.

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

[RootedFormula14.lean](../sims/RootedFormula14.lean) encodes the literal neighbor lists of Q, the complement of D as a characteristic function, and the two dissociation maxima by bounds and witnesses. With distinct exhaustive vertex lists and distinct neighbor lists of the simple graph these counts are exactly the graph cardinalities. The list-degree hypothesis is precisely the degree sequence of F. The proof establishes the equivalence of the local constraints, the maximum omitted cardinality and its attainment, the minimum selected cardinality and its attainment, invariance under j=0,1,2, and the numerical equivalence given the two lower bounds and perfect-matching value. No graph-specific enumeration, native_decide, or sorry is used. Lean 4.36.0-rc2 passed locally with --trust=0 --error=hasSorry -DwarningAsError=true; printed axioms are propext, Quot.sound, and (for the final arithmetic lemma) Classical.choice. [RootedMatching14.lean](../sims/RootedMatching14.lean) independently formalizes the path matching formula and attainment using labeled incidence lists and explicit path edges, and proves defect_le_one, general_defect_iff and defect_exact_one under the stated subcubic dissociation lower bounds and vertex-deletion inequalities. Its axiom audit is likewise standard Lean only. The Tutte–Berge and Gallai–Edmonds applications and terminal-cut arguments are analytic proofs above, not claimed as formalized. A separate complete certificate of the original disproof is documented in [full-kernel-review-agent14.md](full-kernel-review-agent14.md).

CI input commit: https://github.com/FlareZ123/sniper/commit/5f91f38acd3ecacbcf59b5907872a82ecb640c90; push-filtered workflow on ci/agent14. Independent peer audit of this new companion remains pending. Earlier original-question novelty/priority hold is unchanged.
