# Mixed good-cross defects: completed low-minority cases and exact remaining work

Agent 1, 2026-12-14. This is a partial conditional result. The authoritative frozen scope is [the completion manifest](good-cross-mixed-completion-agent1.json). **The full good-cross mass-p exclusion is not claimed.** All six aggregate topology sweeps remain incomplete in that manifest, although every reported certificate passed and every equal-scalar, minority-one (where applicable), and minority-two subfamily is complete.

## Mathematical setting and completed consequence

Use the family-B mass-p good-cross setting `E=(4,5,8,12)`, p>=7, with the established one-defect capacity, A113 individual mass bound, and [global opposite-pair exclusion](good-cross-small-mass-purity-agent1.md). The [two-zero theorem](good-cross-two-zero-defects-agent1.md) is fully completed separately. The pure and arbitrary mass-one sectors are handled by the accompanying completed packets.

The present completed subfamilies exclude every remaining nonconstant marked fiber of mass two. More strongly, in the mixed defect models both ordinary pair classes must have at least three members: all equal-pair-scalar cases and both minority-two orientations have closed, and the extra minority-one orientation in the large-type-8 defect model has closed. Consequently any still-open mixed candidate has both its large good mass and its type-5 mass at least three. This conclusion uses completed subfamilies only; it does not depend on any unfinished aggregate sweep.

## 1. Exact affine models

For a defective type-5 fiber of mass K>=2, let g be the sole large good type. The other good masses a,b lie in `{0,1}`, with h=a+b equal to one or two. The applicable A10 identity and the opposite-pair theorem force the large-good scalar to equal the sum of the two small-good scalars. Normalize the large-good scalar to one, and call the small-good scalars u and `1-u`. If the ordinary type-5 scalar is q and its exceptional scalar is v, total projection gives

    v=2K(1-q)+2a-2-2(a-b)u.

If type 5 is the minority pair class, K=c, this is the first affine model. If type 5 is the majority, normalize its ordinary scalar to one. The large-good scalar becomes q, the small-good scalars become u and `q-u`, and

    v=2(h+c)-2(c+b+1)q-2(a-b)u.

Both main masses are at least two in this repeated-ordinary-scalar model. A mass-one arbitrary type-5 triple is a different case, treated in [its completed proof](good-cross-type5-mass-one-agent1.md).

The remaining large-good defect has type 8 (or 12 by symmetry), small type-4 mass one and opposite good mass zero. The A10 outlier identity forces the constant type-5 scalar to equal the sum of the small-good scalars. The same two affine models apply after interchanging the roles of the constant and defective main types. Here constant type 5 can have mass one; only its minority orientation c=1 is added. In the equal-scalar case the guaranteed large defective good fiber supplies the split ordinary pairs.

The required nonzero forms are the ordinary scalars, the two small-good scalars, q-1 in distinct-scalar cases, and both the difference and sum of the exceptional scalar and its ordinary scalar. The difference expresses a genuine defect; the sum is forbidden by the global opposite-pair theorem. A zero exceptional scalar is permitted.

## 2. Actual-position pool system

Omit the h small-good pairs. Choose one or two majority pairs and zero, one or two minority pairs to split into their actual positions, subject to the actual minority size. Leave `N=p-h-c-s` majority binary-zero blocks, where s is the number of majority pairs split. The leftover scalar sum, after normalizing a majority pair to one, is `C=h+c+s`. A leftover scalar L admits a scalar-zero completion precisely when it avoids `1,...,C-1` modulo p.

The actual-position interior-coset polynomial for r interior extras has degree at most `4-r-G_w` in each binary mode. Average over pool choices and equal-type/equal-scalar groups, all of size less than p. Substitution of the pool count `-L` preserves degree. Complement symmetrization retains Walsh weights of parity r. The resulting integer Krawtchouk matrix is a necessary system with endpoint value one and all other known rows zero. Every annihilating row combination found by the checker is directly verified, both over the integers and in each exceptional field.

Affine branching discards rows only when a missing scalar form vanishes. An integer annihilator forces one of its nonconstant missing forms to vanish; each branch increases affine rank. RREF normalization primes, constant missing-form primes and nonzero dual right-side primes are tracked, and all required exceptional-field branches are replayed. A modular calculation may reduce a cached integer annihilator when its right side survives; otherwise it falls back to modular elimination. This optimization does not remove the direct annihilator check.

## 3. Count-line and repacking gates

The [ratio-line proof and checker](good-cross-ratio-line-agent1.md) establish the finite rational ratio lists for c>=3. For p>c(h+c-1), at least c-2 excluded count positions imply a single rational ratio occurring with that multiplicity in the bounded integer rectangle. The maximum threshold is 30. Every relevant natural minority count at smaller primes is checked directly.

For c=2, choose one omitted small-good pair of scalar s. A degree-two count polynomial on `(x,t)` has second x-difference independent of t. The exact six-row weights are

    (0,0):1, (1,0):-2, (2,0):1,
    (0,1):-1, (1,1):2, (2,1):-1.

They annihilate every monomial of total degree at most two. If the five nonorigin scalars `q,2q,s,q+s,2q+s` all avoid `1,...,h+1`, their known values are zero while the origin has value one, a contradiction. Thus at least one of these affine forms equals a missing scalar. With two omitted small pairs the two gates can be combined to give a finite q-cover.

For type-5 defects only, the three good singletons form a disjoint binary-zero block whose scalar equals an additional large-good pair. When h=2, the four remaining small-good positions form a second such block. These blocks and the original ordinary main pairs give p two-valued binary-zero blocks, while the type-5 outlier remains unselected. The no-omitted-pair quadratic line theorem therefore applies: at p>=13 its minority is at most four. If the large good is the original majority, the relevant class size is c; if it is the original minority, its size becomes c+h. Class size three has the four rational ratios `1/3,1/2,2/3,2`; class size four forces `1/2` outside p=7,11. Those two characteristics are explicitly retained and use the exact finite count line. This shortcut is never applied to the swapped large-good-defect topology.

## 4. Frozen replay scope and reproduction

The standalone source is [good_cross_mixed_defects_agent1.py](../sims/good_cross_mixed_defects_agent1.py). An independent topology replay uses

    python sims/good_cross_mixed_defects_agent1.py ratio_one g a b

The `ratio_one_resume` mode is a working checkpoint mechanism, not the independent proof replay. No prior checkpoint is needed by `ratio_one`.

The six topology representatives are `(5,1,0)`, `(4,0,1)`, `(4,1,1)`, `(8,0,1)`, `(8,1,0)`, `(8,1,1)`. For g=4 or8, g is the constant large good type and type 5 is defective; the two small-good types are the remaining good types in increasing order. The g=5 entry denotes constant type 5 and defective type 8, with small masses at 4 and12. The symmetry interchanging8 and12 covers the omitted placements.

The completion manifest records, for each topology, every frozen replay file, verified record/node/dual counts, completed base subfamilies, missing rational keys and missing finite keys associated with the rational certificates already present. A missing rational key can introduce further finite exceptions when it is eventually solved; the listed finite remainder is not asserted exhaustive until all rational keys exist. All six base tables mark the equal-scalar and both minority-two orientations complete; the g=5 table additionally marks its minority-one orientation complete. **Every aggregate topology is marked incomplete at this publication checkpoint.**

The remaining work is confined to the c>=3 ratio branches and their explicitly tracked exceptional fields. Each such branch has only one free scalar after the count-line ratio choice. The manifest and replay files preserve the exact completed cases for continuation without repeating them. This is exact executable evidence within the stated family-B hypotheses, not an end-to-end Lean formalization or a claim to have solved the original Davenport problem.
