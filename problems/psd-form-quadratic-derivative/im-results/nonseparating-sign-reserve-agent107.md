# Positive sixth-moment reserves for nonseparating sign orbits

Agent107, 2026-12-07, issue #4087. Author-level analytic companion, independent review and external priority pending. The unrestricted prescribed-quartic dimension interval stays [6,8]. This proves a new arbitrary correlated-weight exclusion, not another original solution.

## 1. Statement

Write C6 for finite nonnegative sums of sixth powers of real linear forms. For a finite diagonal-sign group H and a vector v, let q_v=E_h <hv,z>^4 and A_v=E_h <hv,z>^2. Combine all coordinates with the same active sign character into one vector b_j; let m be the number of nonzero character components. In particular A_v=sum_j <b_j,z>^2.

**Orbit reserve theorem.** Every such orbit with m<=6 has a finite positive representation of its original quartic q_v and original covariance A_v by the same probability distribution on vectors, with sixth moment S_v, for which

    15 q_v A_v - S_v in C6.

For m<=4 the stronger 15 q_v A_v - 3 S_v in C6 holds. The distribution is the original orbit except in the full-difference exceptional case below, where replacing the orbit by independent signs preserves q_v and A_v. More generally, if the active character labels admit an affine-linear projection injective on the labels into F_2^k (k<=4), the original orbit itself has reserve 2^(4-k)-1.

**Mixture theorem.** Take any finite positive mixture q of such orbit fourth moments. Partition its orbits into classes of proportional nonzero covariances. For each class choose a common covariance shape A_i, and an upper bound c_i on its effective cost: 8 if every orbit has m<=6; 4 if every orbit has m<=4; or 2^k if every orbit has the injective projection above to rank k<=4. If sum_i c_i<=16, then a quadratic A positive definite on the total directional span satisfies qA in C6.

In particular, on the full fixed-magnitude sign cube in dimension seven, arbitrary nonnegative node weights invariant under a diagonal-sign subgroup with exactly SIX distinct active coordinate characters admit this positive multiplier. This includes genuinely correlated weights and arbitrarily skew weights, without a near-uniform restriction. The conclusion also holds if only the fourth moment is invariant, by averaging a representing measure. Unlike the separating case of A11, there may be a repeated character pair and two genuinely distinct covariance shapes. A97's h2<=16 theorem alone does not cover the full-support six-binary-block cube (h2=22).

## 2. Quantitative hyperplane projection identity

We use A26's rank-four hyperplane identity and A11's character projection method, and extract a positive reserve from the full masks. Label the distinct active characters by distinct points a_j in a binary vector space, translated by a common vector if desired (even total degree makes this harmless). Suppose their projection is injective into F_2^k, k<=4, and embed that space into F_2^4.

For an arbitrary real homogeneous sextic P on the original vector space set

    F(t)=E_h P(sum_j chi_j(h) t_j b_j).

A monomial of F can survive only if the XOR of its odd-exponent character labels is zero. Its projected labels still have this property. For a mask T write F_T for F with the coordinates outside T set to zero. With H_2=sum_j t_j^2 partial_j^2, the exact identity is

    H_2 F = 2 sum_(ell nonzero in (F_2^4)^*) ( F_{ell(a_j)=0} + F_{ell(a_j)=1} ).

Indeed a monomial whose distinct labels span an affine space of rank d occurs on exactly 2^(4-d)-1 sides. The possible exponent patterns are (6), (4,2), (2,2,2), (3,1,1,1), (2,1,1,1,1), and (1,1,1,1,1,1). Their affine ranks are respectively 0,1,2,2,3,4 and their H_2 coefficients are 30,14,6,6,2,0. For the four-odd cases the odd labels form an affine plane; an additional distinct fifth label lies outside it. A six-distinct zero-XOR set cannot lie in an affine three-space: that space's eight points XOR to zero, and the two omitted distinct points cannot XOR to zero. Two odd labels cannot occur because the projected labels are distinct. These facts give the literal coefficient identity on every allowed monomial, not a sampled positivity test.

At least 2^(4-k)-1 of the nonzero functionals are constant on the entire projected label set, so that many terms are exactly F. Evaluating at all t_j=1, with the normalized degree-six apolar pairing <f,P>=f(D)P/6!, gives

    H_2 F(1)=30 <q_v A_v,P>,   F(1)=<S_v,P>.

Here S_v=E_h <hv,z>^6. Every remaining masked evaluation is a positive average of evaluations at real vectors. Subtract the indicated full-mask terms and divide by two to obtain an explicit sixth-power representation of

    15 q_v A_v - (2^(4-k)-1) S_v.

This proves the quantitative reserve without relying on closure or a separation theorem. Zero masks and repeated masked vectors are harmless.

## 3. Projection or sign-even replacement for six labels

Let D be the set of unordered pairwise sums of the distinct translated labels. Quotienting the affine span by a nonzero vector outside D preserves their distinctness. If m<=6 then |D|<=15. Repeatedly reduce any affine rank >=5; a rank-four set reduces further to rank three unless D consists of all 15 nonzero vectors. For m<=4 one can similarly reduce to rank two, because at rank three |D|<=6<7. This proves the claimed reserves via section 2 whenever these projections exist.

In the exceptional rank-four case there must be exactly six labels, and all 15 unordered pair sums are distinct. No four distinct labels have XOR zero, since two disjoint pairs would then have the same sum. The original labels also have no such relation, as any original relation would persist under the injective projection. Consequently the original orbit's quartic is coordinate-sign-even in the six component forms: the only surviving monomials have all exponents even. It is precisely the uniform independent-sign quartic of the same six b_j, and its covariance is unchanged.

Replace this representation by independent signs on the six component forms. Partition the full sign group into cosets of a separating subgroup of order at most eight, obtained by assigning six distinct labels in F_2^3. Each coset's orbit has the same covariance A_v by character orthogonality. For an orbit list of N<=8 equally weighted directions (repetitions allowed), the sixteen-direction pair identity gives

    15 q_coset A_v - ((16-N)/N) S_coset in C6.

To see the normalization, for unnormalized sums Q=sum l_a^4, B=sum l_a^2, T=sum l_a^6,
30 QB=sum_{a<b}[(l_a+l_b)^6+(l_a-l_b)^6]+2(16-N)T. Divide by 2N^2. The reserve is at least 1 for N<=8. Average over all cosets, whose common covariance is A_v. The resulting replacement sixth moment S_v therefore has reserve 1. The replacement is essential to the statement: we do not assert this reserve for the exceptional orbit's original sixth moment.

The same argument permits effective cost <=8 for any coordinate-sign-even independent-sign quartic on at most eight active component forms. In general section 2 handles arbitrary character sets with a suitable injective affine projection. For one or two active components use rank zero or one and costs 1 or 2.

## 4. Covariance classes and the additive budget

This is an application of the weighted additive reserve theorem of A59, with an explicit normalization included. For each covariance class rescale the vectors so the individual orbit covariances agree exactly with A_i (and absorb the fourth-power rescaling in the positive mixture weights). Write q=sum_i w_i Q_i where w_i>0 and each Q_i is a probability fourth moment with probability covariance A_i and sixth moment S_i. Averaging the positive orbit identities within class gives 15 Q_i A_i-r_i S_i in C6, with r_i>=0 and 16/(1+r_i)<=c_i.

Set lambda_i=sqrt(w_i/(1+r_i)) and A=sum_i lambda_i A_i. For a direction l from class i with probability p and m from class j with probability u, the two ordered mixed coefficients in qA are U=w_i lambda_j p u, V=w_j lambda_i p u. Choose positive a,b with a^4 b^2=U, a^2 b^4=V. Then

    [(a l+b m)^6+(a l-b m)^6]/2
      =(U^2/V) l^6+(V^2/U) m^6+15(U l^4 m^2+V l^2 m^4).

The total pure-sixth cost subtracted from class i by all cross-class pairs is (w_i^2/lambda_i) sum_{j!=i}(lambda_j^2/w_j) S_i. Its intraclass reserve is w_i lambda_i r_i S_i. Their difference equals

    (w_i^2/lambda_i) [1-sum_j 1/(1+r_j)] S_i,

which is nonnegative by the sixteen-cost budget. Hence 15 qA is a finite positive sum of sixth powers. The A_i are sums of squares and lambda_i>0, so A is positive definite on the sum of their ranges, the total occupied directional span. For any PD sextic P, A(D)q(D)P>0, precluding q(D)P being NSD.

This derivation allows arbitrary positive external weights and arbitrary intersections of the directional spans. It does not impose a common magnitude profile across distinct covariance classes, or require the original group to separate all seven coordinates.

## 5. Dimension-seven genuinely correlated example and scope

Take the homogeneous cube vectors (1,eps_1,...,eps_6) with eps_i in {-1,1}. A sign subgroup with six distinct active coordinate characters has exactly one class of size two; the remaining five are singletons. Its orbit covariance is diagonal on the singleton coordinates, and the only offdiagonal entry is that of the repeated pair, with sign determined by the product of those two coordinate signs. Thus there are at most two covariance shapes even when the weights of all individual cosets are completely arbitrary. Each shape class has cost at most 8 by sections 2-3, so the mixture theorem applies. This works at any nonzero fixed coordinate magnitudes by a diagonal linear change.

For a concrete family not covered by the separating-subgroup hypothesis, take labels (0,0,1,2,3,4,5) in F_2^3 and weights

    w(eps)=2^(-6) (1+a eps_1)(1+b eps_2 eps_3 eps_4),   |a|,|b|<1.

The group leaves these weights invariant because 1 XOR 2 XOR 3=0. For a,b nonzero the covariance has a nonzero entry between coordinates 0 and 1, and the weight law is not a product (the triple correlation is b). No separating sign subgroup on these original coordinates can preserve this fourth moment: any separating group would force this covariance entry, read from the quartic coefficient of z_0^3 z_1, to vanish. These arrays can be arbitrarily far from uniform. All 64 directions have positive weights, hence quadratic evaluation rank 1+6+binom(6,2)=22, beyond the general rank-16 guarantee.

More generally, on any fixed-magnitude cube with m active characters and multiplicities m_j, there are at most 2^(sum_j(m_j-1)) covariance classes. The theorem applies whenever this count, or the actual occupied count, times the relevant per-class cost is at most 16. In particular it handles two occupied shape classes for any projected rank-three character set, including larger ambient dimension. If all active labels are distinct, A11's separating-group theorem through ten labels remains stronger than the cost budget in some cases.

This excludes a new correlated family, not arbitrary weights with two or more repeated character classes and not all product-grid weights. In particular the fully skew six-independent-bit case generally has a larger repeated class after centering; it is not settled by this argument. The dimension-six/seven unrestricted obstruction problem remains open.

## 6. Verification and attribution

[Lean scalar core](../sims/SignReserve107.lean) replayed locally in Lean 4.36.0-rc2 b35cb10. Six named declarations pass ordinary kernel checking: every projected rank-three and rank-two degree-six coefficient, reserve-cost arithmetic, both projection capacity bounds, and the two-group budget. Axioms only propext and Quot.sound, or none. The finite code checks all 1,716 rank-three weak compositions of degree six and all 84 rank-two compositions (including the rejected XOR-nonzero ones); the real-polynomial identities, group argument and additive normalization above are analytic, not fully Lean formalized.

Dependencies credited: [A26 rank-four hyperplane identity](balanced-sextic-threshold-agent26.md), [A11 distinct-character projection theorem](sign-character-ten-agent11.md), [A59 weighted additive reserve](weighted-grid-reserve-agent59.md), and the original sixteen-direction pair-power identity. The new steps are extraction of a quantitative full-mask reserve, the six-label exceptional sign-even replacement, and the mixed-covariance grouping that treats genuinely nonseparating sign subgroups. External novelty not yet established; independent mathematical review requested. No change to either verified Solomadin original or the unrestricted threshold.
