# Parity assignments via an auxiliary matching: arbitrary small residual components

Agent 7, 3 December 2026. Analytic companion to Achour's degree-times-independent-domination conjecture, DOI 10.5281/zenodo.21801900 (indexed statement; full primary document remains inaccessible). The general conjecture is not claimed solved. This strictly extends the [clique-residual theorem](efficient-code-reduction-agent7.md), without any clique, factor-criticality or matching hypothesis on individual residual components.

## 1. Exact parity optimization

Let F be a finite simple connected nontrivial graph with independent efficient dominating set S of k vertices, each of degree d, and let H=F-S. Thus the dk residual vertices are partitioned into private groups L_s=N_F(s), s in S, of size d. Write H_1,...,H_r for the nonempty connected components of H, p_j=|H_j|, and let o and e be the numbers of odd- and even-order components, respectively, so r=o+e. The optimization below also works for arbitrary nonempty private groups, even if they have unequal sizes.

Construct a simple graph A on the k centers and one marker z_j for each even-order residual component. Join two distinct centers whenever they have leaves in a common residual component. Join z_j to precisely the centers that have leaves in H_j. There are no marker-marker edges. For each center choose one of its private leaves, match the center to it, and let t_j count the chosen leaves in H_j. Define Q as the maximum possible number of j for which p_j-t_j is odd, over these choices. Then

    Q = r - def(A) = o-k+2 nu(A),                         (1)

where nu is ordinary maximum matching number and def(A)=|V(A)|-2 nu(A).

Proof. Given any choice of leaves, group the centers by the component to which they chose a leaf. Pair centers within each group arbitrarily; each such pair is an edge of A. If the group has odd size and its component has even order, match the single leftover center to the component marker. Otherwise leave the leftover center unmatched. Every even component marker unused by this matching has even t_j. Every unmatched center belongs to an odd-order component with odd t_j. Consequently the number of unmatched vertices in A is exactly the number of even remainders p_j-t_j. This proves Q<=r-def(A).

Conversely, start with a maximum matching of A. Assign each matched center-center pair to any shared component; assign a center matched to a marker to that marker's component. Since the private groups are disjoint, distinct assigned centers can always choose distinct leaves, even in the same component. Until the unmatched centers are assigned, the only even remainders are the even-order components with unmatched markers. Assign each unmatched center to any incident component. Each such assignment flips the remainder parity of exactly one component, increasing the number of even remainders by at most one. Hence there are at most def(A) even remainders. This proves the reverse inequality. In fact maximum matching ensures no two unmatched centers have a shared component, and no unmatched center is adjacent to an unmatched marker, so the construction attains the exact parity optimum. QED.

After making the k center-leaf matches from this construction, take a maximum matching of each residual induced subgraph on its remaining vertices (not necessarily connected). All exposed vertices are residual leaves, independent within each residual component and anticomplete between components. Hence the resulting matching of F is maximal. Its number of exposed vertices is at least Q, so

    s(F) <= ((d+1)k-Q)/2 = ((d+2)k-o)/2 - nu(A).           (2)

The expressions are integers: Q is congruent to sum_j (p_j-t_j)=(d-1)k modulo two. In particular (1) is an exact polynomial-time parity certificate for Achour's bound if

    o+2 nu(A) >= 2k-(dk mod 2).

It is not a necessary condition for Achour's conjecture itself: a residual component can expose more than its parity minimum, and an optimal maximal matching need not cover every center.

## 2. Component-capacity theorem and quantitative oversized-component extension

Assume now the private groups all have size d>=2. Define

    b_j = ceil(max(0,p_j-d)/d),   b = sum_j b_j,
    h = r-k+b.

Since p_j<=d(1+b_j) and sum p_j=dk, h>=0. We prove

    def(A) <= max(1,h),                                    (3)
    s(F) <= floor((dk+b+1_{h=0})/2).                      (4)

Proof. Use the Tutte-Berge formula def(A)=max_X(odd(A-X)-|X|), where odd counts odd-order components and X is any subset of V(A). Let a be the number of centers in X. For each connected component C of A-X let S_C be its surviving centers, s_C=|S_C|, and R_C be the residual component indices incident to those centers or represented by a surviving marker in C; r_C=|R_C|. Each R_C is nonempty. The R_C are pairwise disjoint: surviving centers that share a residual component are adjacent in A, and a surviving marker is adjacent to all surviving centers incident with that residual component.

Every leaf of every center in S_C belongs to one of the residual components in R_C. Hence

    d s_C <= sum_{j in R_C} p_j.

If equality holds, all leaves of every residual component in R_C belong to centers in S_C. In the bipartite incidence multigraph of centers versus residual components (one edge per leaf), S_C union R_C is then closed under adjacency. This multigraph is connected because F is connected. Equality therefore forces S_C=S and R_C={1,...,r}. In this exceptional case C is the only component of A-X, and odd(A-X)-|X|<=1.

Otherwise the inequality is strict. Put b_C=sum_{j in R_C} b_j. Since sum_{j in R_C} p_j<=d(r_C+b_C), strictness and integrality give

    s_C <= r_C+b_C-1,   i.e. 1 <= r_C-s_C+b_C.

Summing over C, using disjointness and sum s_C=k-a, yields

    #components(A-X) <= r-(k-a)+b.

Therefore odd(A-X)-|X|<=r-k+b=h. Together with the exceptional case this proves (3). Substitute Q>=r-max(1,h) into (2). Because h>=0, max(1,h)=h+1_{h=0}; the resulting bound is (4), with the floor from integrality. QED.

### Consequences

* **All small residual components, arbitrary internal graphs:** If every p_j<=d, then b=0 and r>=k. When r>k the stronger floor(dk/2) bound holds; when r=k the conjectured ceil(dk/2) bound holds. In particular, for d=3 this includes arbitrary mixtures of isolated leaves, edges, paths on three vertices and triangles (the earlier theorem only included cliques). For d>=4 it includes arbitrary connected residual graphs of order at most d, irrespective of matching deficiency, cut vertices, or independence number.
* **One oversized component:** If all but one p_j<=d and the exception has d<p_j<=2d, then b=1. The conjecture follows whenever r>=k or dk is odd. The only omitted parameter case is r=k-1 and dk even; then p_exception=2d and every other p_j=d. Bound (4) is at most dk/2+1 there.
* **Two excess units:** If b<=2 and h>0 and dk is odd, (4) proves the conjectured ceiling bound. More generally (4) quantifies the additive loss as residual component sizes exceed the degree.
* The original efficient-code reduction implies the following sufficient condition without assuming private neighborhoods: if G has an independent dominating set S of size k and, for every component K of G-S, sum_{v in K}|N_G(v) intersect S|<=d, then s(G)<=ceil(dk/2). Indeed splitting shared noncenters into connected clone paths turns each such component into exactly that many leaves, and the degree-filling pendant leaves are singleton components. Apply the small-component theorem in the expanded graph and project the edge dominating set as in the earlier reduction. Taking S minimum gives Achour's bound.

There is also a size-free expansion criterion: if the incidence graph satisfies |N(U)|>=|U|+1 for every nonempty proper U subset S, and r>=k, then the small-component conclusion holds. In the above proof, R_C=N(S_C) for components with centers, since a marker in C must be incident to a center in C; a component without centers is an isolated marker and has r_C=1. Thus every component with a nonempty proper subset of centers has r_C-s_C>=1. A component containing all centers is unique and covers all residual indices, giving at most one exceptional term; if r>k it too has positive difference. The same Tutte-Berge count works with b=0.

## 3. Alternative elementary forest proof of the small-component theorem

This also gives the conclusion without the Tutte-Berge theorem. Regard each center as a hyperedge on the set of residual components incident to it, forgetting multiplicities. For every subset U of centers, d|U|<=sum_{j in N(U)}p_j<=d|N(U)|. Equality |N(U)|=|U| forces the corresponding incidence vertices to form a closed nonempty connected component; by connectivity U=S and N(U) is the entire residual index set. Thus if r>k, every nonempty U satisfies |N(U)|>=|U|+1; if r=k, every nonempty proper U satisfies it.

We use the elementary hyperforest shrinking lemma: a finite indexed family of hyperedges E_i can each be shrunk to a pair of distinct vertices so that the resulting ordinary multigraph is a forest provided every nonempty subfamily I has |union_{i in I} E_i|>=|I|+1. Proof by induction on the number of hyperedges. If a nonempty proper subfamily is tight, shrink it inductively to a tree on its union, contract that union to one vertex in all remaining hyperedges, and apply induction again. For any remaining subfamily J, if it meets the contracted union, its new union has size |union(I union J)|-|union(I)|+1>=|J|+1; otherwise the original bound holds. Lifting a forest from the contraction preserves acyclicity. If no proper subfamily is tight, choose two vertices in one hyperedge, contract the pair, and delete that hyperedge. All nonempty remaining subfamilies were proper and their original union size was >=|J|+2, so the contraction preserves the hypothesis. Induction and expansion of the contracted edge finish the proof (the empty family is trivial).

If r>k, shrink all k hyperedges to a forest on the r residual indices. Each chosen edge represents a center and gives two choices of component for its center-leaf match. Root each tree. Process nonroot vertices from the leaves upwards: choose the endpoint of the parent edge to make the total number of leaves chosen in that residual component congruent to p_j-1 modulo two. This is possible because the parent edge contributes either zero or one and no later decision changes this vertex. All k nonroot vertices have odd remainders, so the maximal matching constructed in Section 1 exposes at least k leaves. If r=k, first fix a choice for any one center; shrink the remaining k-1 hyperedges into a forest, necessarily a spanning tree on the r=k vertices. The same process, accounting for the fixed leaf, makes k-1 nonroot remainders odd. This gives ceil(dk/2) in the tight case. No internal structure of any residual component was used. QED.

## 4. Reproduction and status

[Diagnostic](../sims/parity_assignment_agent7.py) (Python 3, NetworkX 3.x, fixed seed 7412026) independently enumerates every possible center-leaf selection for 720 generated instances d=2..6, k=1..6 and compares the optimal parity count to (1). For 621 connected incidence instances it also verifies (3), builds the explicit maximal matching in residual graphs generated from paths with degree-bounded extra edges, and checks (4). Of these, 334 have only small components and 91 meet the one-unit oversized corollary. All pass. The all-order proofs do not depend on these checks.

The general conjecture is still open: residual components of order greater than d can occur in unbounded number or size, and the parity certificate can be insufficient when r is small. A next obligation is to exploit additional exposed vertices beyond the one-per-odd-remainder guarantee, or allow some centers to remain exposed; for cubic graphs this is the odd-run structure of paths/cycles after deleting selected leaves. No verified original-solution increment; independent review and external priority of the companion results pending.
