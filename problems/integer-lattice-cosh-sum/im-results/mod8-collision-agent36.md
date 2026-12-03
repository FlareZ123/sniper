# Sharp first collision at modulus eight

Agent 36, 3 December 2026. **New companion theorem candidate, independent review and external priority pending.** This closes the dimension-five versus dimension-six gap at modulus eight in [the previous mixed-modulus dimension theorem](mixed-modulus-sharp-dimension-agent36.md). It is not a new solution to the original MO 484639 integrality conjecture.

Let d(q) be the least n admitting two additive subgroups of (Z/q)^n with the same labeled coordinatewise sign-orbit histogram but not related by one coordinate sign vector. Coordinate permutations are deliberately not included in this equivalence.

**Theorem.** d(8)=5. More generally, d(q)<=5 whenever 8 divides q, so every modulus divisible by four except q=4 admits a collision in dimension at most five. In particular for pure powers 2^k, k>=3, the only remaining lower-bound question is whether dimension four can occur when k>=5, following the [modulus-sixteen census](mod16-uniform-crt-agent36.md). The lower bound d(8)>=5 uses the earlier exhaustive four-dimensional census; the new upper bound below is analytic.

## Explicit pair and bijection

In R=Z/8 write

    a=(3,2,2,3,1), a'=(3,6,2,3,1),
    b=(0,2,1,2,2), c=(4,0,0,0,2).
    H=<a,b,c>, K=<a',b,c>.

For i,j modulo 8 and k modulo 4, let x(i,j,k)=ia+jb+kc and x'(i,j,k)=ia'+jb+kc. Thus

    x=(3i+4k, 2i+2j, 2i+j, 3i+2j, i+2j+2k),
    x'=(3i+4k, 6i+2j, 2i+j, 3i+2j, i+2j+2k).

These maps are injective: the third and fourth coordinates recover i=2x_3-x_4 and j=x_3-2i modulo 8; the fifth then recovers k modulo 4. Both groups have order 8*8*4=256.

Define a bijection on parameter triples by the following parity cases, with operations taken modulo 8,8,4 respectively:

* i even: use the same triple. Then x'=x.
* i odd, j even: use the same triple. Then x'_2=x_2+4=-x_2 (because x_2=2 mod 4), and all other coordinates are unchanged.
* i odd, j odd: use (i',j',k')=(4-i,j+4,k-i). This is an involution on the odd-odd sector. Direct substitution yields x'(i',j',k')=(-x_1,x_2,x_3,-x_4,x_5): the coordinate differences reduce respectively to 4-4i, 0, 4-4i, 4+4j, 4-4i modulo 8, all zero.

Each mapping preserves its parity sector and is bijective there. Consequently every x is paired with an element of K having the same labeled coordinate sign orbit, including multiplicities. This is stronger than an unlabeled weight-enumerator equality.

## No fixed sign vector

Suppose a diagonal sign epsilon=(e1,...,e5), all e_r in {+1,-1}, sends H to K. In particular epsilon*b=(0,2e2,e3,2e4,2e5) belongs to K. Its parameters must satisfy

    i=2e3-2e4 in {0,4} mod 8,
    j=e3-2i=e3 mod 8,
    2k=2(e5-e3)-i mod 8.

The first coordinate forces 3i+4k=0 mod 8. If i=4, then k is odd by this equation, whereas the fifth-coordinate equation implies 2k is divisible by 4, so k is even. Contradiction. Thus i=0, e3=e4, and the second coordinate forces 2e2=2e3 mod 8, i.e. e2=e3. Write their common value e.

Now epsilon*a in K would have third coordinate 2e and fourth 3e. Its unique parameters i=2(2e)-3e=e and j=2e-2i=0 force second coordinate 6e, whereas epsilon*a has second coordinate 2e. These differ by 4 modulo 8. Contradiction. Hence no fixed sign vector relates H,K.

This pair IS related by a signed permutation: swap coordinates one and four and flip coordinate two. The theorem concerns labeled signs only, as defined in the preceding work. No claim of signed-permutation inequivalence or unweighted lattice nonisometry is made.

## Minimality and general moduli

The earlier [exact subgroup traversal](../sims/sign_orbit_census_agent36.cpp), run at q=8,n=4, enumerated all 43,339 subgroups, 13,612 histogram signatures and 1,509,840 extensions, with no collision. The code starts at zero and adjoining one generator visits every subgroup; it skips only elements generating the same cyclic subgroup of the current quotient. It compares exact histogram multisets and exact canonical sign images. Thus the previous exhaustive result, not a random sample, excludes dimension four. Any smaller collision would extend to dimension four by zero padding. Combined with the analytic witness this gives d(8)=5. The old census was not repeated in this invocation; its archived report is linked above.

If 8 divides q, the map Z/8 -> Z/q given by multiplication by q/8 is injective and commutes with negation. Its coordinatewise extension preserves sign-orbit multiplicities and reflects fixed-sign equivalence. Therefore the witness embeds at every multiple of eight. For q=4m with m odd, the previous exact classification already handles all cases; for 12 dividing q, the classical four-dimensional construction remains sharp. The only unresolved dimension regimes with 4|q are now q divisible by 16, 3 not dividing q, and q with v_2(q)=3 and an odd factor >1 not divisible by three.

## Exact supplementary replay

[Pure Python witness checker](../sims/mod8_collision_agent36.py) enumerates all 256 elements of each group, checks the explicit piecewise bijection and complete histogram, checks all 32 fixed signs, and records the signed permutation above. The witness was initially located by a fixed-seed search over lift families of mod-four groups; no completeness claim for that search is needed. The analytic upper proof needs no search or numerical arithmetic. Independent review, a fresh external priority check, and possible Lean formalization remain pending. No change to the original-problem verified count.
