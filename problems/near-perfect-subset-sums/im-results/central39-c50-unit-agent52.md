# Central r39: exact C50 signed refinement for cyclic unit-separated double+single

A52, issue #4021. Continuation of [C25 classification](central39-c25-agent52.md) and [four further exclusions](central39-c25-mod4-agent52.md). Author-level exact reduction, not a proof of nonexistence of this branch.

Assume C25 extras E=(0,0,1), so unsigned multiplicities n_x=3+mult_E(x). Let b_x count elements over x whose C16 coordinate is odd. The existing binary theorem gives total B=15 or31 after parity translation. The exact C10 census and C16 first-incidence check in [the elementary C5 reduction](central39-c5-elementary-agent52.md) restrict the low-digit totals (sum of b_x for x=a mod5) to four ordered arrays:

    (3,3,3,3,3), (6,7,6,6,6), (7,6,6,6,6), (8,5,6,6,6).

The unsigned low profile is fixed as (17,16,15,15,15); no normalization of b beyond the global parity translation is used.

**Theorem.** Across these four low-parity arrays there are exactly 15,626 signed C50 uniform multiplicity arrays, before the C16 first-incidence check. The numbers are 1, 6875, 6875, 1875, respectively. Exactly 1,19,19,10 pass that necessary C16 congruence, a total of 49. These 49 are not asserted to lift to perfect bases.

## Signed digit-moment sieve

Use the four conditional high-digit moments of the cyclic census, now with the signed product

    F(z,g,v)=prod_(a,h) (1+zg^a exp(vh))^(n_(a,h)-b_(a,h))
                         (1-zg^a exp(vh))^b_(a,h).

The coefficient of z^39 g^(y+5c) is signed by (-1)^(number of odd inputs). To have uniform C50 output, its conditional high-digit moments including the carry c all vanish modulo 5. Conversely all five moment equalities imply signed output coefficients vanish modulo 5 by the five-point Vandermonde matrix. The zeroth moment follows from the low C10 input. The first through fourth moments are necessary even if no exact lift exists.

Set u_(a,+)=zg^a/(1+zg^a), u_(a,-)=-zg^a/(1-zg^a). The degree-k cumulant is

    A_k = sum_a [N_(a,k) L_k(u_(a,+))
                 + T_(a,k)(L_k(u_(a,-))-L_k(u_(a,+)))],

where N_(a,k)=sum_h n_(a,h)h^k is known, T_(a,k)=sum_h b_(a,h)h^k is unknown, all modulo 5, and L_k is the Stirling polynomial from the cyclic census. The same Bell polynomials for A1+c,A2,A3,A4 give the four moment equations. This is obtained simply by splitting the signed and unsigned input factors in the formal logarithm. The Python certificate constructs every monomial of total degree <=4 in the ten u variables; coefficient extraction removes specified factors, includes their signs, and records the low-output carry powers. If the monomial requests more factors than available, that term is zero when multiplied by the corresponding cumulant expansion, equivalently it contributes zero in the specified-index DP. More explicitly, the rational-series coefficients for such terms need not be zero individually; see note below on why their evaluation is safe here.

For all four low arrays, each positive and negative low count is at least 3. Thus only a degree-four monomial u_i^4 can exceed a low count, and only when that count is exactly 3. In characteristic 5, the actual term combining all Bell contributions for u_i^4 is 4! times the fourth elementary symmetric polynomial in the high digits of those three signed inputs, which is zero. Therefore setting that unavailable coefficient tensor entry to zero preserves the moment equation for every genuine b array. It may relax the moment equations for infeasible abstract moment tuples, but those are not used to exclude any genuine array. The exact final uniformity check eliminates any such extras.

As before, solve linear equations for T1, then T2, then jointly linear T3,T4. Before solving the final system, retain only prefixes realizable by an exact bounded low-row composition of b_a. For each such (T1,T2), enumerate every exact low-row composition having those two moments, compute the ten-coordinate linear signature of its T3,T4 contribution, and perform exact meet-in-the-middle equality against the remaining right hand side. No high-digit affine quotient is taken. This enumerates every possible b array passing the moment sieve.

The compiled search tests the resulting signed degree-39 coefficient at primitive C25 roots modulo 101,151,251. All perfect arrays pass. The final C++ checker evaluates every signed C25 group-ring coefficient exactly with signed 128-bit integers (absolute value bounded by binom(78,39)<2^75), not merely at roots. Since unsigned output is already exactly uniform, all signed coefficients being zero is equivalent to exact C50 uniformity.

## Necessary first-incidence lift

For a nonempty C50 label i, let D_(y,i) be the through-index count for a specified input of label i. Let S_i=sum of the C16 coordinates in that entire fibre, so S_i=(i mod2)n_i+2T_i. The sum of C16 coordinates of all 39-subsets at fixed C50 output y is (N/50)*(y mod2+7) modulo16. This follows by summing the eight values of the specified parity. Substitute the known parity base, reject an odd right hand side, and divide by two to obtain an affine linear system modulo8 in T. Exact row and column elimination by minimal 2-adic valuation decides solvability of that system, without asserting an actual lift.

| Low parity counts | Feasible moment prefix records | Exact bounded moment arrays | Successive modular root passes | Exact C50 uniform | C16 first-incidence pass |
|---|---:|---:|---|---:|---:|
| 3,3,3,3,3 | 3125 | 17 | 1,1,1 | 1 | 1 |
| 6,7,6,6,6 | 390625 | 20640090 | 211396,8214,6877 | 6875 | 19 |
| 7,6,6,6,6 | 390625 | 21307785 | 218426,8305,6883 | 6875 | 19 |
| 8,5,6,6,6 | 78125 | 3458776 | 35998,2085,1876 | 1875 | 10 |

Run `python3 sims/central39_c50_unit_agent52.py` (NumPy and g++). It builds both C++17 checkers, constructs the moment systems, asserts all counts and prints all 49 surviving b vectors. Component computations and direct exact filtering run locally; the direct exact filter was also checked without the optional large-prime prefilter, giving identical outputs.

## Remaining work

The cyclic E=(0,0,5) branch has not received a full signed census; it has 146 low C10 parity profiles after first-incidence. The elementary double+single and noncollinear branches have respectively 16 and 40 mixed parity profiles after exact line-sum tomography and first C16 lift; the collinear elementary tomography is unfinished. The unit-separated cyclic case has 49 residual signed profiles. A direct search for equal full mixed-fibre sums among subsets of at most six nonempty C50 fibres did not find a collision in its unique B=15 profile. That search failure is not an existence claim. Stronger higher-primary constraints or a new packing argument are needed. No complete Q12 or verified original count change.
