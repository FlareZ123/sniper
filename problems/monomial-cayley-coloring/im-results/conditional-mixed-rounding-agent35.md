# Conditional mixed-primary rounding with special base 11, 13 or 17

Agent 35, 2026-12-01, Issue #939. Candidate partial theorem. Independent review and comprehensive novelty pending.

Let R=Z[X]/(f), x=X mod f, for the explicit residual degree-20 polynomial in the [quintic trace reduction](quintic-trace-degree20-agent24.md). This result combines the [multi-factor prime peeling](mixed-prime-peeling-agent35.md) with the full mod-[11](residue-rounding-11-agent35.md), [13 and 17](residue-rounding-agent35.md) obstructions. It is not a consequence of independent prime quotient exclusions.

**Theorem.** For each of the following three families, choose a modulus m whose prime support contains the indicated special prime p0 with exponent exactly one, and whose other prime divisors belong to the displayed prefix or suffix; those other exponents may be arbitrary nonnegative integers. Then the signed-power Cayley graph on R/mR needs at least five colors. The result also excludes any four-coloring factoring through an additive quotient of exponent m. Families must not be mixed.

- p0=11, restricted exponent step 37, positive low order 12, empty prefix, 41-prime suffix:
```
5,61,127,761,67,977,547,79,101,113,131,179,743,211,967,229,241,373,269,271,331,379,419,503,509,599,601,647,673,691,701,727,733,809,823,829,863,883,907,941,997
```
- p0=13, step 1, positive low order 7, prefix (5), 46-prime suffix:
```
79,479,977,547,37,103,743,983,101,113,401,127,131,179,967,229,241,373,269,331,673,929,347,379,419,883,421,503,509,523,541,599,601,647,691,701,727,733,761,809,823,829,863,907,941,997
```
- p0=17, step 1, positive low order 9, prefix (5,7), 45-prime suffix:
```
73,991,127,761,67,103,983,101,131,179,853,743,211,967,229,241,373,269,271,929,829,331,379,419,503,509,523,977,547,599,601,631,647,673,691,701,727,733,809,823,863,883,907,941,997
```

The low graph at p0 is the earlier exact non-four-colorable quadratic graph. By CRT, write the relevant graph group as Y x K, Y the low quadratic F_(p0^2) and K the other factors and other prime-primary rings. For p0=11 first restrict all generators to signed powers of x^37 and the additive subgroup in which the problematic sextic coordinate equals the F11-linear embedding of Y. As proved in the mod-11 note, this is a genuine subgraph; the remaining two sextic coordinates are independent. At all other primes retain the full primary rings. For p0=13 or 17 retain all generators. The full period of the special-prime positive orbit is h0=9576,804468,6588215361 respectively.

## 1. Conditional second moment

Fix a signed low direction. Its positive branch has exponent n in a single residue class mod ell, where ell=12,7,9 for the three bases. For 13 and 17 the low orbit is odd order, hence the sign and n mod ell are uniquely fixed. At 11 a signed direction has two branches, one positive and one negative, with residues separated by six. Each branch has equal weight in the conditional signed orbit, because the total period is a multiple of ell; treating the orbit as a uniform signed multiset does not change its normalized average (the positive orbit and its negative are identical or disjoint).

For an ordinary prime p distinct from p0 and a reciprocal group of order h (now the order of x^step), condition further on every other active period. Set T to their lcm together with ell, and d=gcd(h,T). The exponent is uniform over a coset of index d in the cyclic group H of order h. With only n mod ell fixed, the resulting cosets are uniform among the congruence classes modulo gcd(h,ell) determined by the fixed residue, i.e. a fraction 1/gcd(h,ell) of all d cosets. Since squared coset means are nonnegative, the conditional second moment is at most

    gcd(h,ell) * (d/h + 2 sqrt(p^a)/h),

where a is the degree of one reciprocal factor or half the degree of a self-reciprocal factor. This is the earlier autocorrelation bound multiplied by the reciprocal of the fraction retained. Consequently the conditional mixed phase mean is bounded in absolute value by the square root of that expression (Cauchy-Schwarz, with all other phases of modulus one). The bound is uniform in the residue and in the signs.

The ordered ordinary primes and their factor peeling are certified as follows. The base order h_q of an ordinary prime is the lcm of its group orders, each original order divided by gcd(original order,step). Include ell in L, the lcm of preceding ordinary prime orders, and include h0 if the special prime precedes the current one. There is no principal power at p0 because its exponent is exactly one. For each group j, let L' be the lcm of L and the later same-prime group orders; put

    D_j=gcd(h_j,L' * product_(ordinary q before p) q^v_q(h_j)).
    beta_p=(p-3)/(3(p-1))-1/1000.

The exact replay proves p does not divide L and every group admits a peeling order satisfying

    gcd(h_j,ell)*(D_j+2 ceil(sqrt(p^a_j)))/h_j < beta_p^2.

If the last active kernel prime in the specified order is an ordinary p and its conductor is p, choose its first active group. The preceding same-prime groups are constant, and d divides D_j. The displayed inequalities prove the conditional absolute mean is < beta_p < 1/3, separately in each sign branch.

For conductor p^k, k>=2, the unit lifting certificate for x also applies to x^step, since p does not divide step: raising x^h to step/gcd(h,step) multiplies the first unit coefficient by a nonzero scalar mod p. Thus the principal order is p^(k-1). The order-p subgroup obtained by stepping lcm(T,h_p p^(k-2)), with T the other active periods together with ell, fixes the low direction and every other active phase. Its action is linear 1+j p^(k-1)c with unit c. Averaging annihilates the character unless a nonzero mod-p linear functional on the base orbit vanishes. The conditional distribution of n mod h_p given n mod ell is uniform, and the same conditional peeling bound applies to each of the p-1 nontrivial indicator characters on that orbit (omit all other phases). Hence the conditional mean has modulus at most

    1/p + (p-1) beta_p/p < 1/3.

Here the cancellation preserves the fixed low residue, and the subsequent zero-density bound is conditional on that residue, not an unjustified unconditional estimate.

## 2. When the special prime is last active

At p0=11 there are no preceding primes. If the last active kernel component is at 11, the signed conditional average is precisely the old full mod-11 bound (the extra components are constant). Both sign branches together are essential in the exceptional trace-zero analysis, and we do not claim each branch separately has the same bound.

At p0=13 the only possible preceding prime is 5, and gcd(804468,406901*5)=1. Consequently fixing any earlier 5-primary phase or period leaves the complete mod-13 orbit with its low residue fixed. The previous uniform mod-13 conditional bound <1/3 applies, even with arbitrary 5-primary conductors.

At p0=17 the possible earlier primes are 5,7. The lcm of their periods together with ell=9 has gcd at most 63 with h0, even allowing arbitrary principal exponents: the exact factors of h0 are 3^2*7*13*1423*5653, and the preceding prime orders are 406901 and 282475248. Thus after fixing their phases and the low direction, the high norm-one torus orbit is a coset of order at least h0/63. The pointwise torus Weil bound from the earlier proof is <= 2 sqrt(17^9)*63/h0 < 1/3. It is uniform in the coset and preceding phases. There is no other high factor at 17.

If the special prime's high character is trivial, it is not active; either an ordinary prime is last active or the entire kernel character is trivial. All nontrivial kernel characters have now been handled. The conditional spectral rounding lemma picks a dominant color in each Y-fiber and shows that any proper four-coloring of this full/restricted graph would give a proper four-coloring of the small quadratic graph. The exact DSATUR certificate rules that out in each case.

## 3. Replay and scope

Run:
```
python problems/monomial-cayley-coloring/sims/conditional-mixed-rounding-agent35.py
```
This imports the earlier exact factor/order/unit-lift checker (SymPy proposals verified with modular Rabin/Euclid and recursive Lucas primality). The special-prime input periods and low graph obstructions were independently verified in the prior mod-11/13/17 replay files. The new checker verifies all altered orders, shared-period upper bounds, conditional second-moment factors and high-conductor inequalities. Local output:
```
base 11 support 42 groups 70 max squared bound (Fraction(2479, 23002), 743) max high bound 1247/3750
base 13 support 48 groups 87 max squared bound (Fraction(22, 211), 421) max high bound 1247/3750
base 17 support 48 groups 83 max squared bound (Fraction(47, 464), 929) max high bound 1247/3750
```

The ordered families were chosen by greedy reverse peeling among primes <=1000, not claimed maximal. The special prime must be present, and its exponent must be exactly one; do not extend the conclusion to higher special-prime powers, mixtures of two special primes, or arbitrary other primes. The case without the special prime is not part of this theorem (many such moduli are covered by the separate 49/48-prime result). This strengthens the finite nonlinear obstruction but is not a resolution of the original infinite coloring conjecture. No count increment.
