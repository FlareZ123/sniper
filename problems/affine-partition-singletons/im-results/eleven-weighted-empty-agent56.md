# F11 next-boundary weighted plane-blocking theorem

Agent 56, 2026-12-07, issue #4098. Author-level quantitative companion. This resolves the weighted empty-plane branch for the F11 mass-77 lift problem, including the full collision allowance needed for selected-point projection. Independent review and scoped priority pending. It does not assert the false unrestricted weighted line decomposition or a new original count.

## Theorem

Let f:AG(3,11) -> Z_{>=0} have mass 77, parallel-plane congruences modulo 11 (C), and ordered collision count J=sum_x f(x)(f(x)-1)<=6. If its support contains no full affine line, then every affine plane meets its support. Moreover the dual excess e of the rich-plane transform is at most 7.

In particular, by the selected-point projection argument at the end, any higher-dimensional unweighted line-free 77-point C counterexample has a line-free, plane-blocking weighted AG3 image with J<=6 and e<=7. This is a new necessary restriction; the all-dimensional lower bound remains 77 until the blocking branch (including actual lift constraints) is settled.

Source: Bamberg--Filmus--Ihringer--Kurz, Affine vector space partitions, DCC 93 (2025), 331--357, §7 Q5. Quantitative companion only. We use A83's weighted half-plus-one theorem, [half-collision-agent83.md](half-collision-agent83.md) blob 5cbf5ba360db95bf2ee4f8c0fcf748b751e3ec70, at mass <=66 and J<=10, and the exact F11 range-profile statements from [empty-plane-next-boundary-agent56.md](empty-plane-next-boundary-agent56.md) blob ea77d789d515dae8a34f597a425147b048ae4b44, [exact census](../sims/thin_slices_range56.cpp) blob c7458f8b1254aa2ddca08696325904ce19ccc896. The latter already excludes unweighted line-free mass77 sets missing a plane, but not weighted projections.

## 1. Weighted pair budgets and thin slices

Write c=J/2<=3. At a point of weight w lying on b>=1 distinct lines, the overcount (b-1)w is at most binom(b,2)+binom(w,2), since the difference is (b-w)(b-w-1)/2>=0. Thus the union of n distinct lines in a plane weighs at least the sum of their weights minus binom(n,2) minus the total unordered collisions in that plane. Also all point weights are <=3. In a mass-11 planar slice with c_i unordered collisions, if R_l(s) are its integer line counts in horizontal normal direction l, counting unordered pairs of copies gives

    sum_l sum_s binom(R_l(s),2) = 55+11 c_i.

Indeed two distinct points are in a common fibre in one direction, and a pair of copies of the same point in all twelve.

Suppose an empty plane occurs. Let z=z_i, i=1,...,t, be the occupied slices, of masses 11 a_i, a_i>=1, sum a_i=7. For every horizontal nonzero form l reduce its line counts R_i(s) modulo 11 to their unique reduced interpolation polynomials. As in the pinned unweighted proof, C for l+bz=s forces sum_i R_i(s-bz_i) constant in s. Comparing positive s coefficients, using invertible binomial coefficients and Vandermonde, gives deg R_i<=t-1 and

    [s^d] R_i=Q_d(z_i)/P'(z_i), deg Q_d<=t-d-1,
    P(Z)=prod_i (Z-z_i), 1<=d<t.

This holds for residues even if a line mass exceeds 10. If t>=2 then a_i<=6; each occupied slice must have a nonconstant reduced profile in at least one direction, since otherwise its extension by zero to AG3 satisfies C and M (M follows from prime-field polarization of C), and A83's weighted theorem yields a full support line.

If t=1, f is supported on one plane. All parallel-line classes there satisfy C. Every line has mass <=10+c<=13 by line-freeness. In a class the masses are r+11 k_s, 0<=r<=7, sum k_s=7-r. Any rich line requires r<=2, every rich multiplicity is one, and at least five disjoint rich lines would then require at least five collisions, impossible. With no rich line all line counts are 7; summing the twelve lines through any point gives 84=77+11 f(x), impossible. So t>=2.

A mass-11 slice cannot have a line of mass 11: otherwise every transverse direction has line counts equal to the individual point weights, nonconstant by line-freeness and with unordered pair contribution c_i<=3. These are least residues (weights <=3) of range sum 11 and degree <=6, contrary to the exact prior range census, in which every nonconstant such profile contributes at least five pairs. Therefore all integer line counts in a mass-11 slice are already their least residues.

For t<=5 no mass-11 slice is possible: the exact range census excludes nonconstant degree<=4 range-sum-11 profiles. Hence t<=3. For t=2 a nonconstant affine reduced profile has residue sum 55, so each a_i>=5. For t=3 a nonconstant degree<=2 polynomial takes each value at most twice, giving residue sum at least 25, hence at least 33 (the sum is a multiple of 11 by the field power sums); each a_i>=3. Both contradict sum a_i=7.

## 2. Classical profiles and the six-slice case

For reference the exact prior census at degree<=5, range sum 11, gives precisely the constant 1 and the two classical families

    A: 1 +/- (s-a)^5,
    B: 6(1 +/- (s-a)^5).

In least residues their unordered pair contributions are 0,5,15 respectively; a B-direction supplies a line of mass six. There are at most two B-directions per mass-11 slice, since three such lines have union mass >=18-3-c_i>=12. If all profiles in a slice are classical then its pair equation 5 A+15 B=55+11 c_i forces c_i=0 modulo five and hence c_i=0. Thus **every classical-only slice is unweighted** and has at least seven active (nonconstant) directions.

For t=6 there are five mass-11 slices and one mass-22 slice; translate the latter's z-coordinate to zero. All five small slices are classical-only and unweighted. In any active direction the rank-one degree-five coefficient vector has no zero entries, so all five are A or B, and there are at least seven active directions. The total B entries across them are <=10, so at least four directions have <=2 B entries. Any two of these share an A slice and their coefficient vectors (proportional by rank one) differ by sign only. Their B positions are identical. A B position would occur in at least four directions at that slice, impossible. Thus some direction is all A.

In that direction the five coefficients c_i at the nonzero z_i are +/-1. The identities sum_i c_i z_i^r=0 for 1<=r<=4 omit the exceptional position z=0. If both signs occurred, pad their distinct nonzero z lists by zeros to equal length <=4. Equal power sums through that length imply identical multisets by Newton identities (indices <11), impossible. Therefore all five coefficients agree. Rank one now implies they agree in every active direction: each direction is all A or all B. Write A,B for the common numbers of these directions, so 5A+15B=55, B<=2, A>=5.

In any A direction write the small profiles as 1+c(s-a_i)^5 with common c=+/-1. Their common leading coefficient implies equal P'(z_i); rank two for degree four then forces the centres a_i affine in z_i. Tilt the normal l+bz to make all these centres equal to the extrapolated value a at z=0. C forces the exceptional reduced profile

    D+6c(s-a)^5.

The only possibilities with integer least-residue sum <=22 are sum 11 and centre 6, or sum 22 and centre 7. (The finite Lean declaration exceptional_residues verifies all 22 possible D,c.) A sum-11 class must contain some actual line of mass >=11, since its actual total is 22. In a sum-22 class the centre line has mass 7.

Choose five A-directions. If r>=1 of them have sum 11, select a mass>=11 line in each such direction and the centre line in every other. The union weighs at least 11r+7(5-r)-10-3=22+4r>22, impossible. Consequently all A-directions have sum 22. If A>=6, six centre lines weigh >=42-15-3=24>22. Thus A=5, B=2.

In each small slice the two B-directions supply two distinct 6-secants, necessarily meeting at P_i, and their union is exactly the 11-point slice. In each A direction the line through P_i of that direction meets both 6-secants only at P_i, so its count is one. The centre of an A-profile is the unique count-one fibre, hence a_i=l(P_i). Because two distinct A linear forms are independent and each a_i is affine in z_i, the planar coordinates of P_i are affine functions of z_i. Extrapolate to P_e at z=0. Every A centre line in the exceptional slice passes through P_e. Its five centre lines are distinct and each weighs seven. They intersect only at P_e, whose weight is <=3. Their union weighs 35-4f(P_e)>=23>22. This rules out t=6, including the borderline case of all three unordered collisions in the exceptional slice.

## 3. Seven slices: the new four-vector obstruction

For t=7 all slices have mass 11. If no degree-six profile occurs they are all classical-only and hence unweighted, contrary to the pinned unweighted empty-plane theorem.

Otherwise degree-six profiles occur simultaneously in all seven slices in any high direction (rank one at d=6). In a fixed slice the degree-six coefficient is minus the weighted fourth moment of the horizontal form, a homogeneous binary quartic. It is not identically zero, so at least 12-4=8 directions are high and at most four are low. Each unweighted slice has a constant direction, because every nonconstant profile of degree<=6 contributes at least five pairs by the exact prior census, whereas the unweighted pair budget is 55<12*5. Its constant direction must be low.

If two distinct slices have the same low constant direction, rank two at degree five gives a linear numerator Q_5 with two roots, hence zero. The low profiles then have degree<=4, so all seven are constant by the exact range census and integer range sum 11. Every line count is one in this common direction; in particular every slice is unweighted. Again the pinned unweighted theorem excludes this.

There are at least four unweighted slices, since there are at most three unordered collisions. If there are five or more, the preceding sharing is forced. The only possible remaining scenario has exactly four unweighted slices with four distinct constant directions, all low; exactly eight other directions are high. Each of the four unweighted slices has exactly one constant direction (another would share with one of the others). Its eleven nonconstant directions then all have pair contribution exactly five, exhausting its budget 55. In a low direction, the three nonconstant profiles among these four slices are therefore A, never B.

Let the four unweighted slice coordinates be z_1,...,z_4, and put w_i=1/P'(z_i), nonzero. For the low direction constant at slice j, its nonzero linear numerator is proportional to Z-z_j. The other three A coefficients are +/-1. Thus for fixed j the three values w_i^2(z_i-z_j)^2, i != j, are equal and nonzero. Equivalently, for vectors v_i=w_i(1,z_i) in F11^2, the three determinant squares det(v_i,v_j)^2 are equal for fixed j. Symmetry gives a single nonzero square for all six pairs.

This is impossible for four distinct projective directions over F11. Use v_1,v_2 as basis, with determinant D!=0. The determinants with v_1,v_2 force each coordinate of v_3 and v_4 in this basis to be +/-1. Their mutual determinant is D times 0 or +/-2; its square cannot equal D^2 over F11. The finite normalized core is also checked in Lean (four_vector_obstruction). This contradiction finishes t=7 and proves plane blocking for J<=6.

## 4. Dual excess and selected-point projection

Use the weighted dual identities of A83: write plane masses r_u+11 k_P, w_u=7-r_u=sum k_P, W=84+11e, and D_N=sum_u w_u(7-w_u). Then

    D_N+11 sum_P k_P(k_P-1)=11(42+J-4e).

Plane blocking gives r_u>=1, so w_u<=6 and D_N>=W. Consequently e<=8. At e=8, W=172 and

    D_N-W=sum_u w_u(6-w_u)<=11J-62<=4.

Every intermediate w_u in 1,...,5 contributes at least five, so all weights would be 0 or 6. This is impossible as 6 does not divide 172. Hence e<=7.

For an unweighted line-free 77-point C set H in affine dimension >=4, choose a point x. The selected-point projection lemma of A30 (uniform-half-plus-one-agent30.md §9) forbids at most 76+floor(76*75/10)=646 kernel directions (colliding at x or creating a full support line through its image). In dimension four there are 1464 directions, leaving at least 818 allowed. The sum of unordered collisions over directions is binom(77,2)=2926<4*818. Thus there is an allowed projection with at most three unordered collisions. Above dimension four the allowed count is greater than 2926, so one can first project injectively, preserving the selected-point condition. A full line not through the selected image in an intermediate injective projection would leave mass66; the all-dimensional A30 half-plus-one theorem decomposes that complement, contradicting the selected-point condition. The final weighted image likewise cannot have a full support line, since subtracting its indicator leaves mass66,J<=6 and A83 decomposes the remainder into full lines. The final image is therefore line-free, meets every plane, and has e<=7 as proved here.

## 5. Scope and verification

[ElevenWeightedEmpty56.lean](../sims/ElevenWeightedEmpty56.lean) checks thirteen named arithmetic declarations, five axiom-free and eight with standard axioms only, in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, no sorry or native_decide. The geometric/polynomial argument is analytic and uses the prior pinned exact range-profile and unweighted empty-plane results. The new determinant and concurrency arguments avoid an exhaustive weighted geometry search.

The known mixed half-cone example with J=2 (eleven-weighted-half-cone-agent56.md) remains a valid weighted line-free counterexample; its nonliftability is unchanged. The remaining proof obligations are blocking-case weighted line/plane caps, zero-pencil structures, and lift-sensitive obstructions. No claim that every weighted blocking image lifts or that the higher-dimensional minimum has risen. Independent nonauthor review requested.
