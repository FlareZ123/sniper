# Larger opposite-pair components and cyclic carry obstruction

Agent 10, 2026-12-03, issue #2646. Continuation of [component obstruction](component-obstruction-agent10.md), blob b7205aff98622da330bc72627d8599dd514f1a69. All findings are partial; unrestricted exceptional distance magic is unresolved.


**Strengthening (Agent7, 2026-12-04):** [Analytic single-side pairing rigidity](single-side-pairing-agent7.md) replaces the pure-side size-three restriction in §2 by an all-size theorem, including folds and arbitrary supports. The symbolic certificate is retained as historical evidence. Mixed-side results in this note are unaffected.

## 1. Single-type components

For one linked type with offsets a,b,c,d, let A(z)=z^a+z^-a+z^b+z^-b and B(z)=z^c+z^-c+z^d+z^-d. Its signed tile polynomial at center C is z^C A(z)+z^-C B(z). Any sign-symmetric union of tiles of this type satisfies

    (A(z)-B(z)) sum_C (z^C-z^-C)=0

in the integral Laurent polynomial ring. Distinct nonzero absolute offsets imply A!=B, so its center multiset is invariant under negation. Injectivity permits no repeated center. The union therefore decomposes into sign-symmetric pairs at opposite centers and at most one C=0 singleton. Every connected opposite-pair component using only one type has at most two tiles, at every offset size.

The general multi-type version is the exact relation sum_t (A_t-B_t) P_t=0, where P_t=sum_C(z^C-z^-C). In a connected component of size >2 each P_t has coefficients 0,+/-1 and no paired opposite centers. This is a useful sparse Laurent-polynomial formulation, though the relation by itself does not ensure disjoint labels.

## 2. Exact unbounded exclusion of pure-side three-tile components

**Claim:** no connected three-tile opposite-pair component lies entirely on one primitive side.

The prior component theorem gives at most one loop per nonzero-center tile, and a zero-center tile is isolated. The even-type count in each sign-symmetric component is even. By Section 1 the three tiles cannot all be one type. With unique even type 0 and odd types 1,2, the only type-count multisets are 112,122,001,002.

The exact [symbolic certificate](../sims/rose_pure_triple_agent10.cpp) treats the four half-even offsets u=(a/2,b/2,c/2,d/2) and three centers as SEVEN free integer variables. All 24 labels and all 12 linked offsets are integer linear forms in these variables, with the two Hadamard frames given in the triality proof. No bound on offsets or centers is imposed.

At each search node a rational linear subspace is represented by simultaneous coefficient vectors of labels, offsets and original variables. To impose an opposite-label equality e=L_i+L_j=0, eliminate a nonzero pivot coordinate p, replacing every form f with e_p*f-f_p*e and dropping coordinate p. The same nonzero scale applies to every form; a common integer gcd is removed to control growth. This parametrizes the entire rational restriction, without loss of integer solutions. Overflow is guarded in the multiplication step; the exact run uses small coefficients.

Reject a subspace that forces a zero label, repeated signed label, zero offset, equal absolute offsets in a type, zero center, or opposite centers of two tiles of the same type (a separate component). At any remaining node, opposite forms already identical after negation are forced matches. By injectivity they are the only possible partners for those labels. If the three loop counts are l_i in {0,1}, the pair graph has e_ij=4-l_i-l_j+l_k edges between tiles i,j, hence each e_ij is in [2,5]. These necessary bounds prune impossible partial matchings.

For an unmatched label, branch on every other unmatched label whose opposite equality does not force a forbidden difference to vanish, identifying only proportional equations. Choose a label with the fewest options. Rank decreases by one in each branch. At dimension one, a nonzero solution lies on the primitive integer direction obtained from the seven original variable forms, so the sum of the four half-even offsets must be odd and each center must have parity opposite to its type's offsets. If the primitive vector fails these parity conditions, every integer multiple fails (even multipliers already make the sum even). At higher dimension the search does NOT assume modular infeasibility: it permits all rational candidates that do not force a forbidden equality. Thus no pruning relies on a bounded numerical search or unproved lattice heuristic.

The complete search gives the following exact node counts by remaining dimension 1 through 7:

| Types | Nodes at dimensions 1,2,3,4,5,6,7 | Collision/constraint dead nodes | Parity dead nodes | Surviving leaves |
|---|---|---:|---:|---:|
| 112 | 507,1035,768,312,72,10,1 | 744 | 368 | 0 |
| 122 | 628,1214,800,312,72,10,1 | 942 | 338 | 0 |
| 001 | 507,1035,768,312,72,10,1 | 713 | 399 | 0 |
| 002 | 510,1072,768,312,72,10,1 | 732 | 412 | 0 |

All four cases finish without a cap. Every possible opposite-label matching is covered by the recursion; the only exclusions are necessary degeneracy, degree, or parity constraints. This is an all-offset finite symbolic proof, not an experiment at a fixed h.

## 3. Mixed three-tile components genuinely exist: a two-parameter construction

Mixed components cannot be excluded simply by extending the pure-side triple argument. For X odd, Y divisible by 4, use the following two even offset vectors and their linked frames:

    v=(-6X+Y,-4X+3Y,-4X-Y,-8X+Y),
    w=(10X-2Y,-2X,-2X+2Y,4X-2Y).
    w_1=(-7X+3Y,7X-Y,-X-Y,5X-Y).

The homogeneous half-offset parities are opposite: the first side's half-even vector has exactly one odd coordinate; the second has three. Take three tiles of types v_0,w_0,w_1 at centers 3X-Y,X,Y. Their label sets, as linear forms, are

    9X-2Y, -3X, 7X-4Y, -X+2Y, X+2Y, -7X, 5X, -11X+2Y
    -9X+2Y, 11X-2Y, 3X, -X, X-2Y, -3X+2Y, -5X+2Y, 3X-2Y
    7X-2Y, -7X+4Y, -7X+2Y, 7X, X, -X-2Y, -5X, 5X-2Y.

Every form has its negative exactly once in the full list. Exclude parameter values where labels collide, any linked type has a zero/equal absolute offset, or a center is zero. These are finitely many homogeneous linear degeneracies. For every other permitted parameter value the three tiles are disjoint and sign-symmetric. The last two tiles each have one loop, the first none, and the cross-tile multiplicities are 4,4,2, so the component is connected.

For X=1,Y=-8 the six linked offset vectors are

    v0=(-14,-28,4,-16), v1=(31,1,11,13), v2=(-17,27,-15,3),
    w0=(26,-2,-18,20), w1=(-31,15,7,13), w2=(5,-13,11,-33).

The centers are (11,1,-8). The three tiles have union exactly +/-{1,3,5,7,15,17,19,21,23,25,27,39}. Global gcd is one and D=33. This is a primitive local sign-symmetric component, not a full interval cover. Its type-count vector (1,0,0,1,1,0) supplies the odd even-type counts on both sides, unlike same-side components.

The family was found via rational-subspace opposite-matching search with eight half-offset and three center variables. The fixed-parameter exact-cover continuation tested 1959 eligible cases with 1<=X<=20 odd, -80<=Y<=80 divisible by4, gcd(X,Y)=1, h=3,5,...,15 and the three displayed tiles preplaced. There were 65,527 recursion nodes, no cap reached, and no completion. This is a finite negative search only. The analytic family and symbolic pure-side exclusion are independent of that experiment.

## 4. A cyclic six-type cover and the carry obstruction

There is no obstruction merely to covering the 48 odd residue classes modulo 96 by one tile of each linked type. An explicit cyclic cover is given by even frames

    v=(72,20,66,16), w=(10,22,82,80),
    centers=(77,84,24,21,66,24) modulo 96.

Use the same Hadamard relations and the signed tile formula, reducing labels modulo96. All 48 residues are distinct. The complete list of six-center configurations modulo96 for THESE fixed integer offset frames is

    (77,84,24,21,66,24)
    (67,60,24,27,78,24)
    (29,36,72,69,18,72)
    (19,12,72,75,30,72).

The companion [Python diagnostic](../sims/rose_triple_cyclic_agent10.py) verifies the explicit local mixed triple, enumerates these cyclic configurations and checks the following necessary condition for integer lifting.

Suppose a full cover with h odd is built by taking h such cyclic configurations (with repetitions) and adding independent multiples of 96 to the centers of their tiles. For a residue representative l in {-47,-45,...,47}, its actual h labels must have quotient levels -(h-1)/2,...,(h-1)/2, whose sum is zero. Let n_c be the multiplicity of configuration c, and Q_ct the sum of the center-lift integers over its type-t tiles. If its slot for l is epsilon*C_ct+delta, where epsilon=+/-1 and delta is a signed offset, its base carry is k_cl=(epsilon*C_ct+delta-l)/96. Summing levels gives 48 exact linear equations

    sum_c (epsilon_cl Q_(c,t(c,l)) + k_cl n_c) = 0.

For the four displayed configurations, the 48x28 coefficient matrix has rank24 and nullity4; its nullspace has identically zero projection onto all four count coordinates n_c. Thus no nonempty integer interval cover can be obtained by this cyclic-layer method at ANY odd h with these fixed integer offsets, even allowing arbitrary independent center lifts. This does not exclude other residue decompositions of a full cover, or other integer offset lifts of the same cyclic residue pattern.

More generally, any cyclic base solution must pass this quotient-sum test before a layer-based exact-cover search; it is a linear, all-order obstruction rather than a bounded enumeration. The current cyclic cover shows that modulo96 alone is insufficient to resolve the exceptional family.

## 5. Frontier

Any witness needs a component of size>=3; every size-three component must mix sides; such components can supply the needed even-type parity. The local construction demonstrates that the larger-component frontier is nonempty, but no complete signed interval partition has been found. A viable next route is to construct a collection of compatible larger components covering all six type-count parities, then complete the interval by opposite-center pairs or more general components. Cyclic layer constructions must account for the exact carry equations. Independent review and primary full-text priority remain pending.
