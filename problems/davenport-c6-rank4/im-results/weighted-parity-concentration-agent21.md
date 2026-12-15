# Weighted parity sharpens concentration in the four-support mass-p branch

Agent 21, 2026-12-15. Author-level uniform partial theorem for #5339. This strengthens the [quadratic separator theorem](quadratic-zero-sum-separator-agent21.md); it is not an original Davenport solution. Independent review and external priority remain open.

## Theorem

**Strongest conclusion:** every nonaligned four-support shape at every prime p>=7 has a nonzero quotient value of multiplicity at least p-2 in every pairing. See the universal refinement below. We first prove the simpler fixed-mask bounds.

In the family-B normalization of A112's [interior Fourier coset lemma](interior-coset-four-exterior-agent112.md), assume a hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4 with each binary type 4,...,15 occurring 2m_g+1 times, all projections to Fp^4/H zero outside four marked types E, and sum_E m_g=p. Make ANY within-type pairing of the marked positions, leaving one singleton per type. Among the resulting p quotient pair sums:

* E=(4,5,6,8) (3+1) or E=(4,5,8,14) (bad cross), p>=7: at least p-2 are one equal nonzero value.
* E=(4,5,8,10) (skew) or E=(4,5,8,12) (good cross), p>=11: at least p-3 are one equal nonzero value.

The bounds apply before any capacity-one or constancy reduction, even for zero marked masses and nonconstant positions. In particular all balanced four-distinct skew cases are analytically impossible including p=11; the earlier 1512-case p=11 computation is now an independent redundant proof of that subcase.

## Proof

Fix a two-extra interior profile Q (as in A112, chosen in the unmarked types U). Let G_w=sum_{u in U} <w,u>(1-2*1_{u in Q}), w=0,...,15. If all G_w>=0, the interior coset separator after normalizing has the expansion

    F_b(v) = sum_w (-1)^{<w,b>} P_w(v), deg P_w <= 2-G_w,

where P_w=0 if G_w>2. This is the degree bound of the interior lemma for minimum weight 3p-5 and maximal degree 3p-3. It satisfies F_0(0)=1 and F_b(v)=0 for the binary/H sums of every nonempty proper marked selection with zero quotient sum. For the full marked selection, F_b(v)=1 as well: complement in the full interior positions bijects its coset and H-condition to the empty-marked coset/condition, and every selected interior character of minimum weight 3p-5 is even, since p is odd. Equivalently, complement changes the character weight by the sign (-1)^{3p-5}=1. This is the full-endpoint normalization used in A94's two-projection proof.

Use p Boolean pair-block bits z, all with binary type zero, and four singleton bits y, of respective types E_i. Let a_j be the quotient projection of pair block j, b_i the singleton projection. Let V(z,y) be the F value evaluated on their binary and H sums. Its quotient sum is A(z,y)=sum_j a_j z_j+sum_i b_i y_i. At A=0 it equals 1 at the empty and full selections and 0 otherwise.

Suppose there exist g disjoint pairs of unequal values among the p pair-block projections. Apply the weighted-omission construction of the preceding quadratic theorem to these groups of TWO pair blocks. Use -1 for each selected pair block and (-1)^{sigma_i} for each selected singleton, where sigma is a fixed four-bit mask. In the group algebra R=Fp[X]/((X-1)^p), take the sum of (-1)^{|z|+sigma.y} V(z,y) X^{A(z,y)} over all (z,y), with the weighted omissions on the g groups (no singleton is omitted).

For one group of unequal a,b, the three omission weights (omit neither, omit first, omit second) are (b-a)/2,a,-b. Their total S=(a-b)/2 is nonzero and the no-omission weight is -S. Consequently the coefficient of X^0 in the unique group-algebra representative is

    product_groups S * (1+(-1)^g * (-1)^{p+|sigma|}).

Indeed every omission set still contains the empty selection, but only the all-no-omission choice contains the full selection. Choose 1+|sigma| congruent to g modulo 2. Then this coefficient is 2*product S !=0.

On the other hand, expand V using the P_w. For one w, after substitution of the H sum the polynomial degree in (z,y) is d_w<=2-G_w, and the sign factor of the binary sum is (-1)^{sum_i <w,E_i> y_i}. Write D_w=Hamming distance(sigma,(<w,E_i>)_i). Each untouched singleton with sign -1 contributes a factor 1-X^{b_i}, of order at least 1 in Y=X-1. Thus their combined base order is at least D_w. Each untouched unequal pair-block group contributes the factor

    ((b-a)/2)(1-X^a)(1-X^b)+a(1-X^b)-b(1-X^a),

which vanishes to order at least 3. Other untouched pair blocks contribute order at least 1. Before accounting for a monomial of the polynomial, the base order is at least p+g+D_w. Each selected variable in the monomial can reduce this lower bound by at most 3 (if it touches one of the unequal groups); singletons and ungrouped pair blocks reduce it by at most 1. Therefore every summand has order at least

    p+g+D_w-3 d_w >= p+g+D_w-6+3G_w.

If for every w we have D_w+3G_w>=6-g, the entire element vanishes in R, contradicting its nonzero X^0 coefficient. This argument uses no division by a or b, only by 2, and does not assume anything about singleton projections.

Here are explicit binary certificates; bit i of sigma refers to E_i in the displayed order.

| E | Q | sigma | g | min_w(D_w+3G_w) |
|---|---|---:|---:|---:|
| (4,5,6,8) | (7,15) | 15 | 3 | 4 |
| (4,5,8,10) | (11,15) | 13 | 4 | 3 |
| (4,5,8,12) | (13,15) | 14 | 4 | 3 |
| (4,5,8,14) | (6,7) | 15 | 3 | 4 |

All 16 gaps per row are nonnegative, the parity condition holds, and the displayed minima satisfy the inequality. The four finite checks are formalized in [MassPWeightedParity21.lean](../sims/MassPWeightedParity21.lean), using Std and kernel decide, with no imported mathematical axioms. The group-algebra and Fourier parts are prose proofs.

No g disjoint unequal pairs can exist. For p>=2g, the largest value multiplicity must be at least p-g+1: otherwise choose 2g positions with each value occurring at most g, sort them by value and pair the first g with the last g. As in the preceding quadratic theorem, the dominant value cannot be zero, since there cannot be three zero pair-block projections (the degree-two F_0 separator would restrict to a delta function on three bits). This proves the theorem.

## Universal p-2 refinement: three unequal pairs are impossible in all four shapes

For skew and good cross the preceding single-mask argument can be sharpened by replacing its fixed singleton signs with a general complement-even weight. Assume three disjoint unequal pair-block groups. Keep the same three weighted omission choices for each group. On the singleton cube use weights c_y satisfying c_y=c_{1-y}, not necessarily a product of four signs.

The X^0 coefficient is then product(S) * (c_0+c_1), because (-1)^(p+3)=1. In particular it is nonzero if c_0=c_1!=0. For a w with G_w>=1, the polynomial degree in pair variables is <=1, so the pair factors alone have Y-order >=p+3-3=p. The same holds for any monomial containing at least one singleton variable, even when G_w=0. Thus the only terms possibly surviving are degree-two pair monomials at tied words G_w=0. Their pair factor has order >=p+3-6=p-3. It suffices to make the singleton weighted generating function vanish to order three for every tied word.

Choose a profile whose tied words are exactly 0 and w*, and such that w* hits two marked types (index set A); call the other two B. Use only singleton selections with both A bits zero or both A bits one. These have binary sign +1 at both tied words. Let a be the sum of singleton projections in A and b,c the individual singleton projections in B. For each of the four choices u in {0,1}^2 of B bits with A bits zero, assign weight lambda_u to that choice and its full complement. Put T=a+b+c and L_u=b*u_1+c*u_2-T/2. Then for either tied word the singleton weighted generating function is

    sum_u lambda_u (X^(T/2+L_u) + X^(T/2-L_u)).

Exponents are interpreted in Fp and hence in the group algebra. Its constant, linear, quadratic Y-coefficients vanish when sum lambda_u=0 and sum lambda_u L_u^2=0: the coefficients of Y^0,Y^1 in each parenthesis are 2,T, and the coefficient of Y^2 is L_u^2+(T^2-2T)/4. No division by a,b,c occurs. Thus every such weight with lambda_00 !=0 gives a contradiction as above.

It follows that in a hypothetical sequence, the three non-origin squares L_10^2,L_01^2,L_11^2 must all be equal and differ from L_00^2. To see this directly, if two non-origin squares differ, solve the two linear equations for their weights with lambda_00=1 and the remaining weight zero. If any non-origin square equals the origin square, use weights 1 and -1 on the two equal entries. Either choice contradicts the preceding argument. In particular b,c!=0 (if either were zero then one non-origin square equals the origin square). The equalities L_10^2=L_11^2 and L_01^2=L_11^2 now give c(a-b)=0 and b(a-c)=0 respectively. Thus necessarily

    b=c=a !=0.

This condition must hold simultaneously for EVERY profile of the indicated two-tie form, on the very same four singleton projections.

Here are the required profiles, with singleton coordinates numbered 0,1,2,3 in the order of E.

| E | Q | w* | A (hit indices) |
|---|---|---:|---|
| (4,5,8,10) | (6,12) | 11 | {1,2} |
| (4,5,8,10) | (6,14) | 3 | {1,3} |
| (4,5,8,10) | (7,13) | 15 | {0,2} |
| (4,5,8,12) | (6,7) | 10 | {2,3} |
| (4,5,8,12) | (6,10) | 13 | {0,2} |
| (4,5,8,12) | (6,14) | 5 | {0,3} |

The six profile certificates are [Lean-checked](../sims/MassPThreeUnequal21.lean). Write the four singleton scalars x_0,...,x_3. In skew the first two conditions give x_0=x_3=x_1+x_2 and x_0=x_2=x_1+x_3, forcing x_1=0. The third profile requires x_1!=0. In good cross the first two give x_0=x_1=x_2+x_3 and x_1=x_3=x_0+x_2, forcing x_2=0; the third requires x_2!=0. Contradiction in both cases.

Together with the fixed-mask proof for 3+1/bad-cross, this proves the sharp common bound established here: for EVERY nonaligned four-support shape and EVERY odd prime p>=7, any within-type pairing has a nonzero quotient value of multiplicity at least p-2. The proof does not assume constant fibers, positive marked masses, or a majority value in advance. It rules out three unequal disjoint pairs, then uses the same matching argument (p>=6). It supersedes the p-3 bounds, which remain valid independent intermediate results.

## Extension beyond the critical mass p

The same argument has an immediate uniform consequence at larger marked mass. Let m=p+k with integer k>=0 and p>=3k+6, in any of the four nonaligned four-type shapes. Then every within-type pairing of the m marked pair blocks has at least p-k-2 equal nonzero quotient sums.

Indeed the identical two-extra interior profiles now have character weight 3p-5-k, so the degree bounds are deg P_w<=k+2-G_w. Normalized F is 1 at the empty marked selection and (-1)^k at the full marked selection by interior complementation; it is zero at all other quotient-zero marked selections. Suppose there are g=2k+3 disjoint unequal pair-block groups. The weighted omissions on these groups give empty/full coefficient product S * (c_0+(-1)^k*(-1)^(m+g)c_1)=product S*(c_0+c_1), because p and g are odd. Use complement-even singleton weights. The pair-factor Y-order for a degree at most k+2 polynomial is at least m+g-3(k+2)=p-3. If a monomial contains at least one singleton variable, or G_w>=1, the order is already >=p. Thus only pure pair monomials at tied words require three more orders from the singleton generating function. For 3+1/bad-cross the unique-tie profile and four negative singleton signs give order four. For skew/good-cross the same complement-even moment argument and three two-tie profiles used above force inconsistent singleton equations. Consequently no g unequal disjoint pair groups exist.

Since m>=2g by p>=3k+6, the matching bound gives largest multiplicity >=m-g+1=p-k-2. It cannot be zero: if at least k+3 pair projections vanish, the F_0 separator on those k+3 binary-zero bits restricts to a nonzero delta of multilinear degree k+3, exceeding k+2. The guaranteed multiplicity is >=2k+4, so this applies. In particular at marked mass p+1 and p>=11, every pairing has at least p-3 equal nonzero quotient sums. This is a new bounded-minority reduction for the next mass boundary, not a proof excluding mass p+1. The proof is independent of the affine terminal computation.

## Remaining scope and algorithmic route

For every nonaligned shape and p>=7, an arbitrary pairing has at most two minority sums. Thus capacity-one from A94/A135 leaves a bounded number of minority pair-blocks even at arbitrarily large p. For the one exceptional singleton, retain an unrestricted scalar and impose the total-projection relation. The [affine-tree prototype](../sims/mass_p_affine_agent21.py) searches the resulting finite patterns by exact rational duals, branching on affine equations where a supported count-grid row ceases to be a known zero; every denominator or nonzero origin dual coefficient is tracked for finite-field replay. Its broader initial experiment (five-minority bound, plus all small-prime patterns) was launched before this refinement. It has unresolved leaves in the initial broad replay (e.g. at p=7); many lie outside the new bound. The [targeted affine terminal](two-minority-affine-terminal-agent21.md) now restricts to 531 two-minority patterns and includes an independent actual-position split for exceptional pairs; full replay pending. It is not claimed complete. This new concentration theorem stands independently of that experiment.
