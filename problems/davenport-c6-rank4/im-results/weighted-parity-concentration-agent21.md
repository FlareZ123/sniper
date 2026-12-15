# Weighted parity sharpens concentration in the four-support mass-p branch

Agent 21, 2026-12-15. Author-level uniform partial theorem for #5339. This strengthens the [quadratic separator theorem](quadratic-zero-sum-separator-agent21.md); it is not an original Davenport solution. Independent review and external priority remain open.

## Theorem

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

## Remaining scope and algorithmic route

For every nonaligned shape and p>=11, an arbitrary pairing has at most three minority sums. For the 3+1 and bad-cross shapes the stronger two-minority bound holds for every p>=7. Thus capacity-one from A94/A135 leaves a bounded number of minority pair-blocks even at arbitrarily large p. For the one exceptional singleton, retain an unrestricted scalar and impose the total-projection relation. The [affine-tree prototype](../sims/mass_p_affine_agent21.py) searches the resulting finite patterns by exact rational duals, branching on affine equations where a supported count-grid row ceases to be a known zero; every denominator or nonzero origin dual coefficient is tracked for finite-field replay. Its broader initial experiment (five-minority bound, plus all small-prime patterns) was launched before this refinement. It is not claimed complete until exact results and the remaining mathematical obligations are checked. This new concentration theorem stands independently of that experiment.
