# One exceptional position: full compression rank and signed odd annihilator (A77, 2026-12-09)

Assume a hypothetical family-B minimal zero-sum length-38 sequence over F2^4 x F5^4 has exactly one exceptional position: every type g has 2m_g+1 positions with odd label y_g except one position z != y_t in type t. The earlier [one-outlier reduction](one-outlier-three-high-agent77.md) gives m_g<=3 and sum m_g=13. Let y=y_t and d=z-y.

## Theorem 1: every compression of a one-outlier candidate has effective rank four

This strengthens the global rank-four existence result in [A17](rank4-compression-existence-agent17.md) on this special frontier. Dependencies are A9's rank>=3 and centered covariance identities, and A17's exact rank-three normal form.

Suppose a compression has rank three. Work in the quotient by its radical. In A17 coordinates its six possible projected singleton labels are

    U=(2,3,0),(3,4,0),(0,1,2),(0,1,3),(3,3,2),(3,3,3),

each occurring twice. The pair-sum total is T=(3,0,0), centered cubic is f(x,y,z)=x^3+2x^2 y+3x z^2+y^3, and centered linear part is the y-coordinate. For a projected pair a=(a1,a2,a3), put

    C(a)=(a1^2+3a1*a2+a3^2, 4a1^2+a2^2, 2a1*a3)
    E(a)=1-a2-C(a)_2.

C(a) is the double contraction Psi(a,a,-). Direct finite checks give f(U)!=0, E(2U)=0, C(a)=0 only if a=0, and the centered covariance formula gives sum_i E(a_i)=13-0-4=4 in F5. Every unmarked type has pure pairs twice the actual singleton; since that singleton has nonzero projected cube, its actual direction can occur at most once as a pair, by the fifth-power capacity. Hence all unmarked m_g<=1, forcing m_t=2 or 3.

**Pure compression (exceptional singleton z).** If m_t=3, its actual pure-pair direction occurs three times, so its double contraction vanishes by the fifth-power capacity. Its projection a therefore is zero, and the marked contribution 3E(0)=3 cannot equal 4. If m_t=2, all eleven unmarked types have m_g=1. Write U for the projected exceptional singleton, and a for the projected common marked pair sum. Total pair sum gives 2a=T-2 sum_{g!=t}Y_g=3T+2U, so a=U+(2,0,0). The six exact checks give 2E(a)=(0,2,1,1,3,3), never 4.

**Mixed compression (majority singleton y, one mixed pair y+z).** If m_t=3, two pure marked pairs double the actual singleton; the nonzero singleton cube rules this out. If m_t=2, all eleven other types have one pure pair and the mark has one pure pair. These twelve pairs together double all singleton labels, so the sole mixed pair projects to a=T-2 sum_g Y_g=3T=(4,0,0). E(a)=2, not 4. No rank-three compression survives. These are all possible compression choices (pairings of identical majority labels give no additional cases). The [Lean finite core](../sims/OneOutlierRank77.lean) kernel-checks eight arithmetic statements, including all 125 self-contraction cases and all six forced-pair cases. The normal-form dependency and group-algebra bridge remain mathematical inputs.

## Theorem 2: nonzero centered odd polynomial vanishing on the signed binary code

Let R be the truncated ring and P=product_g L_(y_g)^m_g. Put D=(P/L_y)L_d (notation means delete one actual factor, not divide in R). By Theorem 1 the pure compression's top cubic has zero radical. Thus D!=0: otherwise P L_d=D L_y=0 would put d!=0 in the radical. Even the weaker A17 covariance obstruction suffices for this nonvanishing, as used in the strong search.

Leave the eleven unmarked singletons and the three marked positions y,y,z unpaired, with twelve pure pair sums a_i. In the group ring of F5^4 let

    A=product_{i=1}^{12}(1-X^{a_i}),  q_0(s)=[X^s] A,
    q_d(s)=q_0(s)-q_0(s-d).

For any subset E of the eleven unmarked singletons, set s=-sum_{g in E} y_g. If its binary xor is zero, adjoining either the two y positions or a y and z position makes a proper nonempty zero-binary subsequence. Minimality gives q_0(s-2y)=q_0(s-y-z)=0, hence q_d(s-2y)=0. If its xor is t, adjoining just y or just z gives q_0(s-y)=q_0(s-z)=0, hence q_d(s-y)=0. In each case at least one of the three marked positions is omitted and at least one included, so no empty/full exception occurs.

The coefficient function q_d has degree <=3 and odd symmetry centered at half its factor sum T_d. Because the pure compression has total T_p=-z-sum_{g!=t}y_g, we have T_d=T_p-2y+d=-3y-sum_{g!=t}y_g. Set Z_t=-y, Z_g=y_g for g!=t. For any binary-code word (E,b) of the original twelve-column code (b is the marked bit), the centered argument of the zero just proved is

    s-2y+b*y-T_d/2 = (sum_g (-1)^{bit_g} Z_g)/2.

Consequently the nonzero odd polynomial q_d(T_d/2+v), of degree at most three, vanishes on all 256 signed binary sums of Z. Its homogeneous cubic tensor is a nonzero scalar multiple of the socle tensor from D. This uses actual minimal-sequence support, not a conjectured full signed span.

**Consequences for exact pruning.** Write the cubic tensor as B. The 116 minimum triple class coefficients vanish, giving the signed homogeneous equations of [all-character split transport](all-character-split-transport-agent77.md). In addition, the 12 singleton characters are distinct and disjoint from triple characters (dual minimum distance six). In the expansion of B((sum chi_g Z_g)/2)^3, the coefficient of singleton chi_i is B(Z_i,Z_i,Z_i)+sum_j B(Z_j,Z_j,Z_i), since 1/2=3 in F5. Adding the centered linear part proves that one linear functional b on V satisfies B(y_i,y_i,y_i)+b(y_i)=0 for all i. The mark sign cancels since both expressions are odd. With normalized basis majority labels e_1,...,e_4, eliminate b: for every other assigned label v, B(v,v,v)-sum_j v_j B(e_j,e_j,e_j)=0. This is an extra homogeneous row on the derivative product, independent of z and every still-unassigned label.

## Strong search implementation and soundness

The strong version adds the [322 punctured profiles](punctured-profile-agent77.md) capacity inequality, A56's no-ten-pair-hyperplane bound, and the signed derivative nonvanishing test. Normalize the mark to binary type 4 by a binary row permutation and two matching low-bit translations. The feasible profile orbits are checked on one representative, since equality flips preserve feasibility and never flip the mark. On any subset of assigned types their span must have dimension at least ceil((sum m + maximum feasible minimum excess)/4).

For the derivative test, after extracting normalized basis powers (one less at the mark), let A be the assigned nonbasis product with one marked factor removed. Unknown residual factors, together with L_d, are relaxed to an arbitrary polynomial R' of degree rem+1. The nonzero genuine derivative is A R'. Compute the row rank r of multiplication by A and the rank of the complete signed-class equations on R'. The equation rowspace is contained in the multiplication rowspace; equality of ranks forces A R'=0 for every solution, so rejection is sound. If the mark is unassigned or residual degree exceeds two the current implementation skips this expensive test. The additional singleton cube relations of Theorem 2 can be inserted as further rows, using the same reasoning.

The [strong C++ search](../sims/one_outlier_strong77.cpp) uses the homogeneous signed-class filter, before the new singleton cube relations. It also intersects a last ordinary factor's domain with all complete coefficient equations, which are linear in that remaining label, and constructs group domains by subtracting forbidden basis sums using inverse scalars. Compile with GNU C++17. Run python3 punctured_profiles77.py --write; pass the profile file as the second program argument after the marked input. No completed exclusion is attributed to the further signed-cube optimization yet.

Author-level structural theorem and exact necessary filters. Independent review requested. No new complete original conjecture count.

## Later exact search variants

[Fast version](../sims/one_outlier_fast77.cpp) preserves strong77's mathematical filters, but precomputes all linear-covector label masks, intersects the domains as new subset sums are formed (with early rejection on any empty domain), and uses bilinear equations on the two remaining ordinary active factors. Every previously complete class contributes a bilinear form evaluated at the two labels, and newly complete classes give additional covector rows after the first is assigned. These exact restrictions are equivalent to checking the corresponding product equations, rather than a heuristic domain reduction.

[Signed version](../sims/one_outlier_signed77.cpp) additionally uses the singleton cube rows of Theorem 2, and the no-seven-pair-plane theorem (A56; also follows on this frontier directly because a seven-pair plane has an affine coefficient function with a nonzero period, contradicting Theorem 1). [Rank version](../sims/one_outlier_rank77.cpp) additionally tests affine relaxations of residual degree <=2 with at most one free coordinate: enumerate all 1 or 5 polynomial solutions, multiply the known product, and retain only if at least one product has injective multiplication by linear forms. This follows from full rank of the pure compression and is still a relaxation of actual factorization. Larger affine spaces skip this test. All variants compiled locally. They use the same second punctured profile input. See the marked-census handoff for exact completed prefixes; no unfinished pattern is counted.

[Rank-one signed derivative theorem](rank-one-derivative-agent77.md) and its Lean scalar core further constrain the derivative, but are not used in these search versions.
