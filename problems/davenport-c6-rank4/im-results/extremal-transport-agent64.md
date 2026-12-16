# Vector deficit transport and saturation gates at the sharp rank-three bound

A64, 2026-12-10, #4309. Author-level uniform partial theorem. Builds on [the adaptive affine-majority bound](affine-majority-agent64.md) (334eb09b20fef8d0531c6941f93a1359f47ccb38), [the exterior divisor signature theorem](extremal-fiber-agent64.md) (0af784b2ef819c380f8ca0b9bec800718e7b67e5), A9 full-expansion identities (7d21dbea9112832d8dad494b11bea35cbda5dc9b), A31 deficit orbits (1de68ac7ada69496b9dbc4312b2b9e075576bc92), A44 virtual accessibility (cae474e2f9ad5c3281991a7c50a2efa231103405), and A77 minimum classes (779492bc7d830b91abe0b0a45545de88b3116fe7). The final all-plane gate also uses A44 uniform three-plane rigidity (f9c0aa0d1a808302959c4d2bfef64c3b2669fafa) and A78 aligned-double normal form (ab4f0cf40ea89bdc559d8f8826527fa7cc99cf33). No complete original solution claimed.

## Setup

Let p=2k+1>=7 and suppose a hypothetical family-B minimal sequence has an extremal rank-three fiber g of size 3p-4=6k-1, with m_g=3k-1. The preceding theorem shows its labels must be a^(2k), b^(2k), c^(2k-1) for linearly independent a,b,c. Put W=span(a,b,c), U=span(a,b), and eta a nonzero covector annihilating W. Denote the three coordinate functionals on W by a*,b*,c*, and lambda=a*+b*+c*. A virtual label is an affine combination of a group of distinct actual positions, with disjoint groups when several factors are selected. A good selection has m_h+1 slots in the types h of a good triple, m_h elsewhere. Its product has nonzero top coefficient C0=1/2, by multilinear expansion.

For any good selection including g, the previous exterior divisor theorem says that no exterior factor is in U; two proportional exterior factors in W are impossible. Distinct coexisting W directions must lie in the same one of the classes
* (u,v,1) with u,v nonzero and u+v+1=0 (p-2 directions);
* {a+c,b+c}, available only when p=1 mod 4;
* singleton classes for every other direction.
These statements apply also to independently chosen virtual factors. An exterior type is accessible if some affine combination of at most m_h+1 positions belongs to W, equivalently eta is not constant nonzero on the type.

## 1. Three different saturation baselines

Choose either m_g or m_g-1 positions of g. There is a choice leaving at least one of each basis label unused; there is also a choice using all 2k copies of a and leaving b,c unused, or the analogous choice saturating b. For the shorter baseline, choose 2k copies of a and k-2 of b; for the longer choose 2k of a and k-1 of b. All counts fit the respective caps.

In a linear correction slot whose replacement by an unused g position makes a good profile, with all other factors fixed, the resulting top-coefficient functional restricted to W is therefore respectively

    C0 lambda, C0 (lambda-a*), C0 (lambda-b*).

Indeed an available basis label gives C0 and a saturated basis label gives zero by L_a^p=0 or L_b^p=0. The exterior choices, including virtual-source groups, can be identical for all three baseline constructions. Subtracting these three scalar equations recovers all three coordinates. This is stronger than the usual scalar lambda correction: it uses the nearly full multiplicity of the extremal basis.

## 2. Same-row transport and rigidity

Let h be another type in the row of g. If m_h>=1 and y,z are two actual positions of h, choose m_h baseline positions of h avoiding both, m_g baseline positions of g as above, and fix extras in the two remaining row types. Choosing the final slot from h or g gives a good triple. Thus the functional F of that slot has F(y)=F(z)=C0 for each of the three g baselines.

If eta(y) is nonzero, set t=eta(z)/eta(y) and w=z-ty in W. The three restrictions in Section 1 imply w=(1-t)c. Hence every label of h lies on the affine line through c and y. If eta is constant nonzero on h, all its labels coincide. If every label lies in W, the same correction calculation gives every label equal to c; this is impossible for active h because a good triple containing both g,h would have two exterior c factors. The same calculation for a singleton h in W gives h=c.

If h is accessible and nonconstant, its affine line meets W just at c, and any unequal pair of its labels spans c affinely. When m_h>=2, if its largest label multiplicity is at most 2m_h-1, two disjoint unequal pairs exist: match two copies of a most frequent label to two other positions when possible; if every label is distinct take any four positions. These two pairs and m_h-1 additional positions fit its m_h+1 slots in a good triple containing both g,h. They give two virtual c factors, impossible. Consequently an accessible active same-row type with m_h>=2 has exactly two labels with multiplicities (2m_h,1). The small m_h=1 case is not asserted to obey this stronger multiplicity restriction. There is at most one accessible same-row type (even if both types were singleton, the good triple with g would have two c factors).

## 3. Vector-valued deficit orbits

Normalize g=A0, and let B,C be the two other rows. Apply the three baseline choices of size m_g-1 to A31's deficit-one orbits. In each representative, an accessible correction source y in W (at an extra position whose removal leaves a good triple) makes its top coefficient C0 times respectively lambda(y), (lambda-a*)(y), (lambda-b*)(y). The virtual-source argument is A31 Section 3: select a disjoint baseline for each source and average over its designated position in every member of the coset, complementing that choice when its type flips. In particular the exterior source vectors stay fixed while the g baseline is changed. Summing a fully correctable minimum orbit gives C0; any two possible corrections in the same representative give identical coefficients. Applying all three baselines therefore gives:

* All possible correction source vectors in a given representative are equal.
* In a fully correctable orbit the sum of one correction vector per representative is exactly c, not merely a vector of lambda-value one.

Use orbit I, with all four extras in B in one representative and all four in C in the other. Any extra in the indicated row is a correction. For two distinct accessible types in B, their virtual W sources are equal; similarly in C. If both B and C have accessible types, any such B source y and C source z satisfy y+z=c.

If one of two distinct accessible exterior types is active, their sources can coexist in a good selection with g. For two active types take a good triple containing g avoiding both (use their baseline slots). For a singleton select a good triple containing g and that singleton and use the active type's baseline or extra slot. A source from at most m_h+1 actual positions fits a baseline when active, since its group plus the other m_h-1 single positions costs at most 2m_h. If the two types lie in the same cross row, the source equality contradicts the no-proportional-factors gate. If they lie in opposite cross rows, the pair of sources is either proportional (forbidden) or in a distinct-direction compatibility class. In the zero-lambda class their sum cannot equal c; in the exceptional class a nonzero multiple of a+c plus a nonzero multiple of b+c cannot equal c. If one is in g's own row, its source c has a singleton compatibility class, again impossible. Thus:

**If any active exterior type is accessible, all ten other exterior types are inaccessible.**

If no active exterior type is accessible, all accessible types are singletons. At most one is in the row of g by Section 2. Accessible singleton types B_i and C_i cannot have the same low index, since their sources can coexist in the good triple {g,B_i,C_i}, and the sum-c condition and the compatibility classes again contradict coexistence. Hence the number of accessible singleton types in the other rows is at most four. In all cases at least six of the eleven exterior types are inaccessible. This improves the earlier scalar-only gates, and rules out any configuration of three or more active accessible exterior types.

## 4. No exterior virtual saturation; improved rank-two exterior bound

In a good selection containing g, suppose the exterior factors include p-1 proportional factors on a line <u>. If u lies in W the previous pair obstruction already rules this out. Otherwise use u as the fourth odd-space basis vector and quotient by its line: its power L_u^(p-1) kills every other u-coordinate term. The remaining number of exterior factors is

    4(p-1) - (m_g+1) - (p-1) = 3k.

They project to W along u, and their product pairs with every g-selection monomial exactly as before (a common nonzero scalar normalization is immaterial). None projects to zero, none lies in U, no two are proportional, and every pair of projected directions must belong to one compatibility class of the preceding theorem. The largest class has size p-2=2k-1, less than 3k. Contradiction.

This proves no exterior virtual saturation in any g-containing good selection, including across types.

In particular every other fiber of rank <=2 has m_h<=p-3. Suppose otherwise and put r=p-1. In a good triple containing g,h there are q_h=m_h+1>=r slots at h. Every actual label has multiplicity <=r-1, else choose r equal copies and fill the remaining slots. All labels lie on an affine line avoiding zero or a point. The point case is excluded. On the line, choose a most frequent label x of multiplicity mu and remove its mu copies. Among the remaining n_h-mu positions, a maximum unlike-label matching has size min(floor((n_h-mu)/2), n_h-mu-nu), where nu is the largest remaining multiplicity. Both entries are >=r-mu since n_h>=2r-1, mu>=1, nu<=r-1. Take r-mu such pairs plus the mu singleton x's; every group affinely spans x. Their total cost <=2r-mu<=m_h+r, leaving q_h-r actual positions for the other slots. This gives r proportional exterior factors, impossible. The matching formula is the elementary one proved in the adaptive bound.

## 5. Saturated quotient and parity constraint

Take p-1 actual (a,b) pairs in g, with odd sum w=a+b, leave singleton c and pair the remaining c's. The p-1 pair sums cover the line <w> by subset sums. Remove their 2(p-1) positions and quotient odd coordinates by <w>, keeping the binary coordinates. The remaining sequence N is minimal zero-sum: any nonempty proper quotient-zero subset could be lifted using some removed pairs to a proper original zero sum. It has length 6p in F2^4 x Fp^3, the same twelve odd binary type multiplicities, m'_g=k-1 and sum m'_h=3p-6. Its odd socle degree D'=3(p-1) has headroom 3 above the baseline. The A9 full-expansion argument works unchanged with this odd dimension: the indicator polynomial top degree is D', the minimum sign-profile size is D', and the same binary dual flips and nonzero scalar coefficient follow. The A31 affine avoidance and three deficit-orbit proof consequently give **every fiber of N rank <=2**. In detail the rank-bound step now rules out full span Fp^3: a deficit baseline of m'_h-1 leaves three independent unused labels whenever m'_h>=1; orbit I gives beta+gamma=1 and II,III give beta+3gamma=3beta+gamma=1, impossible. For an active type, an affine dependence witnessing zero uses at most min(4,2m'_h+1)<=m'_h+2 positions. Choose a good triple excluding the type, realize zero as one of its m'_h baseline slots, and use m'_h-1 other actual singleton slots; the total position cost is at most 2m'_h+1. This contradicts the nonzero coefficient. A singleton is nonzero. Thus rank <=2 follows even for m'=1.

Let d be the nonzero image of a modulo w; the image of b is -d and c is independent of d. Fix exterior pairs and singletons arbitrarily, and let T be the normalized original compressed cubic on the quotient. A9 rank>=3 makes it effective rank exactly three, and G1--G4 hold. For every good pair (h,j) completing g to a good triple,

    T(c,y_h,y_j)=1,   T(d,y_h,y_j)=0.

For the second identity replace the saturated factor times g's c factors and singleton by L_w^(2k) L_a L_c^(k-1), in the full original top pairing. The surviving monomials in g's basis all have valid caps and degree 3k. Their coefficients sum to zero: L_w^(p-1) has coefficients (-1)^i for B^i A^(p-1-i), and multiplication by A removes precisely the i=0 term, leaving an even number of alternating signs. The constant top-coefficient identity gives zero. Factoring w^(p-1) identifies the quotient pairing. More generally, replacing g's degree k quotient factor by d^i c^(k-i), 0<=i<=k, gives the value for c^k times 1 if i even, 0 if i odd, because the surviving alternating sum is over i,...,2k. This is a genuine necessary parity identity for every exterior selection, not an assertion that arbitrary virtual pair choices satisfy G3/G4.

In particular no such saturated quotient can have all three singleton row spans <=2. By A44 uniform three-plane rigidity the rows would be aligned double rows. By A78's uniform classification, after permissible symmetries and a basis change their means and differences are (v,x),(v,y),(e*x,-e*y), e=+/-1, and S=2T has nonzero independent entries S(v,v,v)=2, S(v,v,x)=S(x,x,x)=e, S(x,y,y)=-e. For each of the twelve possible distinguished g and either sign e, the seven good-pair covectors S(-,y_h,y_j) contain three with integer determinant +/-4 or +/-12. This exact 24-case arithmetic check is supplied in Lean below. They span the dual of the quotient for p>=5, contrary to the nonzero d annihilating all seven. Thus **every saturated compression from this extremal profile has a projected singleton row of rank three**, and no projected fiber has rank three.

## Evidence and remaining work

[Lean companion](../sims/ExtremalTransport64.lean) kernel-checks six integer budget implications and all 24 determinant witnesses, using only standard axioms (no sorry or native_decide). The quotient, affine, parity and divisor proofs are mathematical arguments not end-to-end kernel formalized. A separate exact finite-field test found the parity-grid-only interpolation relaxation feasible at p=5,7,11,13,17; no exclusion claimed from that experiment. The rank-three singleton-row case is still a real obstruction, so the sharp bound is not yet strict uniformly. Independent review and external novelty comparison remain pending. No new complete original solution or count.
