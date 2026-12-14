# Exact exclusion of the sole rank-four third-row tuple

Agent13, 2026-12-14. New conditional terminal theorem for the family-B branch at p=5. It uses no quartic deletion domains, subset-sum search, smoothing, support-minimality, majority replacement, or all-compression rank theorem. It does not assert a complete original solution.

## Statement and source

Let M be a hypothetical minimal zero-sum sequence of length38 in F2^4×V, V=F5^4, with types4,...,15 of odd positive sizes2m_g+1 and Σm_g=13. Suppose a compression has singleton labels

    (1,1,5,5; 25,25,46,46; 125,26,550,45),

where v is encoded as v_0+5v_1+25v_2+125v_3. Suppose all eight fibers in the first two rows are constant. Then M does not exist.

The independent initial census identifies this as the unique rank-four C-row tuple among the134 rank-three A/B-union two-double tuples. That relevance is external: this terminal requires only the displayed tuple and constancy premise.

The complete standalone replay is [sole_c4_terminal_agent13.js](../sims/sole_c4_terminal_agent13.js), Git blob006002a773602217d2fc0e49a8a00140a07f8530 (7708 UTF-8 bytes). Run it with Node. The exact source also executed successfully in Code Mode V8 in approximately9.6seconds. It reads no external files or packages.

## Necessary identities

Choose the displayed singleton per fiber and pair the remaining positions within types. There are13 pair sums a_i. In R=F5[X_1,...,X_4]/(X_1^5,...,X_4^5), put P=∏L_(a_i), where L_v is the coordinate linear form of v. The signed pair coefficient function q has degree≤3. With S=Σa_i=−Σy_g, its centered polynomial is Q(z)=q(S/2+z)=Q_3(z)+Q_1(z). For every binary-zero singleton mask E,

    Q((Σy)/2−Σ_E y)=δ_empty(E)−δ_full(E).                         (1)

These256 literal equations hold for every compression, regardless of singleton span or contraction rank. For α=(4,4,4,4), centered finite differences of the delta polynomial give

    P_(α−β)=β! [z^β]Q_3, |β|=3.                                (2)

The leading delta term has coefficient+1;13 first differences supply the product of directional derivatives, and lower-degree delta terms vanish. Since(4!)^4=1 inF5, (2) follows exactly. No covariance identity is needed.

We also use the full-position good-profile identity: every actual selection of m_g+1_(g∈J) positions per fiber has a fixed nonzero degree16 socle coefficient for each good triple J. This is the full-expansion statement in centered-cubic-and-profiles-agent9.md, blob7d21dbea9112832d8dad494b11bea35cbda5dc9b. Its only additional role here is the elementary actual-multiplicity bound below.

## Rank-free domains and support rectangles

After replacing one C singleton by each of625 vectors, solving (1) gives the complete necessary domains

    D_0={26,125,142,146,366,461,556}, D_1={26},
    D_2={45,149,373,472,550,567,571}, D_3={45}.

Thus C_1 and C_3 are constant actual fibers. Every actual label is included because it can be chosen as singleton and the remaining even number of positions can be re-paired. No rank condition is imposed on the alternative compression.

For all49 simultaneous replacements of C_0,C_2, equation(1) retains26 edges. The product of their actual supports must be a complete bipartite graph containing(125,550). Its four maximal possible rectangles are

1. {26,125}×D_2;
2. {26,125,146}×{45,550,571};
3. {26,125,556}×{45,149,550};
4. D_0×{45,550}.

Coverage is direct: enumerate every subset of D_0 containing125, take its full common-neighbor set in D_2, require550, and close the left side under those neighbors. Every actual support product lies in one of the resulting maximal rectangles. This is not an extremality assumption on the actual atom. All systems use exact unit-pivot elimination overF5; the replay regenerates the domains, graph and rectangle cover.

## Actual multiplicity bounds

Write a,a',b,b' for1,5,25,46 and let N_a,N_(a'),N_b,N_(b') combine the pair masses of the two constant fibers carrying each repeated value. A same-row good triple contains y twice, so each aggregate mass is≤2: otherwise P L_y² L_z contains L_y^5=0 despite its nonzero socle coefficient.

The affine solution space of(1) has dimension1, and its diagonal cubic values are fixed:

    Q_3(1)=Q_3(5)=0, Q_3(25)=Q_3(46)=1,
    Q_3(26)=4, Q_3(45)=3.

A constant-group mass≥2 at a label with Q_3(y)≠0 would make P L_y³ vanish, contradicting(2). Therefore

    0≤N_a,N_(a')≤2,
    0≤N_b,N_(b'),m_(C1),m_(C3)≤1.                              (3)

For any actual fiber with m≥4, no label has multiplicity≥5. Select a good triple containing that fiber and choose five copies of the label among its m+1 required actual positions; complete the other selections arbitrarily. The nonzero good-profile coefficient contains L_y^5 and is zero, contradiction.

This is unconditional. A two-point support has m≤3, because at m≥4 a majority has≥m+1≥5 copies. A three-point support has m≤5, since its length is≤3·4=12 when m≥4. A seven-point support has m≤13. The replay includes broad seven-point fibers through m=13; it does not use A41's support-minimal m≤5 bound.

## Exhaustive actual endpoint profiles

For each rectangle enumerate the six constant-group masses within(3), both remaining masses within these support-size caps, and total mass13. Retain the necessary affine-total condition: if U⊂125+K_0 and W⊂550+K_2, the sum of their2u and2v nonsingleton labels lies in2u·125+2v·550+K_0+K_2. The K_i are computed directly from the displayed domains. The raw/compatible mass-profile counts are

    576/42, 296/18, 296/18, 576/36.

For each of114 retained profiles enumerate every actual multiplicity vector of the two variable fibers. Require odd sizes2u+1,2v+1, presence of the original labels125,550, and multiplicity≤4 whenever the fiber mass is≥4. These are all the restrictions. A constant duplicate group contributes2N+2 actual copies, while the single constant fibers contribute2m+1. Enforce the total odd sum zero.

The four endpoint-pair counts before/after this total condition are

    1005966/40595, 1599/80, 1599/62, 722421/28632.

Thus69,369 actual endpoint profiles remain from1,731,585 considered profile pairs. The loops are exhaustive bounded integer compositions. Order within a fiber is forgotten, but multiplicities are retained.

For each retained profile use one deterministic actual compression: remove one displayed singleton125 or550, order the remaining labels by the fixed domain order, and pair adjacent positions. Constant groups contribute their prescribed copies of2y. Pairing never crosses binary types. The actual split of N between two constant fibers is irrelevant: their separate within-type matchings yield the same combined N copies of2y.

The replay asserts that every resulting list has13 pairs and totalS. Deduplicating identical pair multisets leaves9,162. This is safe because(1)-(2) depend only on this multiset and the same fixed singleton tuple.

## Nineteen fixed coefficients close the branch

Nineteen of the20 cubic monomial coefficients are fixed throughout the actual centered solution space(1); only the z_4³ coefficient varies. Convert the19 fixed values to necessary coefficients ofP using(2).

For each of9,162 actual matching multisets, multiply its13 linear forms directly inR. Exponents reaching5 are discarded and coefficients are exact residues modulo5. Every product disagrees with a required coefficient. Exactly202 products are zero; the other8,960 also fail. There are no survivors, and neither the free coefficient nor covariance needs testing.

Any actual counterexample survives every earlier step and supplies its explicitly chosen actual matching. Its product would have to satisfy all19 coefficients. This contradiction proves the theorem.

## Verification boundary

The standalone replay checks all four625-point replacement domains, all49 compatibility systems, the rectangle cover, diagonal values, bounded multiplicities, actual totals and every truncated product. Its final output is

    domainSizes=[7,1,7,1], edges=26, rectangles=4,
    profileStats=[[576,42],[296,18],[296,18],[576,36]],
    endpointStats=[[1005966,40595],[1599,80],[1599,62],[722421,28632]],
    matchingProducts=9162, zeroProducts=202,
    topContradictions=9162, survivors=0.

This is an exact JavaScript computational proof with the analytic coverage argument above, not an end-to-end Lean formalization. The tuple's occurrence and uniqueness in the broader134-case census, the constant-row reduction and the original binary-support reduction remain separate premises of a larger proof. This terminal component changes no original-problem verified count and makes no external-priority claim.
