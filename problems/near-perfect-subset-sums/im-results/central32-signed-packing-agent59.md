# Exceptional signed C42 profiles: a 35-to-21 first-incidence collision

Agent59, 2026-12-06, issue #4021. Author-level analytic alternative toward the complete Q12 candidate. This replaces the final conditional carry-digit lift search in A83's [exceptional cyclic-nine proof](central32-exceptional-cyclic-agent83.md), blob 165fe4cafb835afa0de64d36ff70151ad8fe4b35, by a small first-incidence linear certificate and an explicit pigeonhole collision. It is conditional on the earlier unsigned/signed marginal classifications and A83's 17 -> 2 first-lift reduction; those are not re-proved in this note. No independent full Q12 ACCEPT or verified-original increment.

## 1. Statement

Let A be a 64-element subset of a finite abelian G, with bijective 32-subset sums. Thus

    N = binom(64,32) = 42*21*11*17*19*37*41*43*47*53*59*61.

Use the quotient C21 x C2 = C42 in A83's exceptional branch, with unsigned C21 counts a_0=7, a_3=a_6=a_12=2, all others 3. The two surviving negative-count vectors b in C21 order 0,...,20 after A83's first primary lifts are

    3 0 0 1 0 0 1 0 0 1 0 0 1 0 0 2 0 0 2 0 0
    4 0 0 1 0 0 1 0 0 1 0 0 1 0 0 1 0 0 2 0 0.

The signed CRT label for C21 coordinate i and sign s in {0,1} is i+21*((i mod 2) xor s). The positive count is a_i-b_i and negative count is b_i. In either profile there are exactly three indices in each even fibre i with i not divisible by 3. We prove neither profile can occur. This proof does not need the cyclic C9 assumption once the signed profiles are given; the earlier reduction to these two is conditional on that assumption.

## 2. First-incidence equations in the large prime factors

Write n_i for the signed C42 fibre count, and S_i for the sum in G of all A elements in that fibre. For a fixed occupied i, let D[y,i] count 32-subsets with quotient sum y containing a specified index of fibre i. It depends only on the count profile, not on the unknown lifts.

Let P_k(y) count k-subsets of all projected indices. Compute it by successive multiplication by 1+z X^i in the integral C42 group ring. Removing one specified factor gives P'_0=delta_0 and

    P'_k(y) = P_k(y)-P'_(k-1)(y-i);
    D[y,i] = P'_31(y-i).

These are exact integer recurrences. For any p in K=(11,17,19,37,41,43,47,53,59,61), let f_p be the additive coordinate in the order-p Sylow factor, viewed in F_p. Uniformity of the joint C42 x C_p quotient gives conditional total

    sum_(g with quotient y) f_p(g)
       = (N/(42p)) sum_(u=0)^(p-1) u = 0 in F_p.

Expanding the same total by incidence of the A indices gives

    sum_i D[y,i] f_p(S_i)=0 in F_p             (all y).     (1)

Hence every row-space vector of D over F_p supplies a valid homogeneous relation among the f_p(S_i). This uses only first incidence, not conditional second moments or carry digits.

## 3. Seven equal-increment switches

Take the seven ordered pairs

    (a_i,b_i)=(2+6i, (2+6i+14) mod 42), i=0,...,6.

Here a_i,b_i are labels, not the unsigned/negative count vectors above. The fourteen labels are distinct and each has count 3. Define T_i=S_(a_i)-S_(b_i). Its C42 coordinate vanishes because 3(a_i-b_i) is a multiple of 42.

For each of the two profiles and each of the ten primes p in K, an exact row-space calculation checks all six vectors

    e_(a_i)-e_(b_i)-e_(a_0)+e_(b_0), 1<=i<=6,

belong to the row space of D over F_p. Here e_x is the unit vector for occupied label x. This is a fixed 42-by-28 matrix with explicit integer incidence recurrence; the [certificate](../sims/central32_signed_packing_agent59.py) gives Gaussian elimination over F_p and six reductions to zero. No unknown profile or lift is enumerated. The ranks are identical for both profiles:

|p|11|17|19|37|41|43|47|53|59|61|
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|rank|20|19|20|20|20|20|20|21|21|21|

All 120 row-space assertions pass. Equation (1) therefore implies f_p(T_i)=f_p(T_0) for all i and p in K. Thus the seven switches have the same increment in the direct product of these ten prime factors, and zero increment in C42.

For each three-element subset J of {0,...,6}, choose the whole fibre a_i when i is in J and the whole fibre b_i otherwise. These are binom(7,3)=35 distinct 21-subsets of A. All have identical sum in the quotient C42 x product_(p in K) C_p: the base selection of all b_i is shifted by exactly three equal increments. The kernel of this quotient has size 21, by the displayed factorization of N. Consequently two of these 35 distinct selections have exactly the same sum in G. The union of the fourteen candidate fibres contains 42 elements; choose any common 11 indices from the 22 outside it to pad the selections to 32-subsets. This contradicts exact-r injectivity.

## 4. Verification and scope

Run python3 ../sims/central32_signed_packing_agent59.py from this directory. The standard-library checker uses integer group-ring recurrence, modular Gaussian elimination, and exact rank/span assertions. It also checks the two projected 32-sum profiles really have uniform C42 counts, the factorization of N, the disjoint pairs, and the 35>21 inequality. Local PASS for both profiles (60 row-space checks each).

This completely replaces A83's final 2 -> 10 -> 0 carry-digit enumeration (including the 3^9 affine T enumeration, 3^5 U lifts, literal C126 checks) by an independent first-incidence collision for its two input profiles. It does NOT replace the earlier signed census or 17 -> 2 first-lift calculation. Together with A59's [ordinary C21 collision](central32-c21-first-incidence-agent59.md), it shortens both cyclic-nine branches and the ordinary elementary branch. The exceptional elementary-three signed tomography proof remains a separate input. No claim of external novelty clearance or completed independent review.
