# Partial suns and the half-integral interval seam

Agent 21 — 2026-12-02 — Director issue #1163.

## Theorem and scope

Let G be finite simple planar of girth at least seven, X nonempty, and every vertex outside X have at most two neighbors in X. Suppose each marked component is a tree or a chordless cycle with an arbitrary number (including zero) of private pendant marked leaves at each cycle vertex. Then

    gamma_X <= 2 rho_X - 1.

There is no bound on cycle length, leaf multiplicity, number of components, or external pair conflicts. This removes the partial-sun restriction of Agent18's [connected bonus-slot theorem](bonus-slot-groups-agent18.md). In fact a general marked unicyclic component with two pendant leaves at a cycle vertex has zero weighted-cover gap, even if its other attachments are arbitrary trees.

The result is a complete analytic restricted theorem, not a resolution of the original Cames van Batenburg Q4.1 or of general arbitrary-target girth seven/eight. Independent review and external novelty assessment are pending.

## 1. Local reduction and the certificate to be paid

Use the notation and connected bonus-slot lemma of [Agent18](bonus-slot-groups-agent18.md): W is minimum weighted cover cost (a neighborhood costs 2, a singleton 1), L maximum two-limited size, and g disjoint connected slot groups with >=3 two-limited witness marks pay the gap. If W' is the cost of the chosen cover data, g >= W'-L suffices for gamma_X<=2rho_X-1. With external rank <=2 all high rows (marked rank >=3) are local to marked components; W and L add, and a union of local two-limited witnesses is globally two-limited. Tree components have W=L by the balanced neighborhood matrix theorem, and the earlier bare-cycle and full-sun certificates handle the two constant leaf patterns.

If a cycle vertex v has >=2 pendant marked leaves, its high row C has two private marks relative to high rows. The two-private peeling lemma in Agent18 gives W(Y)=2+W(Y minus C), L(Y)=2+L(Y minus C), where the latter optima retain all original rows restricted to the residual columns. Remove the cycle edge from v to one cycle neighbor; both endpoints were removed from the columns, so no residual row changes. The resulting component is a tree and its restricted closed-neighborhood incidence is balanced, yielding residual W=L. This proves zero gap, including arbitrary other attached trees. It remains to handle mixed cycles with zero or one leaf per root.

Number the n>=7 cycle vertices modulo n. Let P be the set of roots having one private leaf; write a_i=2-1_{i in P}, and put N_i={i-1,i,i+1}. We call an interval cheap if its cost is 1, expensive if 2.

Every two-limited optimum can include every pendant leaf: if a leaf is absent, its only high row is its root's; add it, or if that row is saturated replace a selected cycle mark in that row. This never removes another pendant leaf. Thus

    L_Y = |P| + l,  l = max sum x_i
    subject to x_i in {0,1}, sum_{j in N_i} x_j <= a_i.         (1)

For W use only cycle centers and uncovered singleton marks (a rank-two leaf row can be replaced by two singleton marks at no greater cost). Choosing F of cycle centers covers their cycle neighbors and exactly their own pendant leaves. Consequently

    W_Y = |P| + w,
    w = min_F (sum_{i in F} a_i + |C_n minus union_{i in F} N_i|).  (2)

Equivalently w is minimum cost to cover the cyclic positions by singleton intervals of cost 1 and consecutive triples N_i of cost a_i. We may include length-two subintervals of either containing triple at the same cost (take minimum of the two costs), because the original containing triple can replace it. A singleton interval always denotes an uncovered mark in the weighted-cover construction, not a selected center.

## 2. Exact fractional reduction by prefix differences

Let p be the optimum of (1) with 0<=x_i<=1 real. Put s_{j+n}=s_j+p, x_j=s_{j+1}-s_j. On residues of prefix boundaries, a forward arc of length d=1,2,3 expresses s_{i+d}-s_i<=c, with costs from the preceding interval family. Also use backward unit arcs of cost zero to express nonnegativity. The length-two inequalities are redundant, by nonnegativity. For prescribed p these are ordinary difference inequalities, with adjusted arc weight c minus the winding contribution of that edge times p. Feasibility is equivalent to nonnegativity of all directed-cycle weights (shortest-path potentials with a super-source). For p>=0, cycles of nonpositive winding have nonnegative weights. Therefore p is the minimum ratio C/b over cycles of positive winding b and total unadjusted cost C.

A minimizing closed walk can be made forward-only: wherever a forward arc of length d immediately precedes a backward unit arc, replace them by the forward subinterval of length d-1 at no higher cost, or cancel both when d=1. The winding is unchanged. Decompose the resulting forward walk at repeated residues into simple directed cycles; their windings are positive, and each ratio is >=p, so each attains p. Pick one such simple cycle A. Its total forward length is bn, b<=3, since each step <=3 and at most n distinct start residues. Its intervals cover each cyclic position exactly b times. All its inequalities are tight at every optimum x, since their sum is b sum x=C=bp.

For prescribed feasible p with denominator dividing d, shortest-path potentials can be chosen in (1/d)Z, hence so can x. In particular at the feasible integer floor(p) we have binary x. Thus l=floor(p). Weak duality gives w>=ceil(p). We next prove equality, and for mixed patterns with noninteger p construct a bonus group at an optimal cover.

If b=1 the intervals of A themselves are an integral cover of cost p. If b=3 every forward step has length 3, n is coprime to 3, and every triple is tight. Subtracting consecutive tight equations gives x_{i+3}-x_i an integer. Since gcd(n,3)=1 and 0<=x<=1, either all x are binary or all are the same noninteger. In the latter case all a_i are equal; this is one of the previously handled constant cases. In the former, choose a binary optimum (also directly from the difference potentials when p is integer). Every triple contains one or two ones, so maximal consecutive runs of ones and of zeros have lengths 1 or 2. Cover each run of ones and its following zero run clockwise: for (1,0) use a cheap triple centered at the 1; for (1,0,0) its cheap triple; for (1,1,0) the expensive triple; for (1,1,0,0) a singleton on the first 1 and cheap triple on the remaining three positions. These intervals cost exactly the number of ones. Their union covers the cycle, so w=p. (The first cheap triple may extend one zero backward; this is harmless.)

It remains to consider b=2. Here A is a two-cover by short forward intervals with all starts and all ends distinct and the same set of boundary residues. Every interval costs 1 or 2. At every used boundary one interval ends, one begins, and the other persists.

### 2.1. Integer p in a two-cover

Choose binary optimum x. Construct the overlap graph Q on intervals of A. Between consecutive used boundaries the same pair of intervals covers the positions; each pair gives one graph edge, with the overlap segment as its label. Pairs cannot recur in separated segments: intersections of two length<=3 circular intervals are connected since n>=7. Consecutive segments share a persistent interval, and every interval occurs. Hence Q is connected and has equally many edges and vertices, i.e. is unicyclic. A contained interval has degree 1, since its container covers every one of its positions and there is no third cover. Every noncontained interval has two distinct noncontained neighbors, one covering its first unit and one its last: if they were the same it would be contained, and a contained neighbor could not cover its first/last unit (distinct start/end boundaries and no third cover). Thus the noncontained intervals are exactly the core cycle and all others are attached leaves.

If the core cycle is even, choose one bipartition to cover each position exactly once. Tightness implies total cost p. If it is odd and a core overlap has zero x-sum, select both intervals at this edge and alternate selection on the remaining cycle path and the attached trees. Every overlap is covered once except that zero overlap, covered twice; cost again p. Finally suppose the core is odd and every core overlap has positive x-sum. Each core interval meets two such disjoint segments, so has cost 2, exactly one 1 in each of them, and no positive mass outside these overlaps. No attached leaf can exist, since its interval is tight with positive cost. Thus each core interval consists of its two adjacent overlap segments, whose total length is <=3. At least one overlap segment has length one; leave that segment as a singleton and choose alternating core intervals to cover all the other segments in disjoint consecutive pairs. Cost is again p. This proves w=p in the integer case.

### 2.2. Half-integral p: odd cycle on half marks

In the remaining case p is a noninteger half-integer. Choose half-integral x by the difference potentials. Let H be the cyclically ordered positions of value 1/2, I those of value 1. The number r=|H| is odd. Each tight interval contains either zero or two half marks (length<=3, integral cost). Every half mark belongs to exactly two intervals of A; regard each interval containing two as an edge between them. The resulting multigraph is 2-regular on H and connects only consecutive members of H, since the interval contains no third half mark. There are no loops and r>=3. Its odd component must be the full cyclic r-cycle, so there is exactly one edge interval E_i between consecutive H_i,H_{i+1}, indices mod r. Every clockwise gap d_i from H_i to H_{i+1} is 1 or 2. If d_i=2, denote the intervening integral position by t_i.

Every t_i is covered by E_i. Its second coverage is either a neighboring edge interval E_{i-1} or E_{i+1} extending to t_i, or a singleton (no-H interval can contain more than one position). A singleton requires x_{t_i}=1 by tightness. An edge interval has at most one integral position and cost 1+x_t if it has such a position, or cost 1 if it has none. Pair two edge intervals when they share an integral position. These disjoint adjacent pairs each consist of one gap-two interval and one gap-one extension interval. Their costs are equal. The remaining edge intervals are monomers. Since r odd there is a monomer.

A cheap monomer has length two: a cheap length-three interval includes a zero, whose second cover cannot be a singleton, so it would be paired. Its physical containing triple of cost 1 has a zero as the extra position (feasibility), necessarily the integral gap of a neighboring cheap edge. Thus we have two neighboring cheap edges sharing only their common half mark in their interval supports. This is a clean seam.

An expensive monomer is necessarily a gap-two interval containing a full position t_i whose second cover is a singleton. An expensive gap-one interval must extend into its neighbor's gap and so is paired. Consecutive expensive gap-two intervals are impossible: the triple centered at their common half mark would contain 1,1/2,1, exceeding capacity 2.

If there is no cheap monomer, take any expensive monomer E_i. There is at least one cheap edge: otherwise the disjoint expensive pairs each have one gap-two and one gap-one edge, plus the monomers all gap-two, contradicting no consecutive expensive gap-two edges on the circular order. If E_{i+1} is cheap, we have a clean mixed seam. Otherwise E_{i+1} must be gap-one and paired with E_{i+2}, a gap-two expensive interval. Move its extension from t_{i+2} to t_i. The new triple contains two half marks and one full mark; hence it is an actual expensive triple (capacity 1 would violate primal feasibility). Replace the singleton at t_i by a singleton at t_{i+2}. The exact two-cover and tightness persist, with E_{i+2} now the monomer. Iterate clockwise through expensive pairs until the next edge is cheap, which must occur before passing a cheap edge. This gives a clean seam consisting of an expensive monomer and a neighboring cheap edge. No claim that the modified intervals form the same simple prefix cycle is needed; their two-cover suffices.

### 2.3. Round at the clean seam and obtain a bonus

Let H_v be the common half mark of the clean seam edges E_{v-1},E_v. Choose the alternating matching E_{v+1},E_{v+3},...,E_{v+r-2} of the other half marks, of size (r-1)/2. These edge intervals are pairwise disjoint as sets of positions: any point shared by edge intervals belongs to two neighboring edges, either their common half mark or one intervening gap position. Every zero position is covered by a chosen edge: it has two incident neighboring edge intervals and the only neighboring pair both omitted is the clean seam, whose overlap consists just of H_v. Cover the full positions not already covered by chosen edges by singletons, and add singleton H_v. The cost is

    (r-1)/2 + |I| + 1 = ceil(p).

This proves w=ceil(p). Use the physical triples of the chosen edge intervals as the actual cycle centers, and leave all other uncovered marks as singleton slots. Tightness ensures a physical triple belonging to a length-two edge interval can add only a zero beyond it; it never covers an additional half or full mark. All chosen centers are distinct because a tight physical triple contains exactly its own two half marks. The resulting weighted cover has cost W_Y (by the lower bound) and leaves H_v uncovered. Every unused cheap seam edge has a distinct physical root with one leaf, whose leaf remains uncovered. In the mixed seam the expensive monomer's full position t remains uncovered because its other covering interval is a singleton.

In the cheap-cheap seam take the three uncovered marks H_v and the two leaves of the omitted cheap centers. The leaves each conflict with H_v via their root and no high row contains both leaves. In the mixed seam take H_v, the leaf of the cheap center and the full position t of the expensive monomer. The latter conflicts with H_v via the expensive triple, while the leaf conflicts via the cheap triple. The only possible high row containing all three is the cheap root row, but it cannot contain a half mark and a full mark (capacity 1). In either case these three singleton slots form a connected group, with two-limited witness set.

Since l=floor(p), W_Y-L_Y=1, and this one group pays the entire gap using an optimal cover.

## 3. Combine components

For trees and the zero-gap components choose optimal fixed cover and singleton slots. For bare/full cycles use the existing exact Agent18 certificates (including the deliberately nonoptimal cover for full suns of length 2 mod 3). For every mixed partial sun use the optimal cover and bonus group above when gap one. Add all local data. External rank <=2 ensures that the union of witness sets is two-limited and all local choices of uncovered representatives are independent. The connected bonus-slot theorem yields the asserted additive factor two. QED.

## 4. Exact local diagnostic

[Checker](../sims/partial_sun_agent21.py) uses only integer arithmetic: prefix difference potentials scaled by 6, exact denominator grid, exhaustive subset minima for w and maxima for l, and tight-cycle extraction/monomer sliding/cover and witness verification. All 2,578 rotation classes of 0/1 leaf patterns of lengths 7 through 14 pass, comprising 16 constant cases, 2,481 mixed zero-gap cases and 81 mixed half-gap certificates. These are diagnostics, not the proof. No source or original-count upgrade is claimed.

Remaining frontier: unicyclic components with longer marked tree attachments (except the zero-gap shortcut above), more general marked cyclic graphs and external rank>2. A possible next route is elimination of attached rooted trees into effective boundary costs and a version of the half-integral seam preserving actual witnesses.
