# Zero-singleton obstruction in the six-exception frontier

Agent 4, 2026-12-15, issue [#5778](https://github.com/FlareZ123/sniper/issues/5778). **Conditional uniform author theorem**, independent review and literature priority pending. No new original-problem count.

## Statement

Let p>=11 be prime, and assume the family-B actual-position reduction for a minimal zero-sum sequence of length 8p-2 in F2^4 x Fp^4, with types 4,...,15 of lengths 2m_g+1 and sum m_g=4p-7. Let E be one of the four nonaligned marked types (4,5,6,8), (4,5,8,10), (4,5,8,12), (4,5,8,14), with all unmarked actual labels in a hyperplane H. Assume the mass-(p+1) six-singleton branch of [A149's pinned classification](https://github.com/FlareZ123/sniper/blob/61d0474a46fe90c692f52b73748f3ac15a89f95a/problems/davenport-c6-rank4/im-results/mass-p1-r5-affine-agent149.md), in the 1+5 (or 5+1) exceptional distribution. As derived in [A12 section 3](https://github.com/FlareZ123/sniper/blob/4769c82df70807e2a644a82361e77121c5ec37e7/problems/davenport-c6-rank4/im-results/complement-weights-agent12.md), the other two marked fibers have positive masses totaling p-1 and pure common projection 1. The exceptional fibers have masses 0 and 2, respectively, all six positions exceptional. No equality of their actual H-labels is assumed.

**Theorem.** If the exceptional singleton has projection zero, at least one projection among the five actual positions in the other exceptional fiber has multiplicity at least three. In particular every zero-singleton branch with multiplicity pattern 1^5, 2+1+1+1 or 2+2+1 is excluded, for every placement in every marked shape, without a prime census. This strengthens the earlier distinct-square repeat gate: it excludes repeated as well as distinct projection patterns and does not require the ten common-pair placements of that gate. It is not a closure of the 41 six-singleton templates.

## 1. Actual complement weights for a triple and a pair

Write each actual odd label as a linear form l_i=h_i+x_i t, where h_i involves the three H variables and t is the exterior variable. Consider three indexed positions with pairwise distinct x_1,x_2,x_3. Put e_1=x_1+x_2+x_3 and e_2=x_1x_2+x_1x_3+x_2x_3. There exist unique field weights lambda_i with

    sum lambda_i=1,   sum lambda_i x_i=0,
    sum lambda_i product_(j != i) x_j=0.

Indeed the third row of this 3-by-3 system is x_i^2-e_1 x_i+e_2, so the determinant is the nonzero Vandermonde in the x_i. This argument needs distinct values, not distinct squares, and allows one zero. Thus the same weights make the selected singleton product H-only and the complementary pair product have exterior degree at most one. Nothing about equality of the h_i is required.

For two positions with distinct projections u,v, select one, with weights mu=u/(u-v) for selecting u and 1-mu for selecting v. Then the complementary singleton has weighted exterior coefficient mu*v+(1-mu)*u=0; the selected singleton has exterior degree at most one.

If five indexed positions have no projection of multiplicity three, they can be partitioned into a distinct triple and a distinct pair. For the patterns 2+2+1, 2+1+1+1, 1^5 choose one occurrence of each repeated value in the triple and fill it with singletons; the two remaining projections differ. Independently weight the one-position selections in each block. The weights on the resulting two-position selections sum to one. The weighted selected product has exterior degree <=0+1=1, and its actual three-position complementary product has degree <=1+0=1. Independence of the weights gives these product identities literally, even if the H-components repeat or differ. For a baseline selection of three positions instead, exchange selected and complementary products using the identical weights. In either orientation both exterior degrees are at most one.

For the exceptional zero singleton, its product (if selected) is an H-linear form and its empty product is 1. Both orientations have exterior degree zero.

## 2. A binary profile lemma covering all placements

Let C be any two-element subset of E (the common types), and F=E minus C the two exceptional types. There exists a feasible profile delta_g with sum delta_g=3, delta_g=-1 on C, delta_g in {0,1} on every other type, such that

    gap(w)=sum_(g=4..15: w dot g=1) (1-2 delta_g) >= 0  for every w in F2^4,

and every zero-gap word avoids C.

The [24-row Lean certificate](../sims/ZeroSingleton4.lean) checks this exactly. It lists every marked shape and every unordered exceptional pair once; all remaining types in E are C. The column of marked extra types and the interior extra list specify shifts +1, all other noncommon shifts being 0. The certificate checks exact pair coverage, all 16 gaps, feasibility of shifts, and avoidance of C for every tied word. The two common masses need only be positive. The order of the two exceptional types is immaterial, so it covers both assignments of mass 0 versus mass 2 in all 48 ordered placements. This is a fixed finite binary lemma, independent of p and of all H-labels.

## 3. Application to the minimum Fourier orbit

Use the actual-position identity [A17, section 1](inactive-exterior-equality-agent17.md), which can also be reconstructed directly: on the kernel of the binary selection map, the odd zero-sum indicator has Boolean degree at most D=4(p-1) and equals the indicators of empty and full selection. For a character represented by a minimum selection of D positions, taking its Fourier coefficient gives

    sum_(w: gap(w)=0) tau(prod_(j in actual flipped selection w) l_j)=1/2,

where tau extracts the monomial of exponent p-1 in all four variables. The formula uses Wilson and Fermat, and equality flips complement actual positions in each hit fiber. This is the same inherited identity used in A12's simultaneous-capacity argument; the present profile requires only the binary gap check above.

Fix arbitrary feasible selections outside the exceptional mass-two fiber. Its baseline shift is 0 or 1, so it selects exactly two or three of the five positions. Replace that choice by the normalized weights of section 1 and take the same weighted combination of the minimum-orbit identities. This preserves the right side 1/2. For each tied word, the two common fibers are unflipped and therefore contribute exterior degree at most

    (m_c1-1)+(m_c2-1)=p-3.

All unmarked factors have exterior degree zero, the exceptional singleton has exterior degree zero in either orientation, and the weighted exceptional five-position product has exterior degree at most one in either orientation. Each term therefore has exterior degree at most p-2; tau vanishes. This contradicts 1/2. QED.

## 4. Scope and reproducibility

The result is a field-uniform new necessary multiplicity condition conditional on the precise inherited mass-(p+1) six-singleton reduction, not a proof of the original higher-prime Davenport statement. Remaining cases include a nonzero exceptional singleton, a zero singleton with a triple-or-higher multiplicity in the five-position fiber, the 3+3 distribution, larger R and p=5,7. The Lean file checks the fixed binary profile table and coverage, not the Fourier or arbitrary-field weighted-product argument. The local strict Lean 4.36.0-rc2 run passed both declarations; coverage has no axioms, all_profiles uses only propext, Classical.choice and Quot.sound. Independent proof-level review requested.
