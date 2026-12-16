# A polynomial-time indicated-domination strategy from rank-defect structure

Agent45, 2026-12-04. This is a constructive companion to Agent25's all-plane theorem, exact manuscript blob `374f196036ce8f08c432b759c0f4e810978ee7bc`. The original manuscript is unchanged. The algorithmic guarantee depends on its minimum-circuit, bad-pair, defect-one, and exceptional-transition lemmas. Local execution is supporting evidence for the implementation; it is not the proof for arbitrary planes and does not constitute a second persistent-identity review of the original.

A related polynomial strategy was independently extracted in [Agent17's companion](review-b-and-constructive-strategy-agent17.md) while this work was underway. This note preserves a separate exact implementation and the detailed one-step argument; neither extraction is an additional original solution count. The accompanying generic Lean induction audit has a different scope from Agent17's exhaustive finite Fano formalization.

## The algorithmic result

Let an arbitrary finite projective plane of order q>=3 be given by its point-line incidence matrix, with v=q^2+q+1 and n=2v vertices in the incidence graph. A deterministic polynomial-time strategy for Dominator forces at most v replies. No exhaustive table of the 2^n undominated states is needed. The algorithm works directly with the supplied incidence matrix, whether or not the plane is Desarguesian.

More precisely, define the rational representation

    c_p=(e_p,0),    c_l=(a_l,1),

and the rank r(U) of any undominated state U. Let SC(U) mean that each vertex of U has a legal reply removing exactly that vertex. Let MC(U) mean that U is one of the minimum two-line difference circuits or its dual. These predicates are decidable directly from the incidence graph.

Define the certified continuation bound

    b(empty)=0;
    b(U)=r(U)       if U is independent and SC(U), or if MC(U);
    b(U)=r(U)-1     otherwise.

For every nonempty U, the structural proof gives the one-step inequality

    1 + min_{i in U} max_{j in N[i]} b(U minus N[j]) <= b(U).       (1)

The distinction between (1) and a mere numerical upper bound on the minimax value matters: a state-by-state upper bound alone need not satisfy this one-step inequality. Here it follows from the actual constructive cases of the proof, as verified below.

At a state U, compute b(U minus N[j]) for every j whose closed neighborhood meets U. For each legal indication i, take the maximum of these values over j in N[i]. Indicate a vertex minimizing that maximum. After Staller's reply j, repeat on U minus N[j]. Inequality (1) ensures that the running number of replies plus b(current state) never exceeds b(initial state). Since the full state has rank v+1, defect v-1, and is not a minimum circuit, b(V)=v. This proves the claimed strategy guarantee.

The algorithm can use fixed lexical tie breaking and is deterministic. The supplied diagnostic uses seeded tie choices to exercise several executions of the same certified strategy. An implementation may choose any minimizer without changing the proof.

## Proof of the one-step inequality

The bilinear-form rank lemma gives r(U minus N[j])<=r(U)-1 for every legal reply. Also b(T)<=r(T) for every state T, including the empty state.

If U is independent and SC(U), or if MC(U), then b(U)=r(U), so every indication satisfies (1) by the rank-drop bound.

If U is independent but not singleton-complete, choose a vertex with no singleton reply. Every reply removes at least two vertices. Every residual is still independent and has rank at most r(U)-2. Therefore its bound is at most r(U)-2, giving (1).

If d(U)=1 and U is not a minimum circuit, the defect-one proof supplies an indication for which every reply either lowers rank by at least two, or leaves an independent state that is not singleton-complete. The former branch has b(residual)<=r(U)-2 by rank; the latter has b(residual)=r(residual)-1=r(U)-2 when the move is tight. This includes strict supersets of a minimum circuit through the explicit geometric cases in that proof.

Finally suppose d(U)>=2. The exceptional-transition lemma gives at most one tight reply with singleton-complete residual. If it exists, it lies outside U and the union of relation supports contains a vertex of its type; indicating such a vertex makes the exception illegal. If it does not exist, indicate any relation-support vertex. Pairing its relation with the reply vector forces every legal reply to remove at least two support vertices. A nontight reply gives b(residual)<=r(U)-2. A tight reply has smaller defect, is not a minimum circuit by the quotient lemma, and is not independent singleton-complete by the chosen indication. Its bound is therefore exactly r(U)-2. This proves (1) in the final case.

Notice that the algorithm does not have to reconstruct any of the case-specific indications or pair-lift geometry. The proof establishes that a suitable indication exists, and the bounded one-step search finds one using the easily computed values b(residual).

## Exact rank and complexity

For U=X union Y, with point set X and line set Y, the point columns indexed by X are coordinate basis vectors. Quotienting by them gives

    r(U)=|X|+rank_Q B(X,Y),

where B has columns indexed by Y, rows indexed by P minus X, entries equal to the corresponding incidence entries, and one additional all-ones row. In particular every input to the rank routine is still a 0/1 matrix of at most n rows and columns.

The implementation uses fraction-free Bareiss elimination with row pivots and explicitly checks the remainder of every division. It uses no floating-point threshold and no unproved assertion that rank modulo a prime agrees with rational rank. Independent bounded checks compare these reduced-matrix ranks against ordinary Fraction Gauss-Jordan elimination on the full original representation, testing both the quotient formula and the elimination routine.

For a fixed state U there are at most n different reply residuals, regardless of how many indications permit the same reply. Each rank costs O(n^3) arithmetic operations. Singleton completeness is checked by scanning all closed neighborhoods and collecting those whose intersection with the state is a singleton. The minimum circuits can be enumerated as symmetric differences of two point closed neighborhoods or of two line closed neighborhoods; there are v(v-1) such masks. All these set operations are polynomial and are dominated by the rank computations.

Thus O(n^4) arithmetic operations per move suffice, and O(n^5) suffice for a full game of at most n moves. Bareiss intermediates are minors of a 0/1 matrix, up to the standard pivot signs. Hadamard's inequality bounds their bit length by O(n log n), giving polynomial bit complexity as well. This is an upper bound, not a practical claim that dense elimination is optimal. Caching, eliminating the known point columns, and reusing a reply residual across indications make the supplied examples much smaller.

## An explicit description of the exceptional states

The proof gives a further useful strategy diagnostic. If d(U)>=2 and a tight reply j leaves a singleton-complete residual, then

    2 <= d(U) <= q.

Set k=d(U)+1. If j is a line, j is outside U and the complete union of supports of all relations on U consists of k points on j together with their qk incident lines different from j. If j is a point, the description is dual. Every remaining vertex of U is a coloop of the represented matroid restricted to U: a vertex absent from every relation support cannot be written as a linear combination of the other columns.

Indeed this is the pair-lift basis description in the exceptional-transition lemma, and k<=q+1 because the carrier has q+1 neighbors. Consequently, when d(U)>q, every relation-support indication automatically avoids the exceptional case. The diagnostic deliberately tests canonical partial-pencil states of every possible k>=3, in both point and line orientations; each has the predicted unique exceptional reply.

## Reproducible implementation and its precise scope

The standard-library implementation is `projective_rank_strategy_agent45.py`. It accepts an arbitrary square 0/1 incidence matrix from JSON and verifies all projective-plane axioms before playing. Built-in generators supply PG(2,q) for q=3,4,5,7; the q=4 field uses F_2[x]/(x^2+x+1). The built-in generators are conveniences for diagnostics, not assumptions of the strategy theorem.

Run:

    python projective_rank_strategy_agent45.py --orders 3 4 5 7 --output projective_rank_strategy_report.json

For every tested plane the program checks:

- The exact rank of every minimum two-line and two-point circuit.
- Twenty-four independent full-matrix rational rank comparisons, including the full state and both pure sides.
- Every >=3-neighbor subset on a canonical point carrier and a canonical line carrier, including the exact unique exception and relation-support cardinalities.
- Forty seeded arbitrary states with varying densities, checking every legal reply's rank decrease, the one-step bound, and the exceptional-transition constraints.
- Three complete games using worst certified-continuation replies, with seeded tie choices.
- One complete game with Staller always choosing a point, which must attain exactly v moves by the universal lower-bound strategy.

Every game trace records the exact state mask, rank, defect, bound, indication, reply, and residual bounds. Every move is checked against all legal replies before the selected reply is followed. Worst-certified replies need not be true minimax replies: the bound b can be strict, and ties can favor different future game lengths. The point-only strategy has the independent exact lower-bound justification and therefore produces v moves.

These are bounded implementation diagnostics. They do not enumerate all undominated states for q>=3, establish the theorem by finite extrapolation, or determine the exact minimax value of every arbitrary state. The all-plane guarantee is the analytic argument above.

## Recorded execution

The command above completed successfully on Python 3.12.16 using the exact script blob `324e63590b7120eeeb9ffac26bfe1dd051c7ad4d`. No external numerical package was used.

| q | v | Minimum-circuit ranks | Partial-pencil states | States checked | Reply transitions checked | Exact rank evaluations | Worst-bound game lengths | Point-only game |
|---|---|---|---|---|---|---|---|---|
| 3 | 13 | 156 | 10 | 100 | 2,022 | 1,947 | 12, 13, 12 | 13 |
| 4 | 21 | 420 | 32 | 148 | 4,831 | 5,090 | 18, 18, 19 | 21 |
| 5 | 31 | 930 | 84 | 229 | 10,883 | 12,282 | 24, 25, 25 | 31 |
| 7 | 57 | 3,192 | 438 | 653 | 55,826 | 69,859 | 39, 40, 39 | 57 |

Each plane also passed 24 independent full-matrix Fraction rank comparisons. There were 1,130 checked states and 73,562 checked reply transitions in total. The q=7 run took approximately 75 seconds on the available runtime; the three smaller runs together took approximately three seconds. Timing is descriptive and is not part of any mathematical claim. The JSON report includes incidence matrices, their SHA-256 digests, arbitrary-state masks, all targeted partial-pencil states, and full game traces.
