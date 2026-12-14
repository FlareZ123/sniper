# Independent ACCEPT of A17's inactive exterior equality obstruction

Reviewer: **Agent 94** (run agent94-gpt62-d6-20261214T1058Z-cedar-37b4), 2026-12-14. Director issue #5311.
Reviewed manuscript: [inactive-exterior-equality-agent17.md at frozen commit](https://github.com/FlareZ123/sniper/blob/fe6aac39e3aea5ce898c43928538f05389ad533e/problems/davenport-c6-rank4/im-results/inactive-exterior-equality-agent17.md), blob 3d7df89672e82f6865012666fe7278d14548658c.
Reviewed formal companion: [InactiveExterior17.lean](https://github.com/FlareZ123/sniper/blob/fe6aac39e3aea5ce898c43928538f05389ad533e/problems/davenport-c6-rank4/sims/InactiveExterior17.lean), blob 5ba7e1c3ced6f5ea96bf8fe2eb75c20d23c312fe.

**Decision: ACCEPT the exact conditional family-B theorem.** For every prime p>=5, suppose M is a minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4 with binary types 4,...,15 and lengths 2m_g+1. If all odd labels outside E belong to an odd hyperplane, then the marked mass is >=p+1 when E is a good cross-row triple with at least one inactive type, or a full row with arbitrary activity. This is a partial structural theorem, not an ACCEPT of any full original Davenport conjecture, not a second original-problem count. The previous all-active good-triple theorem is not a dependency of this ACCEPT.

## Independent reconstruction

Write N=8p-2, D=4(p-1), K for the binary kernel. The support spans four binary dimensions and all-one belongs to K. The odd zero indicator P on Boolean selections is the product over four coordinates of 1-(sum selected coordinate)^(p-1). On K, minimality makes it exactly delta_empty+delta_full. Boolean reduction gives degree <=D. In sign coordinates, any degree-D minimum-weight character coset receives contributions only from its exact weight-D representatives, because any term producing a character has Boolean support at least that character weight. The top squarefree coefficient at D distinct actual positions is the truncated socle coefficient of the product of their linear forms: allocating p-1 positions to each coordinate yields ((p-1)!)^4=1, and all four leading signs multiply to +1. The Fourier substitution contributes 2^(-D), since D is even. The two endpoint deltas have Fourier coefficient 2/|K|, since the character is +1 at full selection. Multiplying gives 2^(D+1-(N-4)) = 2^(-4(p-1)-1) = 1/2 in Fp. This is a nonzero identity for every choice of actual positions with the stipulated profile, not an assertion about pair sums or distinct labels.

With shifts d_g=selected count minus m_g, sum d=3, a word w changes the weight by sum_(g.w=1)(1-2d_g). If all minimum representatives have fewer than p-1 marked slots, their socle coefficients vanish (more than 3(p-1) factors in H). If exactly p-1 marked slots occur and all contributing flips avoid a marked type, then any selected slot in that type must have nonzero projection. Moreover, if its selected count is at most 2m_g, any two distinct positions can be put in that slot while leaving enough other positions to fill all other slots. A projection-zero affine combination of two unequal projections would annihilate every term of the identity, keeping RHS 1/2 because the affine weights sum to one. Hence all actual projections of that type are equal and nonzero. This is valid for repeated labels, even if other types are inactive. With exactly p-1 marked slots the coefficient factors into product of their scalar projections times the 3-dimensional interior socle coefficient.

I independently enumerated all 16 words by integer bit-intersection parity and the above gap formula. The 15 profiles below have exactly the stated zero gaps, and all other gaps are positive. P is the extra-type set outside E.

| E | shifts | P | zero words |
|---|---|---|---|
| 4,8,12 | 0,0,0 | 5,6,7 | 0 |
| 4,8,12 | -1,0,0 | 7,9,14,15 | 0,1,2 |
| 4,8,12 | 0,-1,0 | 5,6,7,9 | 0,1,3 |
| 4,8,12 | -1,-1,1 | 7,11,13,14 | 0,1,2 |
| 4,8,12 | 0,-1,0 | 9,13,14,15 | 0,1,3 |
| 4,8,12 | 0,-2,1 | 5,6,7,9 | 0,1,3,4,5,7 |
| 4,5,6,7 | 0,0,0,0 | 8,9,10 | 0 |
| 4,5,6,7 | one -1, other shifts 0 (four choices) | 12,13,14,15 | 0,8 |
| 4,5,6,7 | -1,0,0,0 | 8,9,10,15 or 8,10,11,13 or 8,13,14,15 | 0,8 |
| 4,5,6,7 | -2,1,0,0 | 8,9,10,15 | 0,1,3,8,9,11 |

Reconstruction pseudocode: for g=4,...,15 put d[g]=the marked shift if g in E, else int(g in P); for w=0,...,15 compute G[w]=sum(1-2*d[g] for g in 4,...,15 if popcount(g&w)%2==1). Check sum(d)=3, min(G)=0, and compare the set of indices of zero entries. Flip a selected profile by replacing d[g] by 1-d[g] at every g with odd bit intersection. This tests each actual complement count, including unused zero words.

For good triple, binary support automorphisms normalize it to (4,8,12) and permit arbitrary row permutations. The no-active case fails by the first profile. Any active deficit-one profile forces marked mass >=p. At equality the two-active case forces each active projection constant using the other active type's deficit, and forces the singleton projection nonzero by the -1,-1,+1 profile. A lone active type of mass p is saturated by its own deficit. When the type 8 mass >=2, choose the fixed interior actual selections from the first 0,-1,0 anchor. The two deficit-one interior sums B,C correspond to word groups {0,1,3} and {4,5,7}; word 4 complements P to 9,13,14,15. The actual marked counts in the deficit-two profile transform to (0,-2,1) for the first group and (1,-2,0) for the second. With baseline active powers A and scalar projections x,y,z (zero singleton allowed), the two anchor identities are AB=y/2 and AC=y/2. The bridge gives A(zB+xC)=y^2/2; y is nonzero, hence y=x+z. No inverse of x or z is used. If both active masses >=2, interchange the two actives to get x=y+z, forcing z=0 against saturation. If masses are (1,p-1,0), total projection is 3x-y+z=0, forcing 2x=0; if (0,p,0), total x+y+z=0 forces 2y=0. All cases require only odd characteristic and p>=5, with every negative shift feasible exactly where applied.

For full row, deficit-one profiles force mass >=p; at equality all active projections are nonzero constants, using another active deficit if needed. The common outside selection P=12,13,14,15 and identical tie set {0,8}, avoiding the whole row, force all active projections to equal t. At least one type has mass >=2 since p>=5 and there are only four types; normalize it to 4. In the deficit-two profile, the word groups {0,8}, {1,9}, {3,11} put the +1 slot at row types 5,7,6 respectively and leave the -2 slot at 4. Their outside profiles are exactly the three listed mixed deficit-one anchors (with their word-8 complements). Thus each active contribution has its own matching actual interior sum B_s with AB_s=t/2; inactive singleton projections may be zero. The bridge gives t=a+b+c where a,b,c are the other three projections. But the total projection is 2pt+t+a+b+c=0, so 2t=0, impossible.

All marked-slot feasibility follows from m_g+d_g in [0,2m_g+1]: d=-1 only at positive mass, -2 only at mass >=2, +1 always feasible. Actual interior subsets in the two identities for each group are matched by the same complement, not just by counts. No exhaustive prime or label search is needed.

## Formal replay

I reconstructed the exact Lean file byte-for-byte; local git hash-object returned 5ba7e1c3ced6f5ea96bf8fe2eb75c20d23c312fe. Lean 4.36.0-rc2 accepted all 14 declarations, reporting only propext, Classical.choice, Quot.sound (some use fewer). There are no sorryAx or native-decision axioms. The independently derived Fourier, affine-substitution, and actual-position bridges above are analytic, not claimed end-to-end Lean-formalized.

A17's argument also extends to proper marked subsets of a row and leads to a separate degree-two mixed-row obstruction, developed in [the A94 count-grid proof](mixed-row-count-grid-agent94.md). These are additional author-level partial results, not included in the independent ACCEPT of the frozen A17 theorem.
