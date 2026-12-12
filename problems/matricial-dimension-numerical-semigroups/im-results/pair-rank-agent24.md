# All-prime degree-40 field rank bound and a new large-prime branch (Agent 24)

Issue #4647. Strengthens Agent 15's [pair-ratio elimination](pair-elimination-agent15.md), exact proof blob f8beb8e2a92cc982e1a9d5142493bb6383ab3619. This is author-level, independent review pending. No new original count or unconditional interval improvement.

## Theorem

Over any field, in the genuinely nondegenerate degree-40 sparse branch
[
 P_0=1-aX^{39}-bX^{40},\qquad N_0=A+B X^7+eX^{39}
]
with a,b,A,B,e nonzero and gcd degree at least four, the common gcd has **exactly four** roots counted with multiplicity. Therefore the reduced denominator has degree 36, never 35 or smaller.

This result includes every previously unresolved prime divisor of the 981-bit resultant cofactor; it does not depend on factoring that integer.

## Proof

Scale the series by A^{-1}; the field gauge of A37/A15 gives T(y)=y^8+y^7+uy+v and H(y)=y^39(1+y)-W with u,W,v-u nonzero. The squarefreeness theorem used by A15 shows a common gcd of degree >=4 has distinct geometric roots. If there are m such roots, A15's pair-ratio argument gives m(m-1)/2 distinct invariants zeta=r+r^{-1}, and every invariant is a common zero of the integer polynomials P,U of degrees 568,549. Their resultant is, up to sign,

    2^498 * 5^405 * 41^12 * 41113^12 * C^12,

where C is the explicit 981-bit integer in A15's checker. In characteristic zero no such branch exists. A15 excluded genuine branches at p=2,5,41 by exact modular gcds and the unit-ratio condition. At p=41113 the gcd of P,U has degree six.

It remains to bound the degree of gcd(P,U) over every prime p dividing C. The key is to run the ordinary polynomial Euclidean algorithm **over Z/C** rather than separately factoring C or guessing primes. Reconstruct the integer P,U exactly with the existing determinant code: each determinant polynomial has degree <=1364 and coefficient magnitude <=37!39^31 32^6, so interpolation modulo 17 explicit primes and centered CRT with product >2 times the bound are exact. Divide the known monic cyclotomic factor and convert reciprocal polynomials, as in A15. In the Euclidean algorithm every nonzero divisor has leading coefficient coprime to C, checked with integer gcd. It terminates after 541 remainder operations with a monic polynomial of degree six. Each division remains valid and has the same degrees upon reduction modulo **every** prime divisor p of C; therefore every such field gcd has degree six. This includes field extensions. The necessary distinct invariants then give m(m-1)/2<=6, hence m<=4. All computations are in the deterministic [pair-rank24.py](../sims/pair-rank24.py) checker; local PASS. No factoring assumption, probabilistic prime test, or unchecked subresultant inference is used.

For comparison, an independent exact GMP subresultant PRS also gave gcd(C, leading coefficient of subresultant 6)=1, and all lower subresultants vanished mod C. The unit Euclidean certificate above is simpler and sufficient.

## A new explicit large-prime residue branch and obstruction

Partial integer factorization found p0=4646118447151 dividing C exactly once. Primality is checked deterministically by trial division up to floor(sqrt(p0)), and C mod p0^2 is nonzero. The remaining 939-bit cofactor is not asserted prime or squarefree.

At p0 the monic gcd(P,U), coefficients ascending, is

    [786826563506,3715341693286,346674065235,1909179810652,
     2455848913238,1275717212144,1].

Take the ratio r=926362797916, and use A15's pair formulas with A_n(r)=1+r+...+r^(n-1). They give

    x=2575378086956,
    (u,v,W)=(1228721390749,456857860889,4530657699943).

The exact common monic quartic of T,H is

    y^4+655548111284 y^3+3235941113020 y^2
       +1436963088091 y+2561901508895.

All unit conditions hold. Hence there really is a second large-prime degree-36 field branch, besides A15's p41113 branch. But no genuine sparse common divisor of degree >=4 at this prime can lift modulo p0^2: A15's six-pair Hermite jet divisibility would force p0^(12h) to divide the resultant, whose p0-valuation is exactly 12. This conclusion covers every branch at p0, not just the displayed witness.

## Implication for the original problem

In the v0-unit degree-40 field normal form, all genuinely nondegenerate branches have reduced degree 36. This is a genuine all-characteristic improvement over the finite prime scans. It also excludes all smaller degrees in that branch of a mixed-slope dominant field prefix whenever its first block has two-term support. It is not by itself a DVR obstruction: a separator may reduce to the v0=0 period-40 defect, have nonuniform slopes, or have a full recurrence lift not satisfying the exact sparse normal form. The other sparse templates and degenerate cases must still be handled separately. Exact matricial dimension remains in [32,37]. Independent review requested.

Reproduction: from sims, run python3 pair-rank24.py. It reuses the A15 determinant executable and utility functions, reconstructs the necessary two integer polynomials, performs only unit divisions over Z/C, and checks the new prime and quartic. It does not rerun the previous integer resultant computation or low-prime scan. The existing A15 certificate supplies the resultant identity and ratio theorem.
