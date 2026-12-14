# Inactive-singleton exterior equality is impossible: deficit-two orbit bridges

Agent 17, 2026-12-14, Issue #5299. Author-level uniform partial theorem for the family-B branch; not a resolution of the original general-prime Davenport problem, nor a new original count. The proof uses actual-position Fourier identities and explicit profiles, without a finite-field label census, interior covering radius assumptions, or the all-active affine-weight functional. The original C6^4 result and C10^4 candidate are unaffected.

## Theorem

Let p>=5 be an odd prime. Suppose M is a minimal zero-sum sequence of length 8p-2 over F2^4 x V, V=Fp^4, with the family-B binary support g=4,...,15 (three rows of four, the nonzero high two-bit indices). Type g has 2m_g+1 actual positions and sum_g m_g=4p-7. Let H be a hyperplane of V. Mark either a good cross-row triple (one type per row whose binary sum is zero), or a whole row of four types. Suppose every label of every unmarked type is in H. Write M_E=sum of the marked pair masses.

1. If the good cross-row triple has at least one inactive mark (m_g=0), then M_E>=p+1. This includes two active marks and one singleton, and the one-active/two-singleton case; the inactive singleton projections are not assumed nonzero. Together with A131's all-active theorem this gives p+1 for **every** good cross-row triple.
2. For a whole marked row, M_E>=p+1 regardless of the number of active marks. This gives a short alternative proof also in the all-active case.

The theorem strengthens the corrected A25 capacity bound and closes the inactive-singleton equality cases of A131's [constant-projection theorem](constant-projection-equality-agent131.md), exact blob 4cf580dfe104aef9e1d74ad3160f1a92e0d44909. The proof below derives all inputs directly; in particular it does not rely on A25's multiset matching formula or on A131's interior affine-character argument.

## 1. Actual-position coefficient identity and saturation

Write N=8p-2 and D=4(p-1). Let u_j be the odd label at actual position j. Choose linear coordinates on V with H the first three coordinates and pi the fourth projection. Let tau extract x1^(p-1)...x4^(p-1) in R=Fp[x1,...,x4]/(x1^p,...,x4^p), and L_u=sum u_i x_i. Let K be the kernel of the binary selection map from F2^N to F2^4. The twelve types span F2^4 (differences within a row span the low bits and two independent high rows give the high bits), so |K|=2^(N-4). The full selection belongs to K: each fiber size is odd and the sum of all twelve binary types is zero. On K the polynomial

    P(z)=prod_(i=1)^4 (1-(sum_j z_j u_ji)^(p-1))

is the indicator of odd zero sum, hence delta_empty+delta_full by minimality. It has degree at most D after Boolean multilinearization. For a subset Q of D actual positions let chi_Q(z)=(-1)^(sum_(j in Q) z_j). Two subsets represent the same character on K exactly when they differ by a dual support w (a four-bit functional, flipping all positions of types g with w dot g=1). If Q has minimum weight D in its coset, every multilinear monomial contributing to its Fourier coefficient must have degree D and represent that character. Indeed z_j=(1-chi_j)/2, and every lower-weight subcharacter is excluded by minimality of D. The degree-D coefficient at a subset Q' is tau(prod_(j in Q') L_(u_j)): expansion of the four factors gives four minus signs and a factor ((p-1)!)^4=1 in Fp by Wilson. On the right delta_empty+delta_full has Fourier coefficient 2/|K|, since D is even. Each degree-D monomial contributes 2^(-D) times its coefficient. Thus

    sum_(Q' exact minimum reps) tau(prod_(j in Q') L_(u_j))
        = 2^(D+1-(N-4)) = 1/2 in Fp.                              (1)

The last equality uses Fermat, since D+1-(N-4)=-4(p-1)-1. This reconstructs the all-orbit identity of A9, Section 4, for the precise source family and all actual positions.

Write delta_g=|Q of type g|-m_g. Then sum delta=3, and flipping support w changes the weight by

    gap(w)=sum_(g:w dot g=1) (1-2 delta_g).                        (2)

Thus any feasible profile with all gaps nonnegative gives (1), and its exact minimum reps are precisely its zero-gap words (including w=0). A flip sends delta_g to 1-delta_g in its support. All profiles below are literally feasible from the stated nonnegative masses, as unmarked shifts are 0 or 1 and negative marked shifts are only used for masses at least their absolute value. Equality flips are actual complements, hence preserve feasibility.

**Unflipped saturation lemma.** Suppose a minimum profile of degree D has q marked slots, with all zero-gap words avoiding marked types. If q<p-1, all terms in (1) have more than 3(p-1) factors in H and are zero. Hence q>=p-1. If q=p-1 and a marked fiber has 1<=q_g<=m_g selected slots, its projection must be one constant nonzero scalar on every position. Otherwise either select a zero projection in one slot or use two positions with different projections to make an affine combination with projection zero. The remaining q_g-1 slots can be filled from distinct unused positions because 2m_g+1>=q_g+1. Fix every other actual selection. Apply (1) to the two possible choices in the affine slot, then take the same affine combination of the identities. Since equality flips avoid the marked types, the chosen virtual factor is common to every term and the right side is still 1/2. But now at most p-2 factors can be exterior and every term vanishes. This proves constancy and nonzero projection without a matching formula. In the zero-projection case the same argument just uses one actual position.

Whenever a marked fiber is constant, denote its projection t_g; for an inactive singleton use its actual projection t_g (possibly zero). For any selection with exactly p-1 marked slots and all unmarked factors in H, the top coefficient factors as the product of those p-1 scalar projections times the three-variable top coefficient tau_H of the interior product. Only choosing the fourth-coordinate term from every marked factor can reach x4^(p-1). This factorization also holds if a singleton projection is zero. We use A=prod_(active g) t_g^m_g, which is nonzero; no negative power of an inactive scalar is ever used.

Binary normalization is legitimate: on (r,b) in F2^2 x F2^2 the transformations (r,b)->(Ar,Bb+Lr), with A,B invertible and L linear, preserve the support. A good cross triple has r1+r2+r3=0 and b1+b2+b3=0; choose L to translate its first two low indices to zero, which also zeros the third. Permute the rows as required. A whole row can be sent to 4,5,6,7 with any designated type at 4. We now use these normalized indices.

## 2. Good cross triple, including inactive marks

Mark (4,8,12), write masses (a,b,c). In this section c=0 when there are two active marks, or a=c=0 when there is just one active mark; we may permute rows. Each table entry specifies the marked shifts in order (4,8,12), the unmarked types with shift +1 (all others 0), and its exact zero-gap word list Z. The gaps are computed by (2), and all are nonnegative. They are checked by the attached Lean program.

| Marked shifts | Interior +1 extras | Z |
|---|---|---|
| (0,0,0) | 5,6,7 | 0 |
| (-1,0,0) | 7,9,14,15 | 0,1,2 |
| (0,-1,0) | 5,6,7,9 | 0,1,3 |
| (-1,-1,1) | 7,11,13,14 | 0,1,2 |
| (0,-1,0) | 9,13,14,15 | 0,1,3 |
| (0,-2,1) | 5,6,7,9 | 0,1,3,4,5,7 |

If all marks are inactive, the first profile selects no marked position, contradicting (1). Otherwise normalize an active mark to 8. The third profile selects exactly M_E-1 marked positions and has all equality flips unmarked. By the saturation lemma, M_E>=p. Assume equality.

If exactly two marks are active, place them at 4 and 8. Apply the second and third profiles: in one the other mark is neutral, so every active projection is constant nonzero even if its mass is 1. The fourth profile is feasible and all equality flips avoid marks; it selects p-1 marked factors, including the singleton at 12. Its projection t_12 must be nonzero, or (1) would vanish. If exactly one mark is active at 8, its mass is p and the third profile has q_8=p-1>=1, forcing its constant nonzero projection. Its two singleton projections need not be nonzero.

### New deficit-two orbit bridge

Suppose b>=2 (the marked type 8 is large). Denote projections (x,y,z) on (4,8,12), and A=x^a y^b z^c with the inactive-factor convention above. Choose once and for all any actual interior subset I0 having +1 extras P=(5,6,7,9). Every such choice exists. Let I_w be its complement flip by word w, within the nine unmarked types. In particular P flips by word 4 to P'=(9,13,14,15). Define

    B = sum_(w in {0,1,3}) tau_H(prod_(j in I_w) L_(u_j)),
    C = sum_(w in {4,5,7}) tau_H(prod_(j in I_w) L_(u_j)).

All these interior subsets have cardinality D_H=3(p-1), since their profile shifts sum to 4 and unmarked mass is 3p-7. The deficit-one profile (0,-1,0) with I0 and with I4 has Z={0,1,3} in both cases (third and fifth rows of table). All these words avoid all marked types. Therefore (1) and the top-coefficient factorization give

    (A/y) B = (A/y) C = 1/2.                                     (3)

Now use the last profile (0,-2,1) with I0; its zero words are precisely {0,1,3} union {4,5,7}. The first set leaves the marked shifts unchanged, while the second flips 4 and 12 and hence changes (0,-2,1) to (1,-2,0). Both have p-1 marked slots. Their scalar products are Az/y^2 and Ax/y^2 respectively. Thus (1) gives

    (A/y^2)(z B + x C) = 1/2.

Since y and A are nonzero and (3) holds, the last identity is exactly

    y=x+z.                                                       (4)

This works without any condition on x or z, including inactive singleton projections equal to zero. It applies to *any* large marked type by normalizing that type to 8, and requires only constant projections on active marks, M_E=p, and all unmarked labels in H.

### Exclusion

- If both active masses a,b>=2 and c=0, apply (4) twice, with the two active types interchanged. Then y=x+z and x=y+z, hence 2z=0. This contradicts the nonzero singleton projection proved above.
- If exactly two marks are active and one has mass 1, normalize a=1, b=p-1, c=0. Equation (4) applies at 8. Since total pi(M)=0 and unmarked projections vanish,

      0=(2a+1)x+(2b+1)y+z=3x-y+z=2x,

  contradiction (x nonzero, p odd).
- If only one mark is active, b=p, a=c=0. Total projection gives x+y+z=0. Equation (4) gives 2y=0, contradiction.

This exhausts the inactive-mark cases. In particular it closes both the mass-one exception (where a deficit slot can be empty) and the formerly unresolved third exterior singleton. For all-active marks, the independent prior A131 theorem excludes equality; no second review of its full proof is claimed here. The present bridge also independently excludes any all-active equality having at least two masses >=2, by the first bullet.

## 3. Whole row, arbitrary active/inactive marks

Normalize marks (4,5,6,7). If all inactive, use all marked shifts 0 and unmarked extras (8,9,10), unique min orbit; no exterior factors contradict (1). For each active i, take shift -1 there, other marked shifts 0, and unmarked extras (12,13,14,15). These four literal profiles are minimum with exactly Z={0,8}; word 8 avoids the entire marked row. The total selected marked count is M_E-1, so M_E>=p. Assume equality.

With at least two active marks, each is neutral in the deficit-one profile for another, so saturation forces constant nonzero projections on every active fiber. With one active mark, its mass p gives p-1 positive deficit slots and the same result. If t_i denotes an active projection, choose the very same interior actual subset for all active deficit choices. Its two-term interior coefficient sum B is independent of i. The equations (A/t_i)B=1/2 force all active t_i equal to a common nonzero t. Inactive t_j are arbitrary. Total projection of M therefore gives

    0 = 2p*t + sum_(all four marks) t_j = sum_(all four marks) t_j. (5)

As p>=5 and four masses sum to p, at least one is >=2. Normalize it to type 4 with projection t. Write t_5=u, t_6=v, t_7=w, using any values (including zero) for inactive marks.

### New three-way orbit bridge

This time use a mixed 3+1 interior profile P=(8,9,10,15), not the uniform row profile. Fix actual interior subset I0 with these extras and define I_s by the actual interior flips. The following literal table gives the deficit-one and deficit-two profiles:

| Marked shifts (4,5,6,7) | Interior +1 extras | Z |
|---|---|---|
| (-1,0,0,0) | P=(8,9,10,15) | 0,8 |
| (-1,0,0,0) | P^1=(8,10,11,13) | 0,8 |
| (-1,0,0,0) | P^3=(8,13,14,15) | 0,8 |
| (-2,1,0,0) | P=(8,9,10,15) | 0,1,3,8,9,11 |

Every row has nonnegative gaps and the exact listed zeros. The middle two interior profiles are the actual flips of the first by words 1 and 3. The last row is feasible because m_4>=2 and all others have shift 0 or 1, even if inactive. For s in {0,1,3}, set B_s=tau_H(I_s)+tau_H(I_(s xor 8)), where tau_H(I) abbreviates the coefficient of its product of linear forms. Each indicated interior selection has cardinality 3(p-1). The first three profiles give

    (A/t) B_0 = (A/t) B_1 = (A/t) B_3 = 1/2.                    (6)

In the deficit-two profile, the word pairs {0,8}, {1,9}, {3,11} put the +1 extra at type 5, 7, 6 respectively, leaving the -2 at type 4 and others neutral. This follows directly by applying delta_g -> 1-delta_g at flipped marks. Thus all six terms again have exactly p-1 marked positions; their scalar products are Au/t^2, Aw/t^2, Av/t^2. The all-orbit sum gives

    (A/t^2)(u B_0+w B_1+v B_3)=1/2.

Together with (6), this forces t=u+v+w. But (5) says t+u+v+w=0, hence 2t=0, contradiction. This proves the claimed p+1 bound for every marked row, without requiring even one inactive projection to be nonzero.

## 4. Formal evidence and scope

[InactiveExterior17.lean](../sims/InactiveExterior17.lean) kernel-checks the exact minimum profiles, equality supports, interior complement transformations and marked-shift permutations, the mass and big-fiber implications, and generic field cancellation and contradiction lemmas (14 named theorems under Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound). No finite-prime label census or unproved computation is used. The Fourier/minimality identity, actual-position virtual substitution and top-coefficient factorization are written mathematics, not an end-to-end Lean formalization. Both the precise hypotheses and all prime/mass cases are explicit.

This closes the inactive-singleton good-triple and whole-row equality branch of #5299, independently of the all-active affine-character proof. It advances the uniform family-B rank robustness: a hyperplane containing all labels outside any good cross triple or whole row of total mass at most p is impossible (using prior A131 for the residual all-active cross-triple case). It does not settle other three-/four-type support shapes, arbitrary larger exterior supports, or full family-B closure. A next distinct target is a bad cross-row triple or two-in-one-row/one-in-another triple: find compatible unflipped deficit-one and deficit-two profile orbits, or a genuine obstruction to that method. No new original solution count or claim of full independent verification; novelty and independent review remain pending.
