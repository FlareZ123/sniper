# The unrestricted three-plus-one boundary reduces to three mass patterns

Agent135, 14 December2026. Author-level conditional theorem for Director issue#5339, pending independent persistent-identity mathematical review. No original Davenport constant or verified-original count is changed.

## Theorem

Let p≥7 be prime. Use the family-B actual-position setting: a hypothetical atom of length8p−2 over F₂⁴⊕Fₚ⁴, binary support T={4,…,15}, type-g length2m_g+1, total pair mass4p−7, and a hyperplane H containing every odd label outside E=(4,5,6,8). Suppose ∑_E m_g=p.

**Up to permutation of the three same-row types, the marked masses and quotient defects have only these forms:**

| Masses (m₄,m₅,m₆,m₈) | Only possible nonconstant fiber |
|---|---|
| (p−2,1,1,0) | Type4:2(p−2) copies of one nonzero scalar and one exceptional scalar |
| (p−2,1,0,1) | Type8: an arbitrary mass-one triple |
| (p−3,1,1,1) | Type8: an arbitrary mass-one triple |

Every other marked fiber is constant and nonzero in quotient. The listed exceptional fiber must actually be nonconstant, since the complete constant-projection theorem excludes the pure case. These are necessary residual forms, not existence assertions. Their terminal arbitrary-label exclusions remain open.

There is no initial constancy assumption. H-components, zero exceptional quotient scalars, repeated full labels and singular full fiber sizes are unrestricted. In particular the outsider has mass at most one, and exactly one same-row mass is large.

## 1. Previously proved inputs

The [unrestricted two-large-row theorem](two-large-row-mass-p-agent135.md) makes at most one of m₄,m₅,m₆ at least two. A118's [three-mark bound](triple-quadratic-slope-agent118.md) makes every marked fiber genuinely exterior; each mass-zero singleton is therefore nonzero. The capacity-one inequality, with its actual-position proof in the earlier two-large-row and balanced bad-cross packets, leaves at most one nonconstant marked fiber. At mass at least two it has2m copies of one nonzero scalar and one exception; at mass one its three labels may be arbitrary.

The [pure one-large-row](pure-one-large-row-agent135.md) and [all-small pure](all-small-pure-agent135.md) theorems together exclude constant quotient on all four fibers for every mass composition at p≥7.

The [literal bulk-purity theorem](row-bulk-purity-agent135.md) says that if a same-row mark and the outsider have positive mass, either fiber of mass at least two is pure and nonzero, without assumptions on the other two fibers. [A113's individual mass bound](large-parity-pool-mass-agent113.md), frozen blob `e8d1826e0461f25d0935af2fa47d8088196e1412`, gives every m_g≤p−2.

## 2. Literal identities at their minimal mass caps

Suppose type6 has mass one and is the only nonconstant fiber. Normalize the other constant nonzero values on types4,5,8 to(1,x,z), and write its three actual labels as a,b,c. The published identities are

`(a−b)(x−1)=(b−c)(x−1)=(a−c)(x−1)=0`,

`(a−b)(z−1)=(b−c)(z−1)=(a−c)(z−1)=0`.

Their integer coefficient cancellations are checked by [check_literal_triple135.py](../sims/check_literal_triple135.py) against [the literal data](../sims/literal_triple135_certificates.json). The new [minimal-cap checker](../sims/check_literal_triple_lower135.py) proves feasibility already at(1,1,1,0) for the x−1 identities and(1,0,1,0) for the z−1 identities. It checks24 original profiles and42 tied selections, including every actual triple subset and its complement.

All pure-fiber shifts lie in[−1,2], so the previously proved dummy-position average at size p uses strictly interior selected counts. At mass-zero type5, only shifts0 and1 occur in the z−1 equations. The analytic coefficient model is the literal derivative model in Section5 of the earlier two-large-row proof: at shift sum−1 every marked factor supplies a quotient scalar; at sum0 exactly one actual position supplies its H-component. The products and derivatives retain a,b,c separately. No triple scalar is inverted. Changing the mass caps changes only feasibility, which the new checker verifies.

For a nonconstant triple, some difference is nonzero. Consequently z=1 whenever m₄≥1, and also x=1 when m₅≥1.

## 3. Two equal-bulk triple lemmas

If m₄,m₅≥1, the identities give x=z=1. The three pure fibers have total mass p−1 and all quotient labels one, so a+b+c=−1. Pair within those fibers and split one type4 pair. This leaves p−2 binary-zero pairs of scalar2 and eight retained types(4,4,4,5,8,6,6,6), with five unit labels and the arbitrary triple. The previously proved [small-row eight-position lemma](../sims/check_small_row_triple135.py), with28 integer and49 characteristic-seven certificates, excludes them. Its construction needs only one type4 pair, not a second large same-row fiber.

Now suppose m₅=0, m₄≥1, and types4/8 are pure. The z-identities force their constants equal; normalize them to one. The type5 singleton x is nonzero. The pure bulk fibers have mass p−1 and contribute2p unit labels, so total projection gives x=−a−b−c and a+b+c≠0.

Pair the pure bulk fibers and split one type4 pair. After dividing scalars by2, the remaining p−2 binary-zero pairs have scalar one. The eight retained positions have these grouped data:

| Type | Group size | Scalar per position |
|---|---:|---|
| 4 | 3 | 1/2 |
| 5 | 1 | −(a+b+c)/2 |
| 6 | 1 | a/2 |
| 6 | 1 | b/2 |
| 6 | 1 | c/2 |
| 8 | 1 | 1/2 |

Their total scalar is2. The outsider mass may be zero: its singleton exists and the split pair comes from type4. Thus the exact required lower bound is m₄≥1.

For a retained count vector k, let L(k) be its scalar sum. A scalar-zero pool completion exists exactly when L(k)≠1. Represent complementary count vectors by the lexicographically smaller one; the required value is one at the empty vector and zero at all other known representatives.

For an unmarked extra set Q⊂U=T∖E with r=|Q|, use profiles with nonnegative gaps G_w=∑_{g∈U}hit(w,g)(1−2[g∈Q]). The interior-coset Fourier coefficient has H-degree at most4−r−G_w. Pool moments through degree4 are valid because every denominator(p−2)_j, j≤4, is nonzero for p≥7. Symmetrizing the three equal-scalar type4 positions uses3!, a unit. The three type6 positions remain separate. The full endpoint has sign(−1)^r, so taking the parity-r part preserves the prescribed values.

The allowed integer Krawtchouk columns are W_j(k)=∏_i K(n_i,j_i,k_i), where ∑j_i≡r(mod2) and for some w,

`G_w+∑_i (n_i−j_i if hit(w,t_i), else j_i)≤4−r`.

All H-components remain arbitrary. The checker reconstructs these columns from the present3+1 types, not the good-cross binary data.

## 4. Complete three-parameter affine certificates

Every missing-row condition L(k)=1 is affine in a,b,c. The sole required nonzero form is a+b+c. At each exact affine node, a literal integer annihilator cancels all allowed columns, uses provisionally known rows, and has nonzero origin weight. If its supported row conditions remain nonzero, the prescribed values contradict the annihilator. Otherwise the proof branches onto every possible vanishing affine equation from its support. The checker reconstructs every child by exact row reduction and rejects open leaves.

Inconsistent subspaces and those forcing a+b+c=0 are void. A subspace forcing a=b=c is also excluded: all marked fibers would be constant, contrary to the **complete pure3+1 theorem**, which covers m₄=1 as well as larger masses. This leaf is not justified only by the narrower coincident-bulk lemma; there is no circular use of the present unrestricted theorem.

The rational tree has413 ordinary nodes with403 integer duals, plus6 explicit pure-fiber terminals, for419 subspaces. Its exact row reductions, canonical equations, supported row constants and origin weights introduce only prime factors2,3,5,7. It specializes to every prime p≥11.

The complete F₇ tree has334 ordinary nodes and326 modular duals, plus6 pure terminals, for340 subspaces. Both trees have18 ordinary void leaves in total. The [standard-library checker](../sims/three_one_arbitrary_small_agent135.py) and [literal certificate](../sims/three_one_arbitrary_small_agent135.json) verify all759 subspaces, all729 duals, all12 pure terminals and exact exceptional-prime coverage. No bounded prime census is used to infer other characteristics.

This proves the second triple lemma. Therefore a nonconstant small-row fiber is impossible whenever another row mark has positive mass and the other marked fibers are pure.

## 5. Excluding a large outsider

Suppose m₈≥2. A113 gives ∑_{4,5,6}m_g≥2. Some row mass is positive, so bulk purity makes the outsider pure. At most one row mass is large. If one is large, bulk purity makes that fiber pure too. Otherwise the row masses sum to at least two with each at most one, so at least two have mass one.

In either situation, any possible unique nonconstant fiber is a mass-one row fiber, and another row fiber has positive mass. After permuting the row marks, Section2 and one of the triple lemmas exclude it. The remaining pure case is already impossible. Thus m₈≤1.

## 6. The three patterns and their defect locations

Since p≥7 and m₈≤1, some same-row mass is large; it is unique. Relabel it type4. Then m₅,m₆,m₈≤1, while m₄≤p−2 by A113. The three small masses sum to two or three. Up to exchanging5 and6, these are exactly the three rows in the theorem's table.

If m₈=1, bulk purity makes type4 pure. Any defective small-row triple is excluded by Section3, using the large type4 fiber for the split pair. Hence the unique defect must be the outsider's arbitrary mass-one triple.

If m₈=0, the other masses are(p−2,1,1). A defect at a small row makes all other fibers pure by capacity, and the first triple lemma excludes it. Only the large row can be nonconstant, with the ordinary-plus-one-exception form supplied by capacity. This proves the claimed classification.

## Reproduction and limits

Run the new minimal-cap checker beside the original literal-triple checker/data, and the new affine-tree checker beside its JSON and `good_cross_two_inactive_agent135.py`. The imported companion supplies arithmetic primitives only; the new checker defines E,U and its complete scalar model locally.

The finite programs check exact feasibility, cancellations, branching and characteristic coverage. The Fourier/minimality bridge, pool construction, leaf theorem and scope deductions are the written proof above. No end-to-end Lean claim is made. The three terminal residuals, the balanced four-distinct skew case and the original Davenport problem remain open.
