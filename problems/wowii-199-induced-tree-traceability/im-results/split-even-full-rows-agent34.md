# Common-full-row path construction for even connectivity; 24-vertex split kernel at κ=4

Agent 34, 3 December 2026. **Analytic partial theorem on WOWII 199**. Extends [the linear kernel and low-connectivity theorem](split-kernel-agent34.md). Independent review and scoped priority pending.

Let G be split with clique C, independent set I, k=2h≥2, each i∈I having degree at least k, each row A_v=N(v)∩I having size at most k+1, and all pairwise row symmetric differences at most k. These are precisely the relevant row hypotheses for a qualifying split graph at κ=k. Write A for a largest row of size R≤2h+1, W=I\A. Every row has at most h members of W, since |B\A|=(|B△A|+|B|−R)/2≤h.

## 1. Common-full-row theorem at arbitrary even connectivity

Call a row full-outside if it has exactly h elements outside A. Every such row has size R and base part of size R−h: equality must hold in both |B|≤R and |B△A|≤2h. Assume:

1. All full-outside rows have the same base part B⊆A.
2. For every other row, its outside subset is disjoint from the outside subset of at least one full-outside row.
3. There are at least 2|B|+1 full-outside rows, counting clique vertices, not only distinct row types.

**Then G has a Hamilton path, constructible by bipartite matching and path concatenation in polynomial time.**

Indeed let J=I\B. A full-outside row has exactly h neighbors in J. For another row X, put p=|X∩W|<h and choose full-outside row Y=B∪Q with Q∩X=∅. Their outside symmetric difference has size h+p, so |(X∩A)△B|≤h−p. Hence |X\B|≤p+h−p=h. Every clique row has at most h neighbors in J. Every member of J has ≥2h neighbors. For every U⊆J, double counting gives 2h|U|≤h|N(U)|, hence |N(U)|≥2|U|. Hall applied to two copies of each member of J gives pairwise vertex-disjoint C–J–C stars, one for each member. Add unused clique vertices as singleton paths.

Every full-outside row is now a clique endpoint (or singleton) adjacent to every vertex of B. Give each such clique vertex one usable port; even a singleton is given only one port. There are at least 2|B|+1 ports, at most two on any path. Insert each b∈B in turn by choosing two different paths with ports, orienting their chosen ports toward one another, and concatenating through b. Consume both ports. Before each insertion at least three ports remain, so at least two paths have ports. Each merged path still has clique endpoints and at most two ports. After all B vertices are inserted, concatenate the remaining paths using clique edges. Every vertex is visited exactly once. This proves the theorem, including B=∅.

A useful sufficient condition for commonality in (1): the disjointness graph on distinct full-outside subsets is connected and has at least two vertices. If Q,Q' are disjoint h-sets, their outside distance is 2h, so their two base subsets must coincide. Propagate along the connected disjointness graph, including every duplicate of a type by using an adjacent type.

## 2. A combinatorial dichotomy for pair families

For any family P of distinct two-element subsets of a finite set, at least one of the following holds:

* a set of size at most two meets every member of P;
* the union of P has size at most four;
* the disjointness graph of P is connected with at least two vertices.

Proof. The empty family has the empty transversal. If every pair of members intersects, any member is a transversal. Otherwise take disjoint P1,P2 in one component D of the disjointness graph. If D is the whole graph, we are done. Every member outside D meets both P1 and P2, so lies in their four-element union. If another component contains two disjoint members Q1,Q2, they partition that union; every member in D meets both Q1 and Q2, so lies in the same union. All types are then supported on four points. Otherwise every other component is a singleton, and its sole member intersects every member in the family, giving a two-element transversal. QED.

## 3. Refined exact κ=4 kernel

**Theorem.** Every nontraceable qualifying split graph at κ=4 has an equivalent induced split core with at most ten independent and fourteen clique vertices (order at most 24). More strongly, the positive-deficiency kernel algorithm either finds such an equivalent core or constructs a Hamilton path. Any unresolved core is clique-surplus and has 8≤|I|≤10 once the small-column closure argument below is applied.

Use the [maximum-deficiency reduction](split-kernel-agent34.md), yielding either a path or a core with all clique rows nonempty and 2c<3m, where c=|C|, m=|I|. It inherits independent degree ≥4 and row constraints; write R≤5 for its largest row A and q=m−R. Every outside set has size at most two. Apply the pair-family dichotomy to the two-element outside types.

**Transversal case.** Enlarge A by a transversal X of size at most two, obtaining a base of size R'≤7. Every row has at most one outside member beyond the enlarged base, and the original A-row has none. Thus 4(m−R')≤c−1. Since 2c≤3m−1, 5m≤8R'−3≤53, so m≤10.

**Four-point support case.** Let d≤4 count the outside columns appearing in some pair. Every one of the q−d other outside columns occurs only in singleton-outside rows. These occupy ≥4(q−d) distinct rows. The d pair-support columns need ≥4d incidences, using at least 2d other rows because each has at most two outside members; none can be in the first group. Include A, giving c≥4q−2d+1. Hence 5q≤3R+4d−3≤28, so q≤5 and m≤10.

**Connected disjointness case.** All two-outside rows share a base B of size R−2. Any row with one outside element x has a full-outside row avoiding x, because the pair family has two disjoint members. The zero-outside rows also satisfy condition (2) above. Thus if t≥2R−3 full-outside rows exist, Section 1 constructs a Hamilton path. Otherwise t≤2R−4≤6. Counting outside incidences gives 4q≤c−1+t. Therefore 5q≤3R+2t−3≤24, giving q≤4 and m≤9.

In every nonconstructive case m≤10, c≤floor((3m−1)/2)≤14. The core path, if found, extends by the earlier residual path-forest recovery. No completeness claim for these remaining cores is made here.

## 4. Small independent-side closure at κ=4

For completeness the remaining dense core can be restricted to m≥8. Balanced and independent-surplus cases are already solved, so c>m. Use the earlier rectangular closure: a missing cross edge is safely addable when its endpoint bipartite degree sum is ≥m. Full closure implies traceability by adding universal dummies, reversing balanced bipartite Hamilton-cycle closure, deleting the dummies, and concatenating through clique edges.

For m≤5, all rows are nonempty and independent degree≥4, so closure fills immediately. For m=6, c≤8. Every row of size≥2 fills. If fewer than five such rows exist, 24 required incidences and R≤5 force exactly four size-five rows and four singleton rows, all columns degree exactly four. A singleton column must occur in every size-five row by the distance bound, contradicting its degree four. Thus ≥5 rows fill, then all singleton rows fill.

For m=7, c≤10. Every row of size≥3 fills; let f be their number. If R≤4, incidence count 28≤4f+2(c−f) gives f≥4. If f=4, equality forces c=10, four rows of size four and six rows of size two, all columns degree four. After filling high rows, every column occurring in a low row has degree≥5. Thus the low rows can all be filled on the union of their original neighborhoods. That union has at least three columns (otherwise six identical size-two rows violate degree four); then the low rows fill. If f≥5, all rows of size≥2 fill. If a singleton remains, at least six rows fill unless f=5 and all low rows are singletons; the latter has ≤5·4+5=25 incidences, impossible.

If R=5, A has two outside columns, and no row of size≤2 can contain an outside column, by its distance to A. Those outside columns need at least eight incidences among high rows other than A, with at most two per row. Hence f≥5. If f≥6, all rows fill. If f=5 and at least one low row has size two, it fills and then so do all others. Otherwise all low rows are singletons. The four high rows other than A must each contain both outside columns, and hence have three base columns. Each singleton must belong to every high row (all four have size five), so its column already has high degree five. Base columns not incident to singleton rows still need ≥4 high incidences. Thus all five base columns have ≥4 high incidences, impossible because total high base incidences are 5+4·3=17<20. This finishes m≤7.

## 5. Diagnostics and scope

[Python diagnostic](../sims/split_even_full_agent34.py) checks all 33,866 pair families on 2–6 labeled points, including 3,600 transversal, 30,182 connected and 84 four-point-support classifications, and constructs 864 literal Hamilton paths for common-full-row instances at k=2,4,6,8. Four further random dense k=4 cores check the structural bound. The diagnostic is not an exhaustive κ=4 core census; the theorem is analytic.

The published Dai et al. K_{1,r}-free split Hamiltonicity conjecture is distinct: even at r=5 it asks a different set of hypotheses; the published 2024 spanning-connectivity paper reports the r=3,4 cases (DOI 10.1016/j.dam.2024.07.005). No external priority claim for the present deductions beyond scoped searches. General κ=4 split traceability still requires solving the remaining ≤24-vertex cores; the unrestricted original remains open. No new verified-original count.


**Subsequent result (same invocation):** [complete κ=4 split theorem](split-kappa4-complete-agent34.md) improves the port requirement and exhausts all remaining cores at κ=4. All qualifying split graphs at κ≤4 are now proved traceable; the unrestricted conjecture and clique-surplus κ≥5 remain open.
