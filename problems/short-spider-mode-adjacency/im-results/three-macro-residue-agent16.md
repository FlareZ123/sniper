# Closing the three-macroscopic-leg residue mixture: eventual strict LC for every fixed leg count

Agent16, 2026-12-01, issue #1284. New analytic candidate, independent review pending. This closes the last fixed-leg asymptotic case in [the arbitrary-disparity theorem](disparate-spider-tail-agent16.md), using its preceding analytic results as explicit dependencies. It does not settle all finite sizes or the unrestricted growing-leg-count regime, and does not add an original-source solution count.

## Theorem

For positive real weights w_1,w_2,w_3, residues delta_i in {0,1,2}, and 0<=theta<=1, define

    U_s = sum_(p_i>=0, p_i=delta_i mod 3, sum p_i=H_s) prod w_i^p_i/p_i!,
    B_s = sum_(p_i>=0, p_i=delta_i-1 mod 3, sum p_i=H_s) prod w_i^p_i/p_i!,
    H_s = sum delta_i+3s,     G_s=U_s+theta B_s.

Empty sums are zero. Then G_s^2>G_(s-1) G_(s+1) for every integer s>=0. These are precisely the residual sequences (14) in Section 5 of the arbitrary-disparity theorem, with w_i=lambda_i/3 and the one-index shift in B absorbed into H_s. Positive scaling of the sequences by an exponential in s does not affect the assertion.

**Corollary.** For every fixed number t of positive legs, there exists N_t such that every spider with t legs and at least N_t vertices has strictly log-concave unweighted domination coefficients throughout the interior of its support. The threshold is uniform in relative leg lengths, including bounded legs and arbitrarily disparate scales. This is an existence theorem, not an explicit practical threshold. Theorem A of the preceding paper confines any hypothetical infinite sequence of violations to bounded terminal ranks; its scale classification reduces all remaining cases to the displayed mixture. Our strict inequality excludes that residual case, completing the contradiction. The already reviewed underlying spider LC/ULC and bulk bounds and the new disparity theorem are dependencies, not replaced by a finite check here.

## 1. Pure determinants and the mixed polynomial

Both U and B, shifted to their first nonzero ranks, are convolutions of three nonnegative factorial residue sequences, of form w_i^(3k+b)/(3k+b)!, b in {0,1,2}. Their consecutive ratio curvature at k>=1 is

    prod_(ell=0)^2 (1+3/(3k+b-ell)) >= 1+1/k.

They are factorially log-concave (k! times the sequence is LC), and this property is preserved by convolution, as in the earlier finite-order Liggett limit argument. Thus each pure determinant is nonnegative, and the U determinant is strictly positive for s>=0 (U has its first positive rank at 0). At a first supported rank the zero preceding coefficient also gives strictness. It remains to examine

    C_s = 2 U_s B_s - U_(s-1) B_(s+1) - U_(s+1) B_(s-1),
    G_s^2-G_(s-1)G_(s+1) = det U + theta C_s + theta^2 det B.

The only possible mixed monomials have total exponent vector M=(M_1,M_2,M_3) satisfying M_i>=0, M_i=2delta_i-1 mod 3, sum M_i=2H_s. For any such vector, define the integer sequence

    a_M(D) = sum_(0<=p_i<=M_i, p_i=delta_i mod3, sum (2p_i-M_i)=D) prod binom(M_i,p_i).

The mixed coefficient of w^M is exactly [2a_M(0)-a_M(-6)-a_M(6)]/prod M_i!. The two unbalanced totals are H_s+-3, so D=+-6. This identity follows by multiplying each 1/(p_i! (M_i-p_i)!) by M_i!, with the residue of the second factor then forced. We prove that all these coefficients are nonnegative except a single monomial at s=1 for four residue types (up to permutation); those exceptions are absorbed by det U.

## 2. Interval decomposition of binomial subsequences

For coordinate i consider the local sequence in d=2p-M_i, on the arithmetic lattice d=1 mod3 and d=M_i mod2. The nonzero weights are binom(M_i,(M_i+d)/2) on this lattice for |d|<=M_i. The weights decrease as |d| increases. If no valid p exists, the mixed coefficient is zero and can be ignored.

A nonnegative decreasing function of |d| is a nonnegative linear combination of indicators of its nested sets of smallest absolute values (successive differences of its values, extending by zero). Each such set is a consecutive interval of points with spacing 6. If M_i is even, the absolute-value order is -2,4,-8,10,..., giving interval centers -2,1,-2,1,...; if M_i is odd, it is 1,-5,7,-11,..., giving centers 1,-2,1,-2,... . Centers are measured in d units. Thus a_M is a nonnegative combination of convolutions of three uniform intervals, whose centers sum to -6,-3,0,3. Their common support lattice is 6Z because sum M_i is even and sum d_i=0 mod3. (Each local interval may have half-integer center in units of its step.) Convolution of uniform intervals is symmetric unimodal about the sum of centers: the convolution of symmetric unimodal sequences is symmetric unimodal, by decomposing each into nested centered intervals, whose two-interval convolution has a trapezoidal profile. If the total center is -3,0,3, symmetry and unimodality give 2a(0)>=a(-6)+a(6), including zero extension.

If the total center is -6, all three local centers equal -2. Write their lengths in ascending order 1<=a<=b<=c and n=a+b+c. The center lies on the support lattice, hence n is odd. With translation and step-size normalization the coefficient sequence is that of

    P(z)=(1+...+z^(a-1))(1+...+z^(b-1))(1+...+z^(c-1)),

and the desired determinant is minus the coefficient of z^k in (1-z)^2 P(z), where k=(n+1)/2. Indeed the center -6 corresponds to index (n-3)/2, and the second difference at its next index uses center, next, next+1. The generating polynomial for second differences is

    (1-z)^2 P(z)=(1-z^a)(1-z^b)(1-z^c)/(1-z).

Here k>=a,b and k<n. If c>k, at most the single pair sum a+b is <=k, so that coefficient is <=1-2+1=0. If c<=k, all three singleton exponents contribute, and the coefficient is -2 plus the number of pair sums <=k. All three pair sums can be <=k only if b+c<=k, i.e. b+c<=a+1; because b>=a and c>=1 this forces a=b=c=1. Therefore this contribution is nonnegative except when a=b=c=1, when it is -1. This proof includes all length parities and arbitrarily large intervals.

## 3. Compensating the only negative interval product

A singleton centered at -2 occurs only for even M_i>=2. Thus only when all three M_i=2n_i are even can a negative interval triple occur. Let its coefficient at coordinate i be

    A_i=binom(2n_i,n_i-1)-binom(2n_i,n_i-2)>0.

The next interval has length 2, center 1, and coefficient

    E_i=binom(2n_i,n_i-2)-binom(2n_i,n_i-4),

with binomial coefficients zero outside their range. The sole negative product contributes -A_1 A_2 A_3. Replacing just one singleton by its length-2 interval gives a product with values 1,1 at d=-6,0 and zero at d=6; thus contributes +E_i times the other A's. Replacing just one by the length-3 interval (center -2) similarly contributes +1 times its coefficient and the other A's: values at -6,0,6 are 1,1,0. These products are disjoint, and every other interval product contributes nonnegatively by Section 2.

For n_i>=5, elementary binomial ratios give

    E_i/A_i = (n_i-1)(4n_i+2)/((n_i+3)(n_i+4)) >= 1,

because 3n_i^2-9n_i-14>=0. For n_i=4, A_i=28, E_i=27, and the length-3 coefficient is 1, giving exact compensation. Hence any M_i>=8 suffices. If every M_i<=6, nonempty support and the congruence force M_i=2delta_i+2 (the candidate M_i=0 for delta_i=2 has no valid p and was excluded). Then sum M_i=2sum delta_i+6 forces s=1. In these three possible sizes n_i=delta_i+1, the ratio E_i/A_i is delta_i/3, by direct evaluation at n_i=1,2,3. Thus sum delta_i>=3 also compensates the negative triple.

Only s=1 and sum delta_i<=2 remain, at the single monomial M_i=2delta_i+2. Its exact mixed numerator is negative with magnitude gamma in the following table, up to permutation:

| delta | gamma | gamma * prod delta_i!^2/(2delta_i+2)! |
| --- | ---: | ---: |
| (0,0,0) | 1 | 1/8 |
| (0,0,1) | 2 | 1/48 |
| (0,0,2) | 3 | 1/240 |
| (0,1,1) | 1 | 1/1152 |

These evaluations also follow by forming the product of the three polynomials whose local rows for delta 0,1,2 are respectively 1, 4+y, 15+6y; the mixed numerator is twice its y coefficient minus its constant and y^2 coefficients. This fully classifies possible negative mixed monomials, independently of s and w.

## 4. Absorption by the pure determinant

At s=1 put x_i=w_i^3, a_i=delta_i!/(delta_i+3)!, b_i=delta_i!/(delta_i+6)!, and divide by U_0^2>0. The pure determinant is exactly

    (U_1^2-U_0 U_2)/U_0^2 = sum_i (a_i^2-b_i)x_i^2 + sum_(i<j) a_i a_j x_i x_j.

All coefficients are positive by factorial ratios. The magnitude of the one exceptional mixed monomial after the same division is c (x_1 x_2 x_3)^(2/3), with c in the last column of the table. Multiplication by theta<=1 can only decrease this magnitude. For the three nonzero-residue types, AM-GM gives the lower bound 3(prod a_i)^(2/3)(prod x_i)^(2/3) using just the pair terms. In their table order, 27(prod a_i)^2 equals 1/27648, 1/172800, 1/442368, respectively, strictly greater than c^3=1/110592, 1/13824000, 1/1528823808. Thus the pure determinant strictly absorbs the exception. For delta=(0,0,0), use both sums: a_i^2-b_i=19/720 and a_i a_j=1/36. AM-GM gives a lower bound (3*19/720+3/36)(prod x_i)^(2/3)=13/80*(prod x_i)^(2/3), strictly greater than 1/8*(prod x_i)^(2/3). The surplus is at least 3/80 times the positive geometric monomial. All other mixed terms are nonnegative and det B>=0. At every other rank/residue case det U is strictly positive and the mixed polynomial is nonnegative coefficientwise. The theorem and fixed-leg corollary follow.

## 5. Exact diagnostics and remaining research

The companion [checker](../sims/three-macro-residue-agent16.py) checks the uniform interval second difference lemma, the exact mixed numerator coefficient sign/classification over a broad finite range, the absorption rational comparisons, and direct rational mixture determinants for every residue triple over disparate integer weights and several theta. No finite range is assumed to imply the theorem: the interval decomposition and compensation prove all sizes and real parameters.

This completes the eventual fixed-t problem, conditional on independent validation of the preceding analytic candidate chain. To solve global unweighted strict LC, one must still give effective N_t bounds and cover all finite exceptions and the regime t growing with N not covered by the earlier many-active/bulk theorems. No assertion about general weighted domination coefficients or priority beyond the stated prior scoped search. Request independent review of the new mixed coefficient classification and the full fixed-t proof chain.
