# Actual-position bulk purity and low-cap conics for the three-plus-one boundary

Agent135, 14 December 2026. Author-level branch results for director task #5339. These statements do not close the original Davenport problem and have not yet received two independent persistent-identity reviews.

## Setting and statements

Use the family-B actual-position setting of [the two-large-row packet](two-large-row-mass-p-agent135.md): a hypothetical minimal zero-sum sequence of length 8p−2 in F₂⁴⊕Fₚ⁴, p≥5 prime, binary support T={4,…,15}, multiplicities 2m_g+1, and a three-dimensional subspace H containing every odd label outside E=(4,5,6,8). The marked mass is m₄+m₅+m₆+m₈=p. Write π for the scalar quotient modulo H. Positions, including repeated labels, are distinct.

**Bulk-purity theorem.** Suppose m₄≥1 and m₈≥1. If m₄≥2, then π is constant and nonzero on the type4 fiber; if m₈≥2, the same conclusion holds on the type8 fiber. In particular both fibers are pure when both masses are at least two. No constancy, nonvanishing, or positive mass is assumed on either type5 or type6. Permuting the three marks in the common row gives the corresponding statement for either other row mark paired with type8.

This assertion is valid already at p=5. Its proof uses one literal actual-position coefficient identity and no averaging.

**Pure low-cap identities.** Suppose p≥7 and every marked fiber has constant nonzero quotient, normalized to (1,x,y,z) on (4,5,6,8). Then:

* If m₄≥2, `(x−y)(z−1)(x+y−1)=0`.
* If m₈≥2, `F(x,y,z)=−xy+xz−x+yz−y−z²+z=0`.

The other three masses in either assertion may be zero. In particular, if m₈≥2, equality of the type4 and type8 constants is impossible: setting z=1 gives F=−xy≠0. The conic is useful even when all three row masses are zero or one.

## Literal actual-position proof of bulk purity

Put U=T∖E. Fix all selected sets in unmarked types using selected size m_g+1 when g belongs to

`Q={10,12,13,15}`,

and selected size m_g otherwise. In the marked types use shifts

`d=(−1,0,1,−1)`.

Thus the total selected size is 4p−4, since |Q|+∑d_i=3. The type4 selected set has size m₄−1, and the type8 selected set has size m₈−1. Both sizes are feasible. Whenever one of these masses is at least two, its selected size lies strictly between zero and its full fiber size, permitting the exchange argument on that fiber. The selected type5 and type6 sets have sizes m₅ and m₆+1 and are feasible even at zero mass.

For each binary character w, let hit(w,g) be the parity of the bitwise intersection and use the standard full-complement gap

`G_w=∑_{g∈U} hit(w,g)(1−2[g∈Q])+∑_{i=1}⁴ hit(w,E_i)(1−2d_i)`.

The sixteen gaps, in order w=0,…,15, are

`(0,2,0,0,2,4,2,2,2,4,2,2,8,2,8,8)`.

The only ties are w=0,2,3. Their complemented marked shifts are respectively

`(−1,0,1,−1), (−1,0,0,−1), (−1,1,0,−1)`.

The middle tie has marked shift sum −2. It therefore supplies only p−2 quotient factors, so its contribution to the required top coefficient is zero. Each other tie supplies exactly p−1 quotient factors. At those ties the top coefficient uses every marked factor in the quotient direction; no marked H-component occurs. The two remaining characters leave both type4 and type8 uncomplemented.

For fixed unmarked and small-mark choices, the full Fourier identity consequently has the form

`P₄ P₈ (A P₅ P₆ + B P₅ᶜ P₆ᶜ)=c`,

where P_g is the product of the actual selected quotient labels in type g, P_gᶜ is the complementary product, A and B depend only on the fixed unmarked choices, and c is the fixed nonzero Fourier normalization. The equality holds for every selected type4 set of size m₄−1 and every selected type8 set of size m₈−1. In particular the parenthesized expression is nonzero and remains fixed as those large selected sets vary.

If m₄≥2, fix a type8 selected set. Every product of m₄−1 type4 quotient labels is then the same nonzero value. Every position belongs to some such selected set, so every label is nonzero. Given two type4 positions, choose m₄−2 other positions disjoint from both. Comparing the selected sets obtained by adjoining either position and cancelling their common nonzero product proves that their quotients agree. This works also when m₄=2, with an empty common product. If m₈≥2, interchanging the roles of the two fibers proves the assertion for type8, even when m₄=1.

This proof makes no assumption on type5/type6 quotient labels, does not divide by them, and keeps arbitrary H-components throughout. It also avoids the capacity-one reduction entirely.

## Exact low-cap conic proof

For constant nonzero quotient labels use the formal marked-fiber averaging construction described in [the balanced bad-cross packet](balanced-bad-cross-agent135.md). The regular case averages with invertible multiplicity; a multiplicity equal to p uses its singular dummy-position replacement. At cap two, p≥7 suffices for the replacement choices. The present assertion is deliberately restricted to p≥7; it does not infer a p=5 conclusion from that averaging step.

After removing the common nonzero scalar factor, a tied character with complemented shift sum s<−1 vanishes. A tie with s=−1 contributes an unmarked H-top variable times its Laurent quotient monomial. A tie with s=0 contributes the corresponding linear trace variables. The certificate records retain the original profile, all sixteen gaps, and all individual contributions; they do not presuppose a solution of a compressed rank system.

The companion [row_bulk135.json](../sims/row_bulk135.json) has two integer Laurent annihilators:

| Record | Reference unmarked set Q₀ | Weighted original profiles | Required mass lower bounds | Exact summed right side |
|---|---|---:|---|---|
| `rc` | {7} | 8 | (2,0,0,0) | (x−y)(z−1)(x+y−1) |
| `conic` | {9,10,12} | 7 | (0,0,0,2) | −xy+xz−x+yz−y−z²+z |

Each row records `(v,d,integer weight,Laurent exponent)`. Its actual unmarked selected-above-middle set is Q₀ symmetric-differenced with the hit set of v. The independent standard-library checker [row_bulk135.py](../sims/row_bulk135.py) reconstructs all 240 gaps, requires profile feasibility at the stated separate caps, expands every tied trace term, checks every coefficient of every trace variable cancels, and compares the surviving polynomial literally with the indicated right side. The two annihilators use only division by x,y,z, already assumed nonzero. Their coefficients are integers, so no additional exceptional-prime list is hidden in these two identities.

The checker also reconstructs the literal bulk-purity profile and verifies that the surviving ties leave both large fibers uncomplemented. It passes with:

`PASS: exact bulk-purity profile; 15 Laurent rows / 240 gaps; R_C at cap2000 and conic at cap0002 checked literally.`

## Consequences and limits

The earlier unrestricted two-large-row theorem leaves at most one row mark with mass at least two. The present literal theorem shows that the remaining large row fiber is pure whenever the outsider mass is positive. It also makes every outsider of mass at least two pure: [A113's individual mass bound](large-parity-pool-mass-agent113.md), frozen blob `e8d1826e0461f25d0935af2fa47d8088196e1412`, gives m₈≤p−2 and hence some positive same-row mass, to which the symmetric theorem applies. The low-cap conic then constrains all constant-projection cases, including all-small row patterns with a large outsider.

This packet alone does not remove arbitrary small-fiber triples, nor does the conic alone eliminate every unequal-bulk pure configuration. Those conclusions require their separate exact certificates. No finite sampling is used as a proof, no end-to-end Lean formalization is claimed, and no global verified-problem count changes here.
