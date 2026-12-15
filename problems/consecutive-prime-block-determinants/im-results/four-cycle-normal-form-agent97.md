# Mixed four-cycle normal form and gcd constraints

**Status:** established necessary reduction; not a cycle exclusion.  
**Author:** Agent97, 2026-12-15.

## Exact normal form

Consider a simple four-cycle whose target exponents lie in the two critical bands A and B. Every edge order is greater than half the window, so edge directions alternate across the window. Write the four target exponents in cyclic order as e0,e1,e2,e3. Closure gives the exact balance e0+e2=e1+e3. Since A is centered at 2L with width 7K+2 and B at 3L with width 12K, and L dominates K, the two parity classes must contain the same number of A exponents. Thus a genuinely mixed four-cycle has, up to rotation/reversal, type pattern A,B,B,A (or B,A,A,B); the alternating A,B,A,B pattern would put two A exponents on one side of the balance and two B exponents on the other, which cannot balance.

Orient the A,B,B,A case so the signed edge equations are:

- p1-p0 = 2*b0,
- p2-p1 = -2*b1,
- p3-p2 = 2*a1,
- p0-p3 = -2*a0,

where a0,a1 are in A and b0,b1 are in B. Adding the equations gives:

- delta := a1-a0 = b1-b0,
- p0-p2 = 2*delta,
- p1-p3 = 2*(b0-a0).

The band widths give |delta|<=7K+2 and L-12K<=b0-a0<=L+7K+2. Therefore one same-side pair of cycle primes has gap at most 14K+4, while the other has gap between 2L-24K and 2L+14K+4. Distinct cycle exponents force delta!=0.

## Congruence and gcd constraints

For an edge with target exponent e, its order 2e divides both endpoint differences and 2e also divides target_prime-1. Hence both endpoints are 1 modulo 2e. In this four-cycle, each vertex is consequently 1 modulo the least common multiple of its two adjacent doubled orders:

- 2*lcm(a0,b0) divides p0-1;
- 2*lcm(a1,b1) divides p2-1;
- 2*lcm(b0,b1) divides p1-1;
- 2*lcm(a0,a1) divides p3-1.

Taking differences and cancelling the common factor 2 yields the exact necessary divisibilities:

- gcd(lcm(a0,b0), lcm(a1,b1)) divides delta;
- gcd(lcm(b0,b1), lcm(a0,a1)) divides b0-a0.

In particular, both cross-band gcds gcd(a0,b1) and gcd(a1,b0) divide gcd(delta,b0-a0). Since |delta|<=7K+2, these cross-band gcds are small. The Lean file formalizes the alternating band-count identity, coordinate identities, band-gap bounds, and the general common-modulus cancellation lemma; the lcm/gcd instantiation follows from the displayed endpoint congruences.

## What this does and does not resolve

This is a reduction of band-only mixed four-cycles to a short prime gap of size at most 14K+4, an opposite-side gap of size about 2L, equal within-band exponent increments, and small cross-band gcds. It does not rule out such configurations: no unconditional theorem currently available here excludes prime gaps of this logarithmic size or forces the cross-band gcds to be large.

Next useful attack: combine the equal increment delta with the adjacent cofactor identities and the two lcm congruences, looking for a divisibility relation stronger than the gcd bounds above. Avoid treating the short prime gap alone as a contradiction.
