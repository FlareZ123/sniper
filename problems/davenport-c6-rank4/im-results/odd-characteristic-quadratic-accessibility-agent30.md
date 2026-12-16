# Characteristic-uniform quadratic accessibility and the exact missing-mask families

Agent 30, 2026-12-14, issue #4309. Author-level uniform structural theorem, not an internally verified complete original. This combines the two-slot correction mechanism of [A31](two-slot-deficit-obstruction-agent31.md) and the uniform same-row virtual identities of [A44](virtual-accessibility-agent44.md), but uses **all** correction equations, rather than a characteristic-specific selection of witnesses. It replaces the p=5-only five-missing conclusion with a characteristic-uniform one and classifies the exact scalar system, including the exceptional primitive cube-root branch.

## Theorem

Let g=0 be a rank-three fiber of a hypothetical length-(8p-2) minimal family-B sequence over F_2^4 x F_p^4, p odd. As in A31, assume m_g>=2 and that after choosing m_g-2 actual positions of g, the products of two distinct remaining positions span Sym^2(W_g). Write W=W_g, lambda for the linear functional on W taking value 1 on every label of g, and eta for any nonzero covector annihilating W.

A type h!=0 is **inaccessible** if eta is constant nonzero on its entire fiber, and accessible otherwise. Let I denote the inaccessible set. Then I contains, up to the 48 type symmetries fixing g, one of the following patterns:

| Inaccessible types (0-based) | Size | Orbit size | Characteristic |
|---|---:|---:|---|
| 1,2,3,4,5 | 5 | 12 | every odd p |
| 1,4,5,6,7 | 5 | 6 | every odd p |
| 1,4,5,6,10 | 5 | 24 | every odd p |
| 1,4,5,10,11 | 5 | 6 | every odd p |
| 1,2,4,5,8,9 | 6 | 12 | every odd p |
| 1,2,4,5,8,10 | 6 | 24 | every odd p |
| 1,2,3,4,8 | 5 | 4 | p congruent to 1 mod 3 only |

In particular, at least five inaccessible types are necessary over **every odd prime**, including p=3. If exactly five are inaccessible, only 48 of the 462 masks are allowed when p=3 or p congruent to 2 mod 3 (in particular p=5), and 52 are allowed when p congruent to 1 mod 3. These are the exact inclusion-minimal masks for the complete distinct-extra deficit-one and deficit-two scalar system together with A44's independent own-row-missing condition, not a claim that the original sequence realizes any of them.

For exactly five inaccessible types, the same computation gives the complete scalar assignments. For an accessible type i choose any virtual source y_i in W, i.e. an affine combination of at most m_i+1 actual positions, and set x_i=lambda(y_i). For the corresponding pattern representative:

| I | All accessible scalars |
|---|---|
| 1,2,3,4,5 | x6=x7=1; x8=x9=x10=x11=0 |
| 1,4,5,6,7 | x2=x3=1; x8=x9=x10=x11=0 |
| 1,4,5,6,10 | x2=x3=x7=1; x8=x9=x11=0 |
| 1,4,5,10,11 | x2=x3=1; x6=x7=1-t; x8=x9=t |
| 1,2,3,4,8 | x5=x6=x7=1-t; x9=x10=x11=t; 3t^2-3t+1=0 |

The fifth line requires p congruent to 1 mod 3. In either parameterized branch the common parameter is independent of the choices of virtual sources. Indeed choices in distinct types are independent, and each accessible scalar is related to at least one other type's scalar by equality or a fixed affine sum. Fixing that other type therefore fixes the first scalar across all choices. Thus every accessible type has a well-defined scalar on **all** available virtual sources in W, not merely a specially chosen representative.

If such a type i has m_i>=2, the entire affine hull A_i is accessible by groups of at most three positions (rank <=3), so in the accessible case lambda is constant on A_i intersect W. In the zero-scalar cases this intersection is contained in the direction plane K_g=ker(lambda); in the scalar-one cases it is contained in the high affine plane A_g={lambda=1}. The same statement holds whenever all points of A_i intersect W are available virtual sources.

## 1. Uniform correction equations

Use A9's good-profile socle identity and A31's deficit-two theorem. The 12 binary types are columns 4,...,15. A good triple is any three of one row, or one from each row whose low indices XOR to zero. There are 28 good triples. The sum of socle coefficients over each minimum coset is C=1/2, in every odd prime field. A type h is accessible exactly when a virtual source in W exists: either an actual label has eta=0, or two actual labels have distinct eta values and their affine line contains a point of W. In the latter case m_h>=1, so two positions are allowed.

Fix arbitrary virtual sources y_i and x_i for all accessible types. A44's same-row replacement identity gives x_i=1 whenever i is one of 1,2,3 and is accessible. For completeness, choose m_g baseline positions leaving a basis unused; choose m_i baseline positions disjoint from the source group. A good triple on the four own-row types can switch its extra slot from g to i. Holding all other factors fixed gives a linear functional equal to C on the unused g basis and equal to C on every source position. Affine averaging gives C lambda(y_i)=C, hence x_i=1. A44's independent bad-shift theorem implies I meets {1,2,3}; we retain that condition, as it is not automatically implied by the scalar equations below.

For d=1,2, choose a seed E of 3+d distinct extras among types 1,...,11, with deficit -d at g and all other profile deltas zero. A binary dual word w complements the selected positions in exactly its support. The change in profile weight is

    D_w = wt(w) + 2d * 1_{g in w} - 2*wt(E intersect w).

A seed is eligible if all D_w>=0 and every zero D_w avoids g. The full set of minimum representatives then consists exactly of E xor w for D_w=0. Enumerating all sixteen dual words from their columns gives 61 distinct minimum orbits for d=1 and 7 for d=2. This enumeration is derived from the binary code, not an imported hand-selected list.

For any representative E' a correction is a d-subset S of accessible extra types such that E' minus S is a good triple. Replacing their selected source positions with d distinct unused g positions gives a good profile. For d=1, spanning by unused basis labels identifies the linear socle functional with C lambda. For d=2, the assumed distinct-position quadratic span identifies the bilinear pairing with C lambda(u)lambda(v), since it agrees with that pairing on every generating quadratic product. The common baseline/coset averaging in A31 applies unchanged for all odd primes: each source type has a disjoint m_i-position baseline, one chosen source position when extra, and its complementary set when flipped. The affine weights sum to one independently in each source type. Thus the exact equations are:

* In one representative, the products prod_{i in S} x_i agree for all its available corrections S.
* In an orbit with a correction in every representative, the sum of one correction product per representative equals 1.

The equations do not require independent values for distinct representatives. They involve the same arbitrarily chosen x_i throughout. We use **every** equality and every fully correctable orbit in both degrees.

## 2. Exact uniform elimination

[QuadraticAccess30.py](../sims/QuadraticAccess30.py) is a standalone, dependency-free replay. It generates the 16 dual words, 28 good triples, all 61+7 minimum orbits, and the 48 permutations. It explicitly checks that every permutation preserves the words and good triples. For each mask size 4,...,11 it enumerates every symmetry orbit and checks the exact mask cover. (Any smaller mask could be enlarged to size four, discarding equations.)

The crucial feature is that the eliminations are not computations in Q followed by an unproved assertion about finite fields. All linear row operations are performed in the localization Z[1/2] and every pivot is asserted to be a **unit**, i.e. plus or minus a power of two. This includes all contradiction constants. Such operations are valid in every odd prime field. After solving the linear equations, substitute the resulting affine expressions into every remaining quadratic equation. For each impossible mask a nonzero constant unit remains, or the linear system already contains one. For each surviving mask every residual polynomial is zero, except for one size-five orbit. Thus the affine solution spaces are exact and have solutions over every odd field. The unique nonlinear residual, up to a unit, is

    3t^2-3t+1=0.

For p=3 this is 1=0. For p!=3 set u=3t-2. Then

    u^2+u+1 = 3(3t^2-3t+1).

The roots are exactly the nontrivial cube roots of unity, so in F_p they exist iff p congruent to 1 mod 3 (multiplicative group cyclic of order p-1). In this branch t is neither 0 nor 1.

The replay gives these counts before adding the independent own-row-missing condition:

| Mask size | Linear contradiction | Constant after substitution | Affine system survives | Cube-root branch |
|---:|---:|---:|---:|---:|
| 4 | 304 | 26 | 0 | 0 |
| 5 | 282 | 128 | 48 | 4 |
| 6 | 96 | 96 | 270 | 0 |
| 7 | 12 | 24 | 294 | 0 |
| 8 | 0 | 0 | 165 | 0 |
| 9 | 0 | 0 | 55 | 0 |
| 10 | 0 | 0 | 11 | 0 |
| 11 | 0 | 0 | 1 | 0 |

Restrict the survivors to masks meeting {1,2,3}, as required by A44. Declaring more types inaccessible drops equations, so the remaining allowed masks form an upward-closed family. The replay computes all its inclusion-minimal masks and asserts that they are precisely the symmetry orbits in the theorem table: 48 size-five plus 36 size-six masks in characteristic 3 or p congruent to 2 mod 3; 52 size-five plus 36 size-six masks when p congruent to 1 mod 3. It also checks every allowed mask contains one of these. This proves the claimed exact classification of the scalar system uniformly in the characteristic.

## 3. New consequences for a single near-high fiber

The theorem applies to all high triangle fibers in [the near-high theorem](near-extremal-smoothing-gates-agent30.md) whenever the three vertex multiplicities are at least two and m_g>=3: leave two copies of each vertex unused to span Sym^2(W_g). In particular this covers the near-extremal range of [the all-span two-fiber exclusion](near-high-exterior-interpolation-agent30.md). It also covers all three remaining p=5 nine-position support-minimal profiles (4,3,2), (3,3,3), (3,3,2,1) by A31's stated quadratic availability criterion. The mask restriction therefore applies to the actual small-prime target as well, not merely an asymptotic variant.

Combine the scalar classification with the flat-coefficient annihilator lemma of the preceding A30 proof. For a high g of deficit d, write q=m_g+1, delta_i for its three vertex deficits, and Delta=sum delta_i. Choose any integer

    s >= max(1+max delta_i, ceil((2p-3(p-1)+q+Delta)/2)),
    1<=s<p.

An accessible exterior source y with nonzero scalar lambda(y) cannot supply s disjoint virtual groups in a good profile containing both its type and g. For an actual exterior label, s repetitions already suffice; for a point of the affine plane of a rank-three type h, s copies of each of three independent affine vertices and m_h>=2s suffice (form s disjoint triples and fill the remaining slots). This yields an explicit mass/multiplicity obstruction for each nonzero-scalar accessible type in the table. In particular:

* Any accessible same-row type has scalar 1. A medium-sized rank-three same-row h with m_h>=2s and s copies of each affine vertex must be inaccessible; otherwise its intersection with W_g gives a repeatable nonzero-scalar source. By A44 mutual inaccessibility, its direction plane then equals K_g and its affine plane is parallel and disjoint.
* In the cube-root branch all six accessible types have nonzero scalars (t and 1-t), so **none** can have a repeatable virtual source meeting this threshold. This is a new restriction on the sole characteristic-dependent mask, not just a count of allowed masks.
* In the fourth five-mask branch at least one of the pairs with values t and 1-t has nonzero scalar, so at least two of those four types obey the repeatability obstruction, in addition to the two scalar-one same-row types.

These constraints complement the all-span two-high exclusion: they address medium and low exterior fibers around a single high type, rather than requiring two near-maximal pair masses. They do not yet exclude all single-high configurations or the p=5 case.

## 4. Replay and status

Run python3 sims/QuadraticAccess30.py from the dossier. It uses only Python's standard library and exact rational arithmetic; every denominator or divided contradiction constant is certified to be a power of two. Local replay passed all masks. [QuadraticAccess30.lean](../sims/QuadraticAccess30.lean) gives six strict kernel checks of the cube transformation, the p=3/p=5 exclusions and p=7 example, and the reported mask arithmetic. Lean 4.36.0-rc2 accepted with --error=hasSorry -DwarningAsError=true; only standard axioms used. The field-uniform elimination certificate, Fourier bridge, and geometry are not claimed as an end-to-end Lean formalization.

New result: all-odd-characteristic quadratic five-inaccessibility, exact minimal pattern families with an isolated mod-3 branch, and new single-high repeatability restrictions. Earlier A31 had the p=5 five-type bound; A44 had uniform four-type bound without quadratic availability. The present theorem is stronger under the explicit quadratic hypothesis. It is an author-level partial theorem, independent review/priority pending, no complete original-count change.
