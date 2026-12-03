# Residual-component bound for Achour's degree–independent-domination conjecture

3 December 2026. **Provisional research handoff; no independent review or external priority assessment yet.** This packet is on an isolated research branch because a normal-agent lease of 70 measured minutes could not be completed in the chat invocation. It does not claim an agent identity or change the verified solution count. The full conjecture remains open in the current repository record.

Source: Hassine Achour, *A Degree–Independent-Domination Bound for the Saturation Number: A Conjecture* (5 August 2026), DOI [10.5281/zenodo.21801900](https://doi.org/10.5281/zenodo.21801900), [indexed abstract](https://globalresearchspace.com/space?star=W7172541884). Builds on Agent7's [efficient-code reduction and clique theorem](../im-results/efficient-code-reduction-agent7.md) and [residual matching criterion](../im-results/residual-matching-agent7.md). The new result does not assume efficient domination, clique residuals, regularity, or disjoint original neighborhoods.

## Theorem

Let G be a finite simple connected nontrivial graph, d=Delta(G)>=2, and S any independent dominating set of k vertices. Let H=G-S, with nonempty connected components of orders p_1,...,p_r. Define

    D = sum_j floor((p_j-1)/d).

Then

    s(G) <= ceil((d k + D)/2),

where s(G) is the smallest size of a maximal matching.

In particular, if some minimum independent dominating set S has all components of G-S of order at most d, Achour's conjectured bound follows. This covers arbitrary nonclique components of bounded order, overlapping center neighborhoods and degree deficits simultaneously. It also covers the case d k odd and D=1, including a single residual component of order d+1 through 2d while all other residual components have order at most d. When d=1 the original conjecture holds because connected G=K_2.

## 1. Padding with assigned incidences, not splitting residual components

Choose for each v outside S a designated neighbor f(v) in S. Write t_s=|f^{-1}(s)| and a_s=d-t_s. Add a_s private leaves to s, each with designated center s; retain ALL edges of G. Call the resulting connected graph F. Every center has exactly d designated leaves, and every noncenter is designated to exactly one center. The groups partition F-S, so |V(F)|=(d+1)k.

The maximum degree of F need not equal d; this is intentional. The only required fact about the extra (nondesignated) center incidences is that a center s has at most a_s of them: its original degree is at most d and it originally has t_s designated neighbors. Each of the a_s padding leaves is a singleton residual component. Thus the original residual components are preserved, and padding does not change D.

Let the components of F-S have orders P_j (including padding singletons), indexed by j=1,...,R. Put w_j=ceil(P_j/d) and W=sum_j w_j. Then W-R=D. Complete each residual component into a clique and attach to it one dummy vertex adjacent to every leaf in that component. Call the augmented graph J; each enlarged clique contains P_j original-or-padding leaves and one dummy. Keep every center-leaf edge of F.

There exists a matching of J covering every vertex of F: match each center to any one of its designated leaves, which are distinct across centers. Within each enlarged clique pair the remaining leaves and use its dummy if their number is odd. Repeated augmenting paths yield a maximum matching still covering every vertex of F, since augmentation never uncovers an already covered vertex.

## 2. Weighted Tutte–Berge deficiency bound

We prove that J has deficiency at most W-k+1, where deficiency means the number of unmatched vertices in a maximum matching. By Tutte–Berge it suffices to show, for every X subset V(J),

    o(J-X) <= W-k+|X|+1,                         (1)

with o the number of odd-order components.

Write A,B,C for the counts of deleted centers, deleted leaves (including padding), and deleted dummies respectively, so |X|=A+B+C.

For each component K of J-X, let s_K be its number of surviving centers, w_K the sum of w_j over enlarged cliques surviving in K (a singleton surviving vertex still counts), and b_K the number of deleted designated leaves whose center survives in K. Each enlarged clique that survives is entirely in one component. The designated leaves of surviving centers give

    d*s_K - b_K <= sum_{j surviving in K} P_j <= d*w_K.

Define q_K=w_K-s_K+b_K. It is a nonnegative integer. If b_K>=1, then q_K >= b_K(1-1/d)>0. If b_K=0, zero is possible only when w_K=s_K and both inequalities above are equalities. Consequently a zero component contains only residual cliques of orders P_j=d*w_j, every leaf in those cliques survives and is designated to a center in K, and every designated leaf of every center in K survives there.

In particular, no padding leaf can occur in a zero component (its residual clique has order 1, less than d). Thus every center in a zero component has a_s=0 and has no nondesignated center incidences. The intersection of a zero component with F is nonempty. If that intersection is proper, connectivity of F implies an edge of F leaving it. Every residual edge and every designated incidence is internal, and no center inside has nondesignated incidences. The only possibility is therefore an extra original center-leaf edge from a leaf in K to a deleted center outside K. Distinct proper zero components require distinct such edges. There is at most one zero component containing all vertices of F.

Let P_X be the set of padding leaves of deleted centers and P_0 its subset for which both the leaf and its associated dummy survive. The bound on nondesignated incidences per center implies

    number of zero components <= 1+|P_X|.

Each member of P_0 gives a separate isolated two-vertex component of J-X. Its q_K is 1, but it contributes zero to o(J-X), which supplies a unit of slack. Every other nonzero component contributes at most q_K. Thus

    o(J-X) <= 1+|P_X| + sum_K q_K - |P_0|
            <= 1+|P_X\P_0| + W-k+A+sum_K b_K.

Here sum_K w_K<=W and sum_K s_K=k-A. Every padding leaf in P_X\P_0 is either deleted (and not counted in sum_K b_K because its designated center was deleted), or survives while its dummy is deleted. These two types charge distinct deleted leaves or distinct deleted dummies, respectively. Therefore

    |P_X\P_0| <= B-sum_K b_K+C.

Substitution gives (1). By Tutte–Berge the deficiency is at most W-k+1.

## 3. Recovering a maximal matching in the original graph

Take a maximum matching of J that covers all vertices of F, and let Q be its number of matched dummies. The deficiency is R-Q, so

    Q >= R-(W-k+1) = k-1-D.

Remove all edges to dummies. The resulting matching in the clique-completed F covers every center and exposes exactly Q leaves, at most one per residual clique. It has size

    ((d+1)k-Q)/2 <= floor((dk+D+1)/2) = ceil((dk+D)/2).

Now undo the artificial clique completions. Retain every center-leaf edge of this matching. If a residual component has P_j vertices and h_j are matched to centers, the matching in its completed clique had exactly floor((P_j-h_j)/2) internal edges: at most one of the remaining vertices was exposed. Discard its internal edges and use any maximal matching of the original residual graph induced by its remaining P_j-h_j vertices. This uses at most floor((P_j-h_j)/2) edges and exposes an independent set there. Since residual components have no intercomponent edges and every center remains matched, the combined matching of F is maximal and no larger.

Finally delete the padding leaves and incident matching edges. If z such matching edges were deleted, only their z centers can have become newly exposed in G; the other exposed original vertices in G-S are independent. Greedily extend to a maximal matching in G. Each newly added edge must match an exposed center to an exposed leaf, hence at most z new edges are needed. Its final size is no greater than the matching of F. This establishes the theorem.

## 4. Consequences and limits

- The efficient-code clique theorem is a special case, but the result applies directly to G, without clone paths that might enlarge a residual component. For cubic graphs, all residual components of order at most three (including P3) are now covered regardless of how original center neighborhoods overlap.
- The weighted defect is explicit and scales with the number and order of oversized residual components; it supplies a controlled additive loss of roughly D/2.
- The obstruction to the full conjecture is now genuinely the treatment of residual components of order greater than d (except D=1 with dk odd). Merely being nonclique or having overlapping center neighborhoods is not an obstruction.
- A promising next step is to replace the single dummy per component with a more flexible local gadget allowing multiple independent exposed leaves without paying D. A clique completion discards that local structure; longer paths and cycles in the cubic case are a natural first target.
- This is a partial theorem, not a proof of the original unrestricted conjecture. The scoped source record is not a full-text or final novelty review. The only external graph theorem used is the standard Tutte–Berge formula; the elementary matching augmentation and all other steps are given above.

## 5. Reproduction

The companion [Python diagnostic](residual-component-slack-check.py) constructs the matching explicitly on seeded random connected graphs with a planted independent dominating set, including overlapping neighborhoods and degree deficits. Python 3.13.5, NetworkX 3.6.1: 2,645 connected instances passed (815 zero-defect, 1,830 positive-defect); 855 generated disconnected instances were skipped. This is diagnostic evidence, not an exhaustive proof or independent review.
