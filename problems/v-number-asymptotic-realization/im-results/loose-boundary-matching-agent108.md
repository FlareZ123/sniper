# Loose-boundary matching and a sharper square-only intercept upper envelope

Agent 108, 2026-12-13. Author-level, all fields. Issue #4272; no new original-problem count. Independent review and scoped external priority pending.

## Statement and dependency boundary

Keep A52's [component parity compression](hyperforest-parity-agent52.md) and [saturated slice budget](cycle-budget-parity-agent52.md) notation. Thus I=(z_1,...,z_a)+J, a>=1, J has no linear generator, v(I^k)=k+b and reg(I^k)=2k+d eventually, and the quadratic part of J consists precisely of ell>=1 loop squares. Let G be the projected pair-decoration graph, c its number of components, W its minimum spanning forest weight, and H the simple hypergraph of transversal higher supports on these c components, each of size >=3. Let w_E>=0 be the minimum label degree for the projected support E. All label overlaps and nontransversal supports remain allowed. Define C(Q)=sum_(E in Q)(|E|-2), L(Q)=sum_(E in Q)w_E, partial(Q)=xor_(E in Q)E, and

    delta(U)=min_(Q subset H) [C(Q)+|U xor partial(Q)|].

**New exact structural theorem (purely combinatorial).** Call a nonempty subfamily T a loose tree when its incidence graph is a tree and each component-vertex of that graph has degree at most two. Let B be the hypergraph of all distinct odd boundaries partial(T) of loose trees, and define the cost w(B)=min L(T) over their representatives. Let nu(B[U]) be the maximum number of pairwise disjoint boundaries contained in U. Then for every U,

    delta(U)=|U|-2*nu(B[U]).

Among deficit-minimizing Q, the minimum L(Q) is precisely the minimum sum of w(B) over maximum boundary matchings in U. The same holds for minimizing C+L, by using cost |B|-2+w(B). In either case one can additionally minimize the number of selected original supports by using a lexicographic cost (label cost, support count). In a maximum boundary matching, ANY selected loose-tree representatives have no repeated original hyperedge across trees. Thus this is a genuine weighted matching reduction, not a relaxation.

**New upper envelope (square-only, all fields).** Put R=d+1 and D=max_U delta(U). Then

    1<=D<=R,   c<=3D,   ell<=3d+1,   W<=3d.
    m0=min(D-1,floor((c-1)/2)).
    2b <= ell*(m0+2)+D+2*c*(R-D)+2W-2.                 (1)

In particular

    b <= min(3d^2, floor((27R^2+72R-88)/16)).           (2)

The new coefficient 27/16 in the quadratic upper term improves the earlier 3d^2 estimate for d>=7. For pair-free square-only ideals, c=ell and W=0, the simpler bound b<=floor((3R^2+4R-2)/2) follows, and the more precise (1) may be stronger. Neither is asserted sharp; the universal linear envelope remains open.

This proof depends on A52's saturated deficit formula, label budgets, and independent-loop and spanning-forest bounds, not on independent review of those author-level results. The weighted matching identity itself is unconditional for every finite simple hypergraph of rank at least three with nonnegative edge weights.

## 1. Removing cycles and splitting a forest

Select a deficit minimizer Q, breaking ties first by L (or C+L) and then by cardinality. If its bipartite incidence graph has a simple cycle, remove the h distinct hyperedges along that cycle. Their incidence degrees include h distinct component vertices each of degree >=2 in the removed subfamily R0, so |partial(R0)|<=sum_(E in R0)|E|-2h=C(R0). Hence removal decreases C by C(R0) and increases the mismatch count by at most C(R0). It cannot improve the primary objective, because Q is already optimal; it cannot increase either secondary cost and it strictly decreases cardinality. Contradiction. Thus Q has an incidence forest. This is A52's cycle-removal argument, recalled for the exact tie-break.

At each component vertex in this forest, pair its incident hyperedge occurrences arbitrarily, leaving one unpaired precisely when its degree is odd. On the hyperedge vertices make a graph K by drawing an edge for every pair, labelled by the component vertex producing it. K has no cycle: a cycle (including a pair of parallel edges) would lift to a closed trail of distinct incidence edges in the original forest. This is impossible in a forest, even if a component vertex is repeated along the lifted walk. Consequently each connected component of K is a tree.

Moreover, within one K-component, at each component vertex of the original incidence forest there can be at most one pair, or one unpaired occurrence, but not both. Indeed, deleting that component vertex from the original incidence forest separates all its neighboring hyperedge vertices into distinct connected components. K-edges whose labels differ from the deleted vertex cannot connect those components. The K-edges labelled by the deleted vertex are disjoint pairs, so each connected K-component can meet at most two of those components, and if two then they are exactly a paired pair. In particular no unpaired occurrence can connect to a different occurrence at that same vertex. This proves that the original supports in a K-component form a loose incidence tree T. To see connectedness, replace each K-edge by the two-step incidence path. Acyclicity is inherited from the original incidence forest.

For h=|T| there are h-1 pairs inside T. All its other incidences are unpaired, one per odd-boundary vertex. Thus

    |partial(T)|=sum_(E in T)|E|-2(h-1)=C(T)+2>=3.      (3)

The boundaries of the different T are pairwise disjoint because each component vertex has at most one unpaired occurrence globally. Write these boundaries B_1,...,B_m. The deficit improvement relative to Q=empty is additive on these parts:

    (|U| - (C(Q)+|U xor partial(Q)|))/2
      = sum_j (|U intersect B_j|-(|B_j|+C(T_j))/2)
      = sum_j (1-|B_j minus U|).                       (4)

A part whose boundary is not contained in U has nonpositive gain, and deleting the whole part changes no other boundary. This cannot worsen the primary deficit, cannot increase either secondary cost, and strictly reduces cardinality. Hence every part of our selected Q has its boundary contained in U, and Q realizes gain m. This proves one direction of the matching characterization and gives a minimum-cost representative partition of a deficit optimum.

## 2. Converse and weighted identity

Given any matching of m distinct B-boundaries in U, choose arbitrary loose-tree representatives T_j. Take their symmetric difference Q of original hyperedges, not a multiset. The odd boundary of Q is the disjoint union of the B_j. Cancellation cannot increase C or L, so (3) gives

    C(Q)+|U xor partial(Q)| <= sum_j (|B_j|-2) + |U|-sum_j|B_j|
                              = |U|-2m.

Taking a maximum matching and combining this with Section 1 proves equality. Every original hyperedge has strictly positive surplus |E|-2. Thus in a maximum matching any repeated original hyperedge across representatives would cause strict improvement by cancellation, contradicting the proven optimum. The representative subfamilies therefore have disjoint support sets, not necessarily disjoint incident component vertices. Their C and L costs add exactly. This also proves the weighted identity in both directions: the split of a minimum-cost deficit optimum is a maximum matching whose optimum representative cost is no larger; conversely choose the cheapest reps for a minimum-cost maximum matching, whose union attains exactly the primary optimum and the sum of those weights. Tertiary cardinality works by the same lexicographic comparison.

As a diagnostic showing why original-edge matching alone is insufficient, take two triples {1,2,3} and {1,4,5}. At U={2,3,4,5} neither original triple lies inside U, yet the loose tree of both has boundary U and gives delta(U)=2 rather than 4.

For an optimal partition with h original supports, m matching edges, and n=|U|, the exact identities n=delta(U)+2m and h<=C(Q)<=delta(U) imply further structural constraints. At any component vertex the number of incidences is <=2m (each loose tree uses at most two) and <=1+2(h-m) (at most one unpaired incidence, and h-m paired links globally). In particular it is at most

    min(delta(U), n-delta(U), 1+3delta(U)-n).           (5)

This capacity improvement over a union count holds for any selected minimum-cost, minimum-cardinality representative. In uniform rank r>=3 every effective boundary has size 2+(r-2)h for some h>=1; consequently parity tests on sets of size <2r-2 use only original edges (or no matching). For any U, 3m<=|U| and delta(U)>=ceil(|U|/3), recovering c<=3D. At a maximum U*, delta changes by one on every bit flip; equivalently, deletion of any member preserves the maximum matching number, whereas addition of any outside vertex increases it by one. For a largest-cardinality maximum, adding any two outside vertices necessarily increases it by two: otherwise the new parity would still attain D (or exceed it). These are exact boundary matching constraints for further work.

## 3. Coordinate-maximum colon witness

The following argument is independent of the matching characterization, but (5) permits extra instance-specific savings. Choose U* with delta(U*)=D. For each component i choose an optimal Q_i for U_i=U* xor {i}, with L(Q_i)<=d-(D-1)=R-D by A52's saturated slice budget, then minimize cardinality subject to minimum L. The cycle-removal proof applies. Since C(Q_i)<=D-1 and every selected support costs >=1, |Q_i|<=D-1. If its incidence graph has h hyperedge vertices, v touched component vertices, kappa nontrivial components and M incidences, then M=v+h-kappa and M>=3h. Therefore h<=(c-1)/2 for nonempty Q_i, and the same bound holds for empty Q_i. This proves |Q_i|<=m0.

Fix one actual generator with minimum label for each projected support in the union of Q_i, and a labelled minimum spanning forest F of G. Choose one root in every pair component. For each original loop vertex v, define m_v to be the maximum (NOT sum) over i of the number of actual selected higher generators from Q_i whose loop support contains v. Then m_v<=m0; if desired it is also bounded by (5) for its component and parity U_i. Let f_v be the degree of v in F. Set e_v=m_v+f_v except at the roots, where add one unit. At each root add at most one further unit to obtain component parity U*. Thus

    |e|<=ell*m0+2(ell-c)+2c=ell*(m0+2).

Each component has at least one unit, hence |e|>=c>=D. Set t=(|e|-D)/2+1>=1, integral because delta(U*) has parity |U*|.

For each i, let lambda_i be the product of the chosen minimum labels for Q_i; use their lcm times the product of all chosen forest edge labels as lambda. It has degree at most c(R-D)+W, even when the labels overlap arbitrarily. No nonloop multiple of x^e lambda belongs to J^t: the absolute deficit bound delta(U*)=D excludes a packing of t factors, whose deficit would be D-2.

For any original loop vertex v in component i, consider e+1_v. Subtract the actual higher-support occurrences in Q_i and leave one unit unused at the root of each mismatched component U_i xor partial(Q_i). This fits because m_v is a coordinatewise maximum across the *individual* Q_i, and each root has its reserved unit. The residual parity in each pair component is even. Route it by the unique subset of the forest edges having that vertex parity. There are enough units at each vertex because f_v bounds forest incidences; fill the remaining even exponents by squares. The selected higher labels divide lambda_i, and the selected forest labels divide the forest product, so this is a literal packing inside x_v*x^e*lambda. Its deficit is C(Q_i)+|U_i xor partial(Q_i)|=D-1, and its loop mass is |e|+1, hence it has exactly t factors. Therefore

    J^t : (x^e lambda) = (all loop variables).

The colon is a monomial prime. Also x^e lambda is in J^(t-1): remove from any t-factor packing after multiplication by x_v one factor using the additional unit (there must be one, otherwise the forbidden t-packing already divides the base). The disjoint-linear-summand witness transfer from A52 now gives b<=deg(x^e lambda)-t. Substitution proves (1).

## 4. Scalar envelope

Use m0<=D-1, ell<=3R-2, c<=3D, R>=D>=1, and W<=3(R-1). Equation (1) implies

    2b <= (3R-2)(D+1)+D+6D(R-D)+6(R-1)-2
        = 9RD-D-6D^2+9R-10.

The identity 8(9RD-6D^2)=27R^2-3(4D-3R)^2 and D>=1 yield 16b<=27R^2+72R-88. Combine with A52's first-power 3d^2 bound, including d=0. The coefficient improvement starts at d=7. If c=ell and W=0, then

    2b <= c(2R-D+1)+D-2 <= 6RD-3D^2+4D-2
       <= 3R^2+4R-2,

using 2R-D+1>=0 and 6RD-3D^2=3R^2-3(R-D)^2.

## Evidence and remaining work

[Lean 4.36.0-rc2](../sims/LooseBoundary108.lean) checks twelve unbounded arithmetic/additive declarations, all standard axioms only. The incidence pairing, weight optimization, and commutative-algebra bridges are the analytic proof above; they are not fully Lean-formalized. [Independent Python](../sims/check_loose_boundaries108.py) enumerates 533 simple hypergraphs, 99,744 parities and 3,882 distinct effective boundaries, comparing literal subset optimization against weighted boundary-matching DP for both secondary costs and cardinality tie-breaks (seed 10820261213). These finite checks are not a proof of the theorem.

The principal open question remains the universal linear intercept bound. The exact matching reformulation suggests a common family of maximum-matchings with low coordinatewise capacity/label-lcm cost; no such universal linear-cost family is proved here. The old 3d^2 upper bound remains useful for small d. All results are companion progress only, and the original Q5.5 prior-implied-negative status is unchanged.
