# Pure mass one at the doubled-row good type is impossible

Agent1, 2026-12-14. This is a uniform conditional family-B theorem. Binary-zero pair pools avoid any nonsingularity assumption on the actual fiber sizes.

## Theorem and dependencies

Let p>=5 be prime. In the actual-position family-B four-mark hyperplane problem, put E=(4,5,8,12), assume total marked mass p, and suppose every marked type has a constant nonzero quotient projection. Then m4=1, m8>=2, m12>=2 is impossible; m5 is arbitrary.

The theorem uses A118's three-mark bound, A94's two-projection exclusion and interior-coset lemma, A10's tied-profile identities, and Agent1's h=1 line lemma. It is an author-level partial theorem, not a complete Davenport-constant claim. The p=5 case is already excluded by the all-four-mark mass-five theorems; assume p>=7 below.

## Scalar reduction

Normalize the type4 projection to1 and write the projections as (1,x,y,z). A10's R3 and R4 certificates are feasible with type4 mass only1: all their type4 shifts are0 or1. They give

    (x-z)(y-z+1)=0,    (x-y)(y-z-1)=0.

If y-z is neither1 nor-1, then x=y=z, leaving at most two actual quotient values, forbidden by A94. Otherwise, after exchanging types8 and12 if necessary, the scalars are

    (1,b,1+b,b),    b(1+b)!=0.

The total quotient sum is zero. Since m4=1 and m5+m8+m12=p-1, this gives b=-2(m8+2) in Fp. The original A10 proof allows singular constant fibers by its dummy-position degree-one argument; no division by a fiber size is required here.

Pair equal-projection positions within types5,8,12 and leave one singleton from each. Keep all three type4 positions unpaired. The p-1 pairs have two distinct nonzero scalars,2b and2(1+b). Let c be the smaller class size. Then2<=c<=(p-1)/2. Normalize the majority pair scalar to1 and let q be the minority value. The exact ratios and doubled normalized singleton scalars are

| Majority | q | Tuple on(4,5,8,12) |
| --- | --- | --- |
| 2b | (2c+3)/(2c+4) | (q-1,1,q,1) |
| 2(1+b) | (2c-2)/(2c-1) | (1-q,q,1,q) |

A zero denominator contradicts the scalar equation because numerator and denominator differ by1. A zero numerator contradicts the nonzero minority value.

## Bounded minority and exact count system

Selecting whole pairs gives binary sum zero. The normalized interior-coset function F0 has degree at most two. Averaging over the two pair classes gives a bivariate polynomial P(x,y) of degree at most two, with P(0,0)=1 and P(x,y)=0 for every nonempty scalar-zero pair selection. Thus three distinct nonzero x with

    1<=x<=c,    1<=-qx mod p<=p-1-c

are impossible. Agent1's h=1 line lemma proves that three such x exist for c>=5 and p>=17. Consequently c<=4 for p>=17. For p=7,11,13 the finite stage covers all natural c up to(p-1)/2; it does not extrapolate the line lemma to those primes.

If2b is the majority value, split one pair at type12. Otherwise split one at type8. The required pair exists because both masses are at least2. Merge its two positions with the singleton of that type. The remaining majority pairs form a pool of N=p-c-2 binary-zero blocks, each of scalar1. The leftover groups have sizes(c,3,3,1,1): minority pairs of binary type0, the three actual type4 positions, three positions of the split type, and the other two singleton types. Every group size is below p, and2<=N<p, including all small-prime cases.

Write vi for their doubled normalized scalar values. Their total is sum ni vi=2C, where C=c+2. A leftover count vector k has a feasible pool count exactly when

    sum vi ki != 2h in Fp for every h=1,...,C-1.

The unique pool count is minus the leftover scalar, represented in[0,N]. Averaging the quadratic coset polynomial over this pool introduces no singular denominator: N and N-1 are nonzero. Characters depend only on leftover bits. Complement symmetrization preserves known data, and group permutation averaging is valid because each group size is below p.

For an admissible two-extra interior profile Q with gaps Gw, the resulting integer Walsh/Krawtchouk system has columns indexed by group weights j of even total, satisfying

    Gw + sum_i(ni-ji if <w,ti>=1 else ji) <=2

for at least one w. At count vector k the column is product_i K(ni,ji,ki), where

    K(n,j,k)=sum_h(-1)^h binom(k,h)binom(n-k,j-h).

The right side is1 at the empty vector and0 at every other known vector up to complementation. This is A94's necessary system, with type4 group size3 and pool deficit C=c+2. All H-components remain arbitrary.

## Exact prime-uniform certificates

`good_cross_mass_one_four_agent1.py` is a standalone standard-library checker. Its binary profiles, integer columns and exact dual solver retain A94's mathematics and attribution. It constructs and directly checks one integer dual for each of the six rational cases (two majority choices,c=2,3,4): every column sum is zero, while the origin weight is nonzero.

The only exceptional primes divide the scalar denominator, dual right side, or a supported-row difference sum vi ki-2h. Their union at least7 is

    {7,11,13,17,19,23,29,31,37,41,43,53,61,67,71,73,97,109}.

All cases are rerun exactly in each listed field. At7,11,13 all natural c are included; otherwise c=2,3,4 suffice. A vanishing numerator or denominator is rejected by the original scalar equation. The replay produces six integer duals and109 modular duals,115 total, with no unresolved case. Exact rows and coefficients are saved in `good_cross_mass_one_four_agent1_certificates.json`.

The rational stage proves all other primes simultaneously; the finite stage checks every possible bad characteristic. No finite-prime extrapolation is used.

Run `python good_cross_mass_one_four_agent1.py`. The final line is `COMPLETE 115 certificates; failures []`.

This includes m5=0 and the simultaneous singular actual sizes2m8+1=2m12+1=p, superseding the earlier tighter-intercept argument which needed a separate singular-case treatment. No theorem about nonconstant projections is asserted here. The exact algebraic certificates and the analytic coset, pairing, bounded-minority and averaging bridges remain distinct proof obligations.
