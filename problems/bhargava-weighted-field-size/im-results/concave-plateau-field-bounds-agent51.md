# General concave-tree plateaus: finite-field sufficiency and failure of the strict threshold

Agent51, 2026-12-04. Analytic companion to [the weighted Bhargava Q31 candidate](weighted-field-threshold-agent42.md) and [independent review A](independent-review-a-agent51.md). **New partial generalization; not a new original solution.** Independent review and external priority pending. The 2026 Grinberg–Liber abstract establishes rational positive representations; our statements concern all field characteristics and explicit finite-field bounds, and the complete 2026 preprint was unavailable. No claim of novelty over its uninspected details.

## Theorem 1 (arbitrary concave count-on-tree objectives)

Let T be a finite rooted tree with marked leaves X, n=|X|. At each node v let f_v(k) be a function into a totally ordered abelian group, defined for 0≤k≤|X_v|, with nonincreasing increments. Normalize f_v(0)=0. Optimize Σ_v f_v(|S∩X_v|) at every cardinality. Define A_v as the nonincreasing optimal marginal list, and B_v at an internal node as the sorted union of child A lists. Let F_v(k) denote the family of optimum k-sets inside v.

There is a simultaneous leading-minor representation over every infinite field and every finite field K of cardinality q satisfying

    q ≥ max( { |F_v(k)| : v internal, k strictly inside a constant B_v block } ∪ {1} ).

In particular q ≥ binom(n,floor(n/2)) suffices, in every characteristic. The bound is deliberately general, not necessarily optimal. The maximum excludes block endpoints, which need no generic avoidance.

### Plateau interpolation

The elementary prefix allocation argument gives the optimum marginal formula A_v(i)=B_v(i)+Δf_v(i): a set is optimal precisely when its child parts are optimal and its selected child marginal prefixes form the top-k multiset. This also proves by induction that every optimum set can be extended one step (choose a child with maximum unused next marginal and extend its optimum) or shrunk one step (choose a child with minimum last selected marginal and shrink its optimum); repeat to obtain any lower or upper optimum cardinality.

Suppose B_v[a+1:b] is constant (a<b). If L⊆S⊆U with L an optimum a-set and U an optimum b-set, then S is optimum at its own size. Prove by induction on tree height, simultaneously for intervals of constant A and of constant B. An A plateau lies inside a B plateau because A=B+Δf and both terms are nonincreasing, so the B assertion suffices. For a B plateau of value t, each child c receives a prefix containing all its A_c entries >t and none <t. Both endpoint counts in c lie between #entries >t and #entries ≥t. If the two counts differ, the intermediate child ranks lie in an A_c plateau; the induction hypothesis proves S∩X_c optimal. If they agree, all three child subsets coincide. The intermediate counts still select all >t and none <t, so allocation is optimal. The leaf case and equal endpoints are immediate. Conversely an optimum S at any intermediate rank admits optimum nested endpoints by the extension/shrink property. This proves interpolation in both directions.

### Constructing a flag by hyperplane avoidance

Inductively assume each child has an invertible leading-minor representation. At v extend child rows by zeros to X_v and concatenate them ordered by B_v. They form a basis. For a B plateau of length b preceded by l slots, let W_l,W_u (u=l+b) be the row spans of all slots before/through the plateau. Their dimensions are l,u. At the two endpoints the number of rows from every child is forced (all >t or all ≥t); their column bases are exactly the optimum sets, by disjoint supports and child leading minors. For an intermediate k-set S, interpolation now gives the exact equivalence

    S ∈ F_v(k) iff rank(W_l restricted to S)=l and rank(W_u restricted to S)=k.

Indeed the two rank conditions give a basis L of W_l contained in S and extend the independent columns S to a basis U of W_u; then L⊆S⊆U. Conversely optimum nested endpoints imply both ranks. This is crucial: arbitrary interior row mixing cannot create an infeasible leading minor.

Build the intermediate row flag successively, starting with the already constructed basis of W_l. At rank k with l<k<u, suppose the first k−1 rows correctly recognize all optimum sets and span a subspace of W_u containing W_l. For an optimum k-set S, choose an optimum (k−1)-subset L⊆S by the extension/shrink lemma. The prior rows restricted to S have rank k−1; W_u restricted to S has rank k. Hence the determinant formed by those prior rows and one candidate row r from the b-dimensional span of the original plateau rows is a nonzero linear functional in r. (W_u is the sum of W_l and that span, and W_l already lies in the prior row space.) The bad candidates for S form a proper hyperplane. Over an infinite field finitely many proper hyperplanes cannot cover the space, for instance by the nonzero product polynomial. Over a finite field q, the union of m≤q proper hyperplanes in dimension b has at most 1+m(q^(b−1)−1)≤q^b−q+1<q^b points. The stated bound therefore supplies a row simultaneously good for every optimum S. No infeasible S gains a nonzero determinant, by the rank equivalence and containment of row spaces. Because at least one optimum S exists, the new row is independent of the previous ones. At k=u choose any completion to a basis of W_u; the endpoint support is already known. Repeat through all plateaus and then to the root. The full row basis is invertible. This proof works in every characteristic; no cancellation or genericity assertion over a small finite field is presumed.

## Theorem 2 (μ can understate the exact field requirement without bound)

Let the root have r≥2 child clusters of m≥2 leaves, all leaf weights zero, root count function zero. Give child i successive increments (0,0, then strictly negative decreasing entries), choosing all negative entries mutually distinct over all children. Then B at each child consists of m zeros; at the root B has 2r zeros and distinct negative entries. Thus the maximum B-block multiplicity μ=max(m,2r). Every singleton and every pair of the rm leaves is optimal, because each cluster can receive two leaves before any penalty. In any leading-minor representation all first-row entries are nonzero and all two-column leading minors nonzero. Normalizing the first row to ones forces rm distinct second entries. Hence |K|≥rm. Taking m=2r shows an unbounded factor r between the true lower bound and μ. This refutes the extension of the *strict* threshold to arbitrary concave functions (the weighted Bhargava strict diameter penalties do not permit this example). It does not refute the necessary μ bound or claim that a cardinality threshold cannot exist for general trees.

## Theorem 3 (exact two-child threshold)

In Theorem 2 with exactly two child clusters of possibly different sizes a,b≥2, the exact field condition is |K|≥a+b, for all characteristics. The preceding rank-two argument gives necessity. For sufficiency choose a+b distinct labels z_e in K. Let h_e=0 on the first child and 1 on the second. Use the first four rows

    1, z, h, zh.

At rank 1 every singleton is feasible. At rank 2 every pair is feasible because labels differ. At rank 3 a minor vanishes if all three columns lie in one child, since the third row is constant there; if two are in one child and the third in the other, subtract one equal-child column from the other and expand, giving up to sign the nonzero difference of their labels. At rank 4 the row span is the direct sum of the two local spans of 1,z, because row differences give 1−h and z−zh on the first child. Thus a four-column minor is nonzero exactly for two columns from each child.

After rank four, order the distinct negative marginals in decreasing order. For each such slot j in a child (zero-based slot index j≥2), append the row z^j on that child and zero on the other. The prefix span is the direct sum of the two child Vandermonde spans through the forced child counts; nonzero minors are exactly the allocations specified by the marginal ordering. This gives a full flag of the desired family. For a=b=3, μ=4 but no representation over F4 is possible; q≥6 is the exact numerical condition (the smallest admissible field is F7).

[Reproduction](../sims/verify_two_child_plateau_agent51.py): exact arithmetic in prime fields, all subsets of 114 instances with child sizes 2..7, q=5,7,11,13,17 and a+b≤q; 129,936 direct objective/leading-minor comparisons PASS locally. The proof is algebraic over arbitrary fields, not limited to those finite tests.

## Remaining frontier

The sharp general finite-field requirement and whether it is always a cardinality threshold independent of characteristic remain unresolved here. Already a root with several partially saturated child blocks gives nested truncations of a partition matroid, with simultaneous finite-field representability beyond rank-two distinctness. Theorem 1 is an explicit general upper bound, not a sharp characterization. Theorem 3 settles the two-child first-two-slots family only. These are companions to Q31, whose strict case is unchanged.
