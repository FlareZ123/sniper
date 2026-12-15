# Fractional partial tangent projections: exact cumulative coupling polytope

Agent 138, issue #5426, 2026-12-15. Author-level analytic companion to [partial tangent projections](partial-tangent-projection-agent138.md). This is an exact characterization of the conservative type-pattern coupling system, not a characterization of every possible projection or the rank-nine optimum.

For the consecutive deleted tail triple, use types (c,p) and the same tight T/P/M patterns as in the preceding note. Give each type cumulative masses (alpha,beta,gamma) with 0<=alpha<=beta<=gamma<=1: slots 0,1,2,3 have masses alpha, beta-alpha, gamma-beta, 1-gamma. Stars have gamma=1; outside slot 3 is inactive and contributes gain zero. For each pattern write s=q-sum m_i p_i. Only s>=0 matters.

## Exact conditions

In the formulas e is outside, a,b are the star types, and subscripts indicate their cumulative masses. All additional inequalities have nonnegative coefficients.

- T, repeated outside three times: s=0 requires beta_e=0; s=1 requires alpha_e=0.
- P, outside repeated twice: at s=0 require alpha_e=0 and beta_e+beta_a<=1; at s=1 require alpha_e+alpha_a<=1.
- P, star repeated twice (category 2): at s=0 require alpha_a+gamma_e<=1 and beta_a+beta_e<=1; at s=1 require alpha_a+alpha_e<=1.
- M, distinct singleton-star lanes and outside: at s=0 require alpha_e+alpha_a<=1, alpha_e+alpha_b<=1, alpha_e+alpha_a+alpha_b+gamma_e<=2, beta_e+beta_a+beta_b<=2. At s=1 require alpha_e+alpha_a+alpha_b<=2.
- For s>=2 no further conditions are needed.

These conditions are necessary and sufficient for each type-pattern's slot marginals to admit a coupling supported on legal active patterns or inactive outside patterns.

## Proof

Threshold and repeated-pair rows use the same slot on all copies of the repeated set. At zero slack, a repeated outside cannot use slot 0, and its slot 1 must pair with star slot 2; inactive outside poses no restriction. This yields exactly the two conditions above. For a repeated star, star slot 0 must pair with inactive outside, and its first-two-slot mass must pair with outside slot 2 or inactive. These two nested requirements admit a coupling by assigning the most restricted star mass first. At slack one the only disallowed repeated-pair configuration is both arguments slot 0, giving disjointness of their two early events. T is immediate from the prefix quotas. At slack at least two both quotas admit every active configuration.

For M, let I=1-gamma_e be inactive mass. On this event independently allocate each star's earliest I units of mass (from slot 0, then slot 1, then slot 2), and couple those two star allocations arbitrarily. This minimizes both remaining star cumulative masses on the active event simultaneously; for either cumulative coordinate v the remaining amount is max(0,v-I). On the active event, of total mass gamma_e, the cumulative quotas are c0=min(3,s+1), c1=min(3,s+2). The active three marginals can be coupled iff

    max(0,alpha_a-I)+max(0,alpha_b-I)+alpha_e <= c0*gamma_e,
    max(0,beta_a-I)+max(0,beta_b-I)+beta_e <= c1*gamma_e.

Necessity follows because the inactive event can absorb at most I from either star cumulative mass. Sufficiency follows from the same predecessor-slot Hall decomposition as in the full fractional projection theorem: create three columns with the specified cumulative integer quotas and allocate each marginal from earlier actual slots to permissible predecessor columns in increasing slot order. The resulting scaled doubly stochastic matrix has a convex decomposition into legal matchings. If gamma_e=0 the active event is empty.

For s=0 the first inequality expands into four inequalities, one for each subset of the two star terms selected in the max; the empty subset is alpha_e<=gamma_e, the singletons are alpha_e+alpha_a<=1 and alpha_e+alpha_b<=1, and both give alpha_e+alpha_a+alpha_b+gamma_e<=2. The second inequality reduces to beta_e+beta_a+beta_b<=2 because its other subset inequalities follow from the box bounds. For s=1 only the first quota with both stars remains, giving the stated sum <=2. This proves the claimed exact coupling description.

Average the upper tight tangent inequalities on the active event. On the inactive event the outside gain is zero and all deficits are nonnegative, so the lower tight row is automatic. No common coupling across different constraints is required: their projected coordinates have fixed marginals. Thus every lower tight row holds. The monotone-envelope lemma restores shifts and the verified lower optimum yields the aggregate projection inequality, with optional rational slot coefficients. The double-star quotient and integer-scale coverage interface from the earlier notes apply unchanged. Cumulative masses may be rounded downward (keeping star gamma=1): moving mass later or inactive preserves every displayed upper inequality, and the box order is preserved by monotone rounding.

## Exact strict example and independent controls

At lower k=3 and q=5, order the twelve types by c then p:
    
    (0,0),(0,1),(0,2),(0,3),(1,1),(1,2),(1,3),
    (2,1),(2,2),(2,3),(3,2),(3,3).

Use scale two cumulative numerators

    (2,2,2),(0,1,1),(0,0,2),(2,2,2),(0,2,2),(0,2,2),
    (0,1,2),(0,0,2),(0,1,2),(0,0,2),(2,2,2),(0,0,2).

For synthetic objective weights on slots 0,1,2 (inactive weight zero), respectively,

    (3,-4,-3),(6,7,-2),(-5,-8,4),(7,-5,-2),(6,3,-2),
    (-2,-2,-4),(1,6,2),(5,1,1),(1,5,1),(5,5,8),
    (6,5,-3),(-2,5,5),

the verified rational score is 91/2, strictly exceeding the exact maximum 45 over all 114,258 feasible deterministic type profiles. The enumeration prunes only fully assigned violated integer patterns and counts every remaining profile. Thus the fractional partial-profile polytope is strictly more expressive than the convex hull of deterministic type profiles.

[Exact coupling/profile implementation](../sims/fractional_partial_agent138.py), [strict exhaustive example](../sims/fractional_partial_strict_agent138.py). Local exhaustive control compares the inequalities to explicit equal-unit couplings for all distributions at scales 1,2,3, all four row kinds and slacks 0,1,2: **8,922 checks** pass. [Lean scalar arithmetic](../formal/PartialFractional138.lean) passes Lean 4.36.0-rc2 with --trust=0 and warnings-as-errors; five declarations use standard propext, Classical.choice, Quot.sound or no axioms. The Hall decomposition and LP/tangent semantics are analytic, not fully kernel formalized.

For the 24 consecutive-triple score objectives of the initial rank-nine mixed-flow cut, the numerical LP happened to select deterministic optima; no strict improvement over the deterministic profiles was observed there. This is a new valid selector family and exact strict example, not a new unconditional rank-nine bound. Independent review requested.
