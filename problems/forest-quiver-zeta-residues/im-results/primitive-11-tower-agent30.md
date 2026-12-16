# Two-stage 11-adic tower obstruction for the intermediate pole (A30)

2026-12-13; issue #4812. Conditional author-level extension of [A54's exact intermediate pole](intermediate-pole-pairing-agent54.md) (blob b08412f36cc8a5174f23e2c3a82aeeeb543d39b9) and the [maximum-sibling signed reduction](character-lattice-and-max-sibling-agent30.md). No claim of full cancellation exclusion, priority, or independent review.

> **Stronger continuation:** [Short tower relations](short-tower-relations-agent30.md) extends the upper classification to six, classifies lower products through nine with a geometric restriction through ten, and strengthens the maximum-sibling bound to nine upper differences. The earlier theorem below remains valid but is not the strongest bound.

## Theorem

Let F = F_41(y), y of exact order 121, beta = 20 of order 20, xi = beta*y of order 2420, E = F_41(y^11), and R(u)=(1+u)/(1-u). A54 gives, for a zero in the M=1089, w=121, q=n=2 resonance, the necessary identity

    product_i R(xi^t_i) = (-1)^(1+sum_i s_i),
    t_i = 1089(l_i-s_i)-m_i,

where m_i is the internal prefix mass, l_i the leaf count, s_i the reverse bit along the two-maximum connector. All arguments differ from +/-1. Partition the cuts into upper U (11 does not divide t_i), lower V (11 divides t_i but 121 does not), and scalar W (121 divides t_i). Equivalently these divisibility tests apply to m_i. Then:

1. If |U| <= 5, necessarily |U| is 0, 2 or 4. Every upper factor pairs with another upper factor by xi^t_i = -xi^t_j or xi^(t_i+t_j) = -1, i.e. t_i-t_j or t_i+t_j is 1210 mod 2420. Their products are respectively +1 and -1. This holds regardless of how many lower or scalar cuts occur.
2. In this case |V| cannot be 1,3,5,7,9, again regardless of |W|. More generally, no product of an odd number <=9 of lower-level factors is in F_41^*.
3. For two common-attachment equal-mass maximum-leaf reverse suffixes of mass A<=120, let z_s in {-1,0,1} be the signed difference of their proper prefix sets, 1<=s<A. The previous reduction requires product R(xi^(1089-s))^z_s=-1. Then at least **six** nonzero z_s must have 11 not dividing s, even if arbitrarily many lower-level differences are present. This strengthens the prior support>=9 theorem by constraining the type of differing positions; it does not replace that theorem.

The new field decomposition is useful when there are many cuts but only a few upper-level cuts, outside A54's original small-total-support classification.

## Proof of upper-level pairing (at most four)

The exact orders ord_121(41)=110, ord_11(41)=10 imply [F:E]=11. Thus 1,y,...,y^10 form an E-basis. For j upper factors u_i=xi^t_i, the necessary equation is product R(u_i)=C in E^*. Expand

    product(1+u_i) - C product(1-u_i)=0.

For C not +/-1 every subset monomial has nonzero coefficient in E, and a singleton subset sum of the exponent residues modulo 11 contradicts basis independence. Such a singleton exists for every multiset of j<=4 nonzero residues modulo 11. Indeed scale one residue to 1, independently negate the others to lie in [1,5], then sort. Negating an entry translates the multiset of subset sums (by the negative of that entry). This reduces to the 1,5,15,35 multisets below, whose singleton check is elementary and exhaustive:

    from itertools import combinations_with_replacement
    from collections import Counter
    for j in range(1,5):
        for tail in combinations_with_replacement(range(1,6),j-1):
            a=(1,)+tail
            S=Counter(sum(a[i] for i in range(j) if (s>>i)&1)%11
                      for s in range(2**j))
            assert 1 in S.values()
            if j%2:
                T=Counter(sum(a[i] for i in range(j) if (s>>i)&1)%11
                          for s in range(2**j) if s.bit_count()%2)
                assert 1 in T.values()

Hence C=+/-1. If negative, replace any one u by its inverse, using R(u^-1)=-R(u), and work with C=+1. The expansion now says that the sum of odd subset monomials vanishes. For j=1,3 the odd singleton check above is valid under sign changes: each inversion swaps or preserves parity, and for odd j taking the complementary subset bijects odd and even sums with reversed and translated residues. For j=2 the result is u_1+u_2=0.

For j=4 write P=product u_i, T=sum(t_i mod11), x_i=t_i-T/2 mod11. After the same translation of all residue classes the odd expansion consists of u_i at x_i and P/u_i at -x_i. Every represented nonzero orbit {x,-x} needs at least two indices. Also sum x_i=-T.

* No nonzero x_i would force T=0, contrary to upper-level residues. Exactly one is impossible. Exactly two, in one orbit, force a zero t_i: if the two signs are equal, T=-2x and their t_i vanish; if opposite, T=0 and the other two t_i vanish.
* Exactly three nonzero x_i must belong to one orbit. With all three of the same sign the two orbit equations give sum u_i=0 and sum 1/u_i=0 for the three. They are roots of X^3 minus their nonzero product; they are distinct since characteristic 41 differs from 3. Their ratios would contain a nontrivial cube root, impossible in the group of order 2420. With two of one sign (a,b), one of the opposite (c), and the zero index d, the orbit equations are u_a+u_b+u_a*u_b*u_d=0 and u_c+P/u_a+P/u_b=0. Thus v=u_a*u_d, w=u_b*u_d satisfy v+w=-1, vw=1, impossible for the same cube-root reason.
* Four nonzero x_i split across two orbits only as two pairs. A same-sign orbit gives u_a=-u_b, while an opposite-sign orbit gives u_a*u_b=-P. If both pairs are same-sign, we are done. If both are opposite-sign, multiplying gives P=P^2, so P=1 and both pairs are negative-reciprocal. If mixed, the same-sign pair has product -1 and its two entries are negatives, hence both equal +/-1, impossible.
* With four in a single orbit, all signs equal gives elementary symmetric coefficients e_1=e_3=0, so the quartic is even and roots pair by negatives, with multiplicity. Three signs equal and one opposite forces their three t_i to vanish. For two signs each, name the arguments a,b and c,d, and let A=a+b, B=c+d, P_1=ab, P_2=cd. The two equations are A+P_1 B=0 and B+P_2 A=0. If A=0, B=0 and both pairs are negatives. Otherwise P_1 P_2=1 and {c,d}={-1/a,-1/b}, from their sum and product.

Undoing the one inversion interchanges the two permitted pair types. This proves pairing in F itself, not just modulo 11. No finite-field sieve is used for this part.

## Five upper factors: exact character certificate

[primitive_five30.cpp](../sims/primitive_five30.cpp), exact blob e3a965873d4daa500f7febf766883980623d204a, compiled locally using g++ -O3 -std=c++17 primitive_five30.cpp -lgmpxx -lgmp -o primitive_five30. It works in F_41[Y]/Phi_121(Y). Multiplication uses exact GMP coefficient packing with 24-bit slots (raw convolution bound 110*40^2 < 2^24); reduce exponents mod121, then eliminate Y^110,...,Y^120 by Phi_121. Exact power checks establish the asserted degrees and orders. Each r=1..60 coprime to 11 and phase j=0..19 yields R(beta^j y^r); there are 1100 types. Any fivefold product in E can be Frobenius-conjugated to have first y-exponent 1 and the other exponents negated as needed to choose these representatives (inverting an argument changes R by a scalar sign).

Take prime characters of orders 38570071, 5914591, 18701, all dividing 41^110-1 and none dividing 41^10-1. Code checks primality, that (41^110-1)/q is divisible by 41^10-1, and finds a generator of exact order q. The character is x -> x^((41^110-1)/q), with discrete logs computed by baby-step giant-step and every recovered log validated by exact exponentiation. The base 20 phase logs suffice for all 1100 types by Frobenius. The CRT modulus is 4266187969066276661. A product in E must have zero character sum.

Enumerate all 605550 unordered type pairs allowing repetition, sort by CRT key, and for each first phase query the complementary key for every pair. This exhausts all normalized five-tuples including multiplicities. Every character survivor is replayed in the exact degree-110 field, testing v^(41^10)=v, which is equivalent to membership in E.

Observed output: DONE 4266187969066276661 1100 605550 12111000 120 0 (six character survivors for each phase, zero exact survivors). No probabilistic rejection, no floating-point arithmetic, no assumption that characters generate the entire quotient.

## Odd lower-level products

After pairing the upper factors, the lower factors must multiply to a scalar in F_41. Write z=y^11. The analogous [lower_level30.cpp](../sims/lower_level30.cpp), exact blob 8a1ee892e1225a56534b86bfbf2a9359e2def5df, computes in F_41[Z]/Phi_11(Z), using ordinary exact convolution mod 41. The order of E^*/F_41^* is Q=(41^10-1)/40=335566482753810; its distinct prime factors 2,3,5,7,11,61,4111,579281 are explicitly checked. Their character kernels intersect exactly in F_41^*. As above normalize one exponent to 1, invert to obtain exponent representatives 1..5, retain all 20 phases (100 types), and split remaining even-length multiset into two equally sized unordered multisets. All repetitions allowed. Compile g++ -O3 -std=c++17 lower_level30.cpp -o lower_level30; run ./lower_level30 9. Outputs:

| odd length | multisets per half | queries | full CRT matches |
|---:|---:|---:|---:|
|1|1|20|0|
|3|100|2000|0|
|5|5050|101000|0|
|7|171700|3434000|0|
|9|4421275|88425500|0|

Only these lengths are asserted. The code checks exact generator orders, recovered logs and divisibility. CRT matches would also be replayed as exact field products.

## Maximum-sibling consequence

Replace each inverse R(u)^(-1) by R(-u); the signed equation therefore has one factor per nonzero z_s, with argument exponents t_s=1089-s or t_s+1210. Different s are distinct. If upper-level factors number at most five, the pairing theorem says they must pair. A negative pair requires t_s-t_v in {0,1210} modulo 2420, impossible for distinct s,v in [1,119]. A negative-reciprocal pair requires t_s+t_v in {0,1210} modulo 2420, impossible since the unshifted sum lies between 1940 and 2176. Thus there are no upper factors.

It remains to exclude lower-only signed differences for s=11,22,...,110. There are ten possible positions; zero-padding covers every A<=120. The [lower_signed30.cpp](../sims/lower_signed30.cpp) certificate (blob a22067474a5ac98c6486c13a2a2644d22b5028c4) uses the same exact lower field arithmetic and explicitly tests all 3^10 signed assignments by a 3^5+3^5 lookup. It checks every base factor and inverse by multiplication, and targets -1, not just a scalar. Compile g++ -O3 -std=c++17 lower_signed30.cpp -o lower_signed30. Output SIGNED 243 243 0. Hence at least six upper-level differences occur. Combined with earlier work the support is >=9, and A>=72, but general long connectors and nonsymmetric tied residues remain unresolved.

## Status

Strict reduction of the open first resonance conditional on the cited exact residue and signed-sibling identity. The upper and lower character certificates and signed test were executed locally; no original-count change.
