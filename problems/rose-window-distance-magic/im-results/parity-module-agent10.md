# Exact all-order linear parity relaxation of the exceptional signed tiling

Agent 10, 2026-12-03, issue #2646. Continuation of the [primitive signed-tiling reduction](primitive-offset-parity-agent6.md) and [triality](triality-moments-and-pairs-agent10.md). This is an analytic characterization of a relaxation, **not** unrestricted distance-magic existence or nonexistence.

## 1. Statement

Use the primitive regime: on side s the unique even type has signed frame v_s=2u_s, with four integral half-offset coordinates; one quartet is homogeneous of parity s and the other mixed (swap side names if necessary). The two linked odd frames are the displayed Hadamard half-sign transforms from the triality note. All offsets are nonzero and distinct in absolute value within each type. The common gcd of the eight half-offset coordinates is one (equivalently the full six-type offset gcd is one).

Write the homogeneous and mixed pairs of half-offsets as (a_s,b_s) and (c_s,d_s), respectively, *regardless of their actual quartet order*. Define the odd positive integer

    J = lcm_{epsilon,eta in {+1,-1}}
        oddpart gcd(c_0,d_0,c_1,d_1,a_0+epsilon*b_0,a_1+eta*b_1).

Here oddpart removes all powers of 2; the nonzero mixed coordinates make each gcd positive. A parity cover means a finite sum over F2 of arbitrary valid-parity centered tiles (slot multiplicities counted modulo two, without any restriction on overlap or the range of the individual labels), whose formal odd-label polynomial is the full interval polynomial P_h, with odd count of each of the six types. It is not required that the counts be h, or that individual tiles be injective. For every odd positive h:

**Theorem. A parity cover exists if and only if J divides 3h. Consequently any actual primitive signed-interval tiling requires J | 3h.** This is an exact characterization of the linear parity relaxation, not just a finite modulus test. In particular J=1 patterns cannot be ruled out by any F2-linear functional on signed label multiplicities together with the six count parities.

For example, for every odd m>=3, take half-frames

    u_0=(2,2+2m,6m,11m),
    u_1=(1,1+4m,8m,15m).

The homogeneous pairs occur first; direct substitution in the linked frames gives nonzero, distinct absolute offsets in every type for m>=3. The global half-gcd is one and J=m. Thus these are legitimate primitive patterns whose odd-cover degree must be divisible by m/gcd(m,3), irrespective of integer center choices. This does not claim existence at that degree.

## 2. A two-generator-per-type module

Work in R=F2[y], y=x^2+x^(-2), with odd Laurent polynomials in x represented uniquely as A(y)x+B(y)x^(-1), a free rank-two R-module. This follows by the recurrence multiplying any odd monomial by y to give the two adjacent odd monomials; uniqueness follows either by highest Laurent exponent or by evaluating at x and x^(-1). Negation swaps the two coordinates. For a type with quartet polynomials E=x^a+x^(-a)+x^b+x^(-b), F=x^c+x^(-c)+x^d+x^(-d), its tile polynomial is

    T(C)=x^C E+x^(-C) F.

Let T0=T(C0), T1=T(C0+2), C0=0 for odd offsets and 1 for even. All centers of the required parity arise from the recurrence T(C+2)=y T(C)+T(C-2); modulo two, the count marker for the type is evaluation of the coefficient at y=0. More precisely, the augmented vectors (T0,e_t),(T1,e_t) in R^2 + F2^6 generate all placements under multiplication by y and addition (y acts as zero on the markers), and each polynomial combination expands to actual finite placement sums by the recurrence. The fixed-odd-count membership criterion is therefore

    P_h + sum_t T0_t in M,
    M = sum_t R (T1_t+T0_t) + R y T0_t.

Indeed coefficient polynomials for T0,T1 must have constant coefficients summing to one, and subtracting one T0 per type gives exactly these generators. Write U=E+F. The determinant of T0,T1 in the basis (x,x^(-1)) is U^2 (viewed in R), by evaluating each at x and x^(-1): the evaluation determinant is (E^2+F^2)(x^2+x^(-2)); the basis evaluation determinant is y. The determinant of the two generators for an even type is thus y U^2. The module has rank two because U is nonzero for a valid even frame. Membership can be checked locally at every irreducible of the PID R, for example by Smith normal form.

## 3. No obstruction at y=0

For an even type, E,F lie in R and are divisible by y. Since the half-vector has odd Hamming weight modulo two, U=y mod y^2: each x^(2u)+x^(-2u) is y modulo y^2 for odd u and zero modulo y^2 for even u. In coordinates, T0=(E,F), T1=(yE+F,E+yF). Hence the generators for this one even type also generate U(1,1) and y(E,F). Over the localization at y these generate exactly all (r,s) with r,s divisible by y and r+s divisible by y^2. To see sufficiency, use y(E,F) to match the coordinate sum (its sum is yU), then use U(1,1) for the symmetric remainder.

Each odd-type T0 is symmetric, and its coefficient of (1,1) is divisible by y: each odd pair x^k+x^(-k) equals (x+x^(-1)) times a polynomial in y taking value 1 at y=0, and four pairs sum to zero there. This same identity shows P_h divisible by y in both coordinates, because it consists of 24h symmetric odd pairs. The two even-type coordinate sums are each y modulo y^2, so cancel. Thus the required membership holds at y=0 for every odd h. In fact M has local index determinant y^3 up to a unit: every odd generator has coordinates divisible by y and coordinate sum divisible by y^2 (for odd-type T1, the sum equals U(x^2+x^(-2))/(x+x^(-1))), and the even generators also have those properties.

## 4. All other local primes and the triality zero criterion

Let p(y) be an irreducible other than y, choose root y0 and a nonzero x=ζ with ζ^2+ζ^(-2)=y0 in the algebraic closure of F2. Its order m is odd and >1; y0 is nonzero. Here y is a unit, so M locally is generated by the ordinary T0,T1 of all six types; the fixed-count correction sum T0 can be dropped. If some U(ζ) is nonzero, its determinant U^2 is a unit and there is no obstruction.

For one side write u=(u1,u2,u3,u4), r_i=x^u_i+x^(-u_i). The even-frame total U0=(sum r_i)^2; the two odd frames consist of the two sign-parity classes of the 16 half-sign sums, so U1+U2=product r_i. If all three totals vanish at ζ, some r_i=0. When a coordinate r_i=0, its two exponential choices both equal 1 at ζ; the two sign-parity sums each reduce to the product of the other three r_j. Thus another r_j=0. The remaining two r values agree by U0=0, which means their exponent residues are equal up to sign. Conversely these conditions suffice. Precisely, all three U vanish iff either all four half-offsets are zero modulo m, or two are zero and the other two are nonzero and congruent up to sign modulo m.

In the latter case the two linked odd frames also each have two zero and two equal-up-to-sign nonzero offset residues (nonzero residues now ±2u modulo m). Of the three types, precisely one has both nonzero residues in the same quartet, and two have them split between quartets. This is obtained directly from the two displayed Hadamard matrices: if the even nonzero pair is in positions 12 or 34, both odd types are split; for positions 13 or 24 the first odd type is split and second not; for 14 or 23 the second odd type is split and first not. Reversing the relative sign of the two nonzero coordinates only changes which pair of entries in a given type is nonzero, not the split classification. For a split type E(ζ)=F(ζ)=ζ^(2u)+ζ^(-2u)≠0; for a nonsplit type E(ζ)=F(ζ)=0.

## 5. First nonzero local order and exact obstruction

Use the formal parameter x=ζ(1+t). Then y-y0=y0 t^2+O(t^4), and p(y) has t-order two (finite-field irreducibles are separable). All U for even offsets are in R and for odd offsets are (x+x^(-1)) times an R-polynomial, so their p-valuations equal half their t-orders. Let the nonzero half-coordinate pair have parity sum b in F2. The two zero coordinates have parity sum 1+b. Put R0=ζ^u+ζ^(-u) for either of the nonzero residues up to sign, E0=R0^2.

If b=1, U0 has t^2 coefficient E0, while U1,U2 have zero t^2 coefficient. If b=0, U0 has zero t^2 coefficient, while BOTH U1,U2 have coefficient E0. Here and below all have zero constant and linear coefficients. For U0 this follows from squaring: the first-order term of r_i is u_i mod2 times r_i(ζ). For the odd types, permute the two nonzero half-coordinates to positions 1,2 and sign-normalize their residues to u. Such signed permutations preserve U0 and preserve or interchange the two scalar odd totals. The odd frames have two zero residues and two equal-up-to-sign nonzero residues ±2u. For an odd exponent k, the coefficient of t^2 in x^k+x^(-k) is ζ^(-k) if k=1 mod4, and ζ^k if k=3 mod4; this follows from the integer binomial coefficients for k and -k. The two zero-residue pairs contribute 1+1=0. Orient the two nonzero exponents to the same residue; their difference is twice a sum or difference of the two zero half-coordinates, directly from the Hadamard rows. Their t^2 coefficients therefore sum to (1+b)E0. This proves the claimed order. For an all-zero side every U has t-order at least four, since the four odd pairs have identical t^2 coefficient 1 and the even total is a square of terms of order at least two.

The two sides cannot both be all zero modulo m by the primitive gcd condition. Consequently the minimum p-order of the U totals is one. Let W=x+x^(-1), a unit at ζ. In the coordinate basis (x,x^(-1)), write a vector as B(1,1)+D(1,0) with D=A+B. For a tile at C, evaluation of its symmetric and antisymmetric coordinates gives

    B mod p = E(ζ)(ζ^C+ζ^(-C))/W(ζ),
    D = U (x^C+x^(-C))/W.

The latter follows by adding the reversed polynomial. Thus all D are divisible by p; divide that coordinate by p to examine the normalized local module. At least one type has U of order one, and at least one of its two consecutive centers has ζ^C+ζ^(-C) nonzero (m>1 odd cannot divide C and C+2). Hence the normalized module has a vector with nonzero second coordinate modulo p.

If on some nonzero side b=1, at least one odd type is split, with E(ζ)≠0 and U order>=2. If b=0 but the even type is split, that type also has E(ζ)≠0 and U order>=2. In either situation the normalized module has a nonzero symmetric vector modulo p (take an appropriate one of its two centers); combined with the preceding vector it has unit determinant. It therefore contains every symmetric target locally.

The sole bad case is b=0 with the nonzero pair in one quartet of the even frame. Because exactly one quartet has homogeneous half parity, the nonzero pair must be that homogeneous quartet. The two odd types are split with E(ζ)=E0 and U t^2 coefficient E0; the even type has both coordinates zero modulo p in the normalized module. Thus for each odd-type generator its normalized second coordinate is a fixed nonzero constant times the first: the constant is the reciprocal of the t^2 coefficient of p(y), independent of side, type and center. An all-zero side contributes zero to both normalized coordinates modulo p. If BOTH sides are bad or all-zero, all normalized generators lie on this same nonhorizontal line. On a nonzero side a minimal-order type has determinant U^2 of p-order two; after dividing the second coordinate by p this determinant has order one. Hence the normalized module is exactly the index-p submodule lifting that line (the inclusion and equal determinant valuation suffice over a DVR). A symmetric vector is in it iff its first coordinate vanishes modulo p.

Since P_h is symmetric, its local obstruction in this sole bad case is P_h(ζ)=0. Its geometric series of 48h consecutive odd exponents vanishes iff ζ^(96h)=1 (ζ^2≠1), i.e. iff m | 3h.

## 6. Assemble the divisibility criterion

For an odd m>1, a side is bad or all-zero exactly when m divides both mixed half-offsets and at least one of the sum or difference of the homogeneous pair. Therefore m occurs as an obstructing root order for the two sides together iff it divides one of the four gcds defining J. Every odd m has a primitive m-th root in the algebraic closure of F2. The local criterion at every prime other than y is thus equivalent to J | 3h. Together with Section 3 and the PID membership criterion this proves both directions of the theorem.

The explicit example family in Section 1 has J=m because the mixed half-gcd is m and the homogeneous differences are multiples of m. The primitive half-gcd is one because the second homogeneous pair includes 1. Its linked odd absolute values can be checked directly from

    side 0: (-7m-4,15m,3m-4,-19m);
            (7m,-19m-4,-15m+4,-3m).
    side 1: (-11m-2,19m,3m-2,-27m);
            (11m,-27m-2,2-19m,-3m).

These four lists have distinct nonzero absolute entries for all odd m>=3, as do the even frames.

## 7. Exact diagnostic and remaining problem

The companion checker [rose_parity_module_agent10.py](../sims/rose_parity_module_agent10.py) uses bit-packed F2[y] arithmetic, exact gcd of all 2x2 minors, and tests augmented membership by determinants. It independently tests the theorem on 6,936 primitive frame pairs (generic, deliberately common-root, and the explicit forced-divisor families), 110,976 exact membership decisions for h=1,3,...,31, all PASS; local y-index is always y^3. This is a diagnostic of an analytic theorem, not an exhaustive tiling search.

For the previously known nonlayerable modulo96 example the new J equals 1. Thus linear parity invariants alone cannot exclude that entire pattern; the earlier first-moment carry rank failure applies to its particular schedule. The remaining difficulty is genuinely nonnegative/integral disjoint tiling with exactly h copies of each type, rather than a parity equation. No unrestricted solution or verified-original increment; independent review and full primary-source priority pending.
