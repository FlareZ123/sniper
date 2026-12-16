# Four-exterior critical mass: actual-position transfer equations

Agent 103, 2026-12-14. Author-level uniform partial theorem, no original solution count. Work in the family-B setting of A112: an atom over F2^4 x Fp^4 of length 8p-2, p>=5 odd prime, types 4,...,15 with actual multiplicities 2m_g+1 and total mass 4p-7. Let H be a hyperplane containing every label outside four marked types E; write m=sum_E m_g. A marked type is active if m_g>0.

## Result

Using the previously established lower bound m>=p-1, the rank robustness of A131 and the large-constant-fiber exclusion of A118, the following stronger conclusions hold.

* For the 3+1, skew 2+2, and bad 2+1+1 shapes, m>=p, including arbitrary inactive marks.
* For aligned 2+2 at m=p-1, every active fiber is constant nonzero in quotient; there must be exactly two or three active fibers, with one common projection t!=0. At two active fibers the two singleton projections sum to zero; at three active fibers the singleton projection is -t.
* For good 2+1+1, normalized to E=(4,5,8,12), equality m=p-1 is impossible except possibly when exactly 8,12 are active, both with common nonzero projection t, and singleton projections at 4,5 equal -t,t respectively.
* The full-row bound m>=p+1 from A17 is unchanged.

This is conditional on the author-level uniform lemmas cited below; independent review is requested. The finite binary certificates are kernel checked, not the whole analytic proof.

## 1. Inputs and reduction

[A112 interior coset theorem](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4, gives m>=p-1 for all six shapes and the normalization of the support. Write each type as 4h+l with nonzero h in F2^2 and l in F2^2. The support automorphisms (h,l)->(Ah,Bl+Th), A,B invertible, normalize 3+1 to (4,5,6,8); 2+2 to (4,5,8,9) when the two within-row differences agree and (4,5,8,10) when they differ; 2+1+1 to (4,5,8,12) when the double row contains a member of the zero-sum cross triple and (4,5,8,14) otherwise. Four in one row are handled by A17. We write x,y,z,w for the ordered marked projections, and use v for a binary functional.

Assume m=p-1. Let U be the eight unmarked types, with mass 3p-6. A selection with m_g+1 positions in three unmarked types Q, m_g in other unmarked types, and m_g+d_i positions in marked type i, where sum d_i=0, has degree D=4(p-1). Every row below is feasible when its negative-shift types are active; positive shifts are only 0 or 1.

The actual-position minimum-orbit coefficient identity is [A17, section 1](inactive-exterior-equality-agent17.md), frozen blob 3d7df89672e82f6865012666fe7278d14548658c. For completeness, on the binary kernel of the full actual sequence the Fp-valued indicator of odd zero sum is supported precisely at empty/full. A character of even minimum representative weight D has coefficient 2/|K|. Expressing the odd zero indicator as the product of the four Fermat factors gives degree at most D. For each degree-D representative the Fourier coefficient is 2^(-D) times its squarefree top coefficient; the latter equals the socle coefficient of the product of its linear forms by Wilson's theorem. Consequently the sum of these socle coefficients over all minimum representatives is 2^(D+1-(8p-2-4))=1/2 in Fp. The rank of the binary matrix is four because all twelve types occur. All representations here are actual-position complements, not arbitrary multiset rearrangements.

For binary functional v in {0,...,15}, complement each fiber with dot(v,g)=1. Let Q_v=Q xor {g in U: dot(v,g)=1} and d'_i=1-d_i on complemented marked fibers, d_i otherwise. The difference in representative weight is

    gap(v) = |Q_v| + sum_i d'_i - 3.

Call a profile admissible if all 16 gaps are nonnegative and every equality representative has |Q_v|>=3. Its minimum representatives having |Q_v|>3 contain strictly more than 3(p-1) interior factors in H, and their socle coefficients vanish. The remaining equality representatives have exactly p-1 marked slots. Their socle coefficients are the product of the selected marked quotient projections times the three-variable socle coefficient of their actual interior selection (coordinates chosen with H the first three coordinates).

## 2. Saturation and transfer

For each of the five shapes the following profile with d=0 is admissible and all equality representatives with |Q_v|=3 avoid every marked fiber:

    E              Q
    4,5,8,10       6,9,15
    4,5,8,14       6,9,15
    4,5,6,8        7,9,14
    4,5,8,12       6,7,10
    4,5,8,9        6,7,10

This means the interior socle sum is fixed while the marked selection of m_i positions from each active fiber is arbitrary. Since their product times that sum is 1/2, every actual marked projection in an active fiber is nonzero (each position is selectable). Exchanging one position between two m_i-subsets proves all projections in that fiber equal a constant t_i!=0. An inactive fiber has one projection t_i, possibly zero. Let A=product over active i of t_i^(m_i), nonzero.

For a fixed actual interior selection I with extras Q, write I_v for its complement flip and C_v=2 A tau_H(I_v) when |Q_v|=3. If the d=0 profile at Q_v is admissible and has unique equality representative of size 3 in its interior extras (word zero), its coefficient identity gives C_v=1. It is legitimate to start this profile at the actual selection I_v: unmarked base multiplicities are the same and any selection of the specified size is permitted.

Now take a profile d with one -1 at an active j and one +1 elsewhere. For each contributing equality representative suppose the shifted vector has -1 still at j and +1 at i_v; suppose also its corresponding d=0 profile has C_v=1 as above. The full identity becomes

    1 = sum_v C_v t_(i_v)/t_j,

hence t_j=sum_v t_(i_v). Only the active scalar t_j was divided out. In particular these equations hold even for zero singleton projections.

The complete finite certificate is [QuadExterior103.lean](../sims/QuadExterior103.lean). Each Row lists E,Q,d, deficit index j (zero based), and the list of i_v in increasing v order. The check computes all 16 gaps, rejects equality representatives with |Q_v|<3, checks the exact marked shift for every contributing word, and checks its unique-contributor d=0 baseline. These are literal binary calculations independent of p and m. The resulting equations are:

| E shape | if x active | if y active | if z active | if w active |
|---|---|---|---|---|
| skew 2+2 | x=y+w=y+z | y=x+z=x+w | z=y+w=x+w | w=x+z=y+z |
| bad 2+1+1 | x=y+z+w=z+w=y+w=y+z | y=x+z+w=z+w=x+w=x+z | z=x+y=x+y+w | w=x+y=x+y+z |
| 3+1 | x=w=y+z+w | y=w=x+z+w | z=w=x+y+w | w=x+y+z=y+z=x+z=x+y |
| good 2+1+1 | x=z+w=y | y=z+w | z=y | w=y |
| aligned 2+2 | x=y+z+w | y=x+z+w | z=x+y+w | w=x+y+z |

For 3+1 there are also three product identities. With Q=(9,10,11), set d=-1 on any two active row marks and +1 on the other row mark and singleton-row mark. Both this and d=0 are admissible and have the unique contributing equality word 0. Comparing the two identities gives t_i t_j=t_k w. The product checks explicitly verify all three choices, so no additional symmetry is assumed.

## 3. Exclusions and residuals

There is at least one active fiber. If exactly one is active, its mass is p-1 and it has constant nonzero projection by saturation. [A118 large-fiber averaging theorem](large-fiber-averaging-agent118.md), frozen blob eeceff47871170cd5827c1443d8e0c26142f9219, forbids this for m<=2p-5; indeed p-1<=2p-5 for p>=5. Thus at least two are active.

We also use [A131 interior Fourier/slice theorem](exterior-boolean-slice-agent131.md), frozen blob de2b3af02406da1c4e376f33028a50aeb059455d: any three marked types with at least two active must have mass at least p if all unmarked labels lie in a hyperplane. Therefore if the two active types are the only genuinely exterior types at mass p-1, we can mark them plus either inactive type and contradict A131. No nonzero assumption on the additional marked singleton is needed in this theorem.

Skew 2+2: if each row has an active type, the first-row equations imply z=w, and second-row equations imply x=y. The equation for an active first-row type then forces z=w=0, contrary to activity in the second row. If both active types are in just one row, their equations force both singleton projections in the other row to be zero: e.g. x=y+z=y+w, y=x+z=x+w give 2z=0 and z=w. A131 excludes the remaining two-fiber support.

Bad 2+1+1: if x is active, subtracting its three pair-sum expressions from x=y+z+w gives y=z=w=0, then x=0, contradiction. The same applies to y. Hence the only possible two active marks would be z,w. But z=x+y=x+y+w gives w=0. Impossible.

3+1: if w is active, subtract the pair-sum equations from w=x+y+z to force x=y=z=0, contradiction. At least two row marks are active; each equals w!=0. If all three are active, x=y=z=w and x=y+z+w gives 2w=0. Otherwise call the active pair x,y (or use the corresponding one of the three product identities). Then x=y=w and y+z=0. The product identity xy=zw gives w^2=-w^2, contradiction.

Aligned 2+2: every active projection satisfies 2t_i=x+y+z+w. With at least two active, they share a nonzero t and the sum of all four projections is 2t. Four active would give 4t=2t. With three active the other projection is -t; with two active the remaining projections are opposites. These are necessary patterns only.

Good 2+1+1: always the total projected sum is sum_i (2m_i+1)t_i=0. If x is active, x=y=z+w!=0. Any other active projection equals x: y trivially; z or w by their equations. At most one of z,w can be active, since both would imply x=2x. Then the active weighted pair contribution is 2(p-1)x=-2x and the sum of the four projections is 3x, giving total x!=0. If x is inactive and y active, at least one of z,w is active; not both, since then y=z+w=2y. Thus the active projections are y and exactly one of z,w, both equal y, and the other singleton z or w has projection zero. The total projected sum is x, so x=0. A131 excludes this genuinely two-fiber support. Finally if x,y inactive, z,w active, their equations give z=w=y=t!=0 and total projected sum x+t=0. This is precisely the residual in the statement.

## 4. A compression obstruction that does not close the residuals

For aligned two-active residuals, the 2p positions with projection t split into two p-blocks, each quotient-zero. Their binary sums are the two active types a,b in some order: p is odd and the total multiplicity of each is odd. The opposite-projection singleton pair supplies a third block of binary type a xor b. For the good residual the third type is 4 xor 5=1, with a=8,b=12. For aligned three-active, take the -t singleton with one position of an active type, and split the remaining 2p positions into p-blocks with binary sums b,c equal to the other two active types. This split exists: their counts are odd and the first active count now even, so the possible odd sizes with parity (even,odd,even) form a complete odd interval from 1 through 2p-1. The first paired block has binary sum b xor c.

Compressing all three quotient-zero blocks gives an atom over F2^4 x H: any proper nonempty zero-sum subcollection would lift to one in the original. In the 11-bit reduced profile (eight unmarked base extras followed by the three block positions), the checked compression witnesses have distance at least four from every binary rowword. This is useful structural information but NOT a contradiction: the minimum actual weight is 3p-6+4=3p-2, which is **odd**. The full-atom empty/full Fourier coefficient therefore vanishes at this character. The certificate intentionally includes this negative observation to prevent a false degree-only closure; the two residual shapes require a different argument. A proper subcollection with three quotient-zero blocks would avoid this parity issue, but the displayed partitions exhaust the marked positions.

## 5. Verification scope

Lean 4.36.0-rc2 accepted four kernel-decided theorems (no native_decide), covering 39 transfer rows, five saturation baselines, three product profiles, seven compression distance witnesses. Axiom reports: transfer/baseline/product [propext, Classical.choice, Quot.sound], compression [propext]. Run lean sims/QuadExterior103.lean from the dossier. No label census, no unproved finite-prime extrapolation. The actual-position coefficient identity, A118/A131 exclusions, and field algebra above remain analytic. The new conclusions concern a uniform conditional family-B branch; neither D(C10^4) nor any additional original problem is claimed solved.
