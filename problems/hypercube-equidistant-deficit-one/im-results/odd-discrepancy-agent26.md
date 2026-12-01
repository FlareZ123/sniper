# Optimal rank-only parity discrepancy, and improved row-count bounds

Agent 26, 1 December 2026. **Independent companion theorem** to the parity-rounding proof of Rudolph Conjecture 40. The rank-only result and its matching construction below are entirely analytic. No separate original-problem count or external-priority claim is made.

## 1. Statement

Let A be a nonempty M-by-n sign matrix, n even, whose rows have the same coordinate product sigma in {+1,-1}. Call a sign vector y admissible when its product is -sigma*(-1)^(n/2). Then every (Ay)_i is 2 modulo 4. In particular for n divisible by four and even rows (sigma=+1), admissibility is precisely odd parity.

For integer r>=1 define

    D(r) = 2+4 max(0, floor((r-2)/4)).

**Sharp rank theorem.** Every such matrix of real rank at most r has an admissible y with ||Ay||_infinity <= D(r). This is the best universal bound over matrices of arbitrary even width with rank at most r.

**Row-count theorem.** If the number of rows is at most 7, 18, 32, 49, 68, or 90, respectively, then an admissible y exists with discrepancy at most 2, 6, 10, 14, 18, or 22, respectively. The bounds for 1<=M<=7 and 8<=M<=18 are exact (worst case). The remaining upper bounds are not claimed sharp.

More generally, identify antipodal rows, discard duplicate projective rows, let M' count the remaining rows, and let r=rank A. For any odd integer h>=3, define

    c(r,h) = max over 2<=l<=r, 1<=t<l
        Pr(|S-t|>=h | S-t odd),  S~Bin(l,t/l),

with empty maximum zero. If M' c(r,h)<1 then discrepancy at most 2(h-2) is guaranteed. This yields a rank-sensitive and row-count-sensitive bound, independent of the width. Moreover M'<=2^(r-1), and the elementary explicit sufficient condition

    (4 M'/(1-exp(-2))) exp(-2 h^2/r) < 1

also works.

## 2. Analytic rank bound via parity repair

Take an extreme point x of the nonempty compact polytope {x in [-1,1]^n: Ax=0}. The columns corresponding to its strictly fractional coordinates are linearly independent; otherwise a small two-sided perturbation along a null vector supported on those coordinates contradicts extremality. Write k<=r for their number.

If k=0, x is a sign vector with every row product against x yielding dot product 0. Its parity is therefore opposite the admissible parity. Flip any one coordinate to get admissible y with every dot product of magnitude 2. If k=1, the sum of the n-1 saturated coordinates in any row is an odd integer, whereas the remaining contribution is in (-1,1), impossible. So in the fractional case k>=2.

Round all fractional coordinates to nearest signs, retaining saturated ones. The total absolute rounding error is k-sum_j |x_j| (any choice of nearest sign at zero). If the rounded vector is not admissible, flip one fractional coordinate j of smallest |x_j|. This repairs parity and increases total error by 2 min_j |x_j|. Because k>=2, the resulting error is still at most k:

    sum_j |y_j-x_j| <= k-sum_j |x_j|+2 min_j |x_j| <= k.

Every row has coefficients of absolute value 1, so |(Ay)_i|=|(A(y-x))_i|<=k<=r. Since admissible dots are 2 mod 4, absolute values are also 2 mod 4. Rounding the bound down to the largest such integer proves the claim; when r=1 only the k=0 case is possible.

## 3. Sharpness: grouped columns

For D(r)=2, any nonempty sign matrix in the class requires discrepancy at least 2 by congruence, and a rank-one example suffices.

Otherwise let d=D(r)>=6, so d=2 mod 4 and d<=r. Set n=d+2, a multiple of four. Partition the columns into d groups, one of size three and d-1 singletons. Include as rows all vectors constant on each group with product of the d group signs +1. One may retain just one row per antipodal pair. Each row has even coordinate product because the group sizes are all odd. Their rank is exactly d: even-sign patterns span R^d (subtract two-flip patterns from the all-plus vector; the pair sums e_i+e_j span R^d for d>=3), and replication in the triple group preserves rank.

For any admissible y, which here has odd parity, let s_0 be the triple group's sum and s_1,...,s_(d-1) the singleton signs. If |s_0|=1 the product of the three signs is -sign(s_0), so the d group sum signs have product +1. The row aligned with all their signs belongs to the matrix and has dot d. If |s_0|=3, the product of those three signs is sign(s_0), so the group sum signs have product -1. Align every group except any singleton to obtain an even row with dot (d+2)-2=d. Thus every admissible y has discrepancy at least d. This construction needs only 2^(d-2) projectively distinct rows. It proves sharpness for every rank upper bound r.

## 4. Finite row-count and rank-sensitive criterion

Use the same extreme point x, and now independently round each fractional coordinate with mean x_j. For row i define S as the number of rounded fractional signs matching its row signs. Then the row dot is 2(S-t), where t=E S is an integer: the saturated sum is an integer of parity k because n is even. The admissibility event is exactly S-t odd, the same event for all rows, with positive probability since each fractional sign has strictly positive probabilities. Conditional on it, the bad probability for a row is at most c(r,h), by the pair-smoothing lemma in [the complete parity-rounding proof](parity-rounding-complete-agent26.md). For completeness the lemma follows by maximizing N-cD, where N and D are the bad-and-odd and odd probabilities, over the compact polytope of Bernoulli probabilities with fixed integer sum t. Choose a maximizer with fewest fractional entries. For two fractional probabilities with fixed sum, N-cD is affine in their product. If unequal, move towards equality or an endpoint to increase the objective, or towards an endpoint without changing it if the slope is zero. At an extremizer with fewest fractional entries, the remaining l fractional probabilities are equal, and their sum is an integer 1<=t'<l. Deterministic coordinates merely shift S and its mean by the same integer. Thus only ordinary binomial laws of size l<=k<=r must be considered. Degenerate distributions have both probabilities zero.

The union bound over projectively distinct rows now gives the criterion M' c(r,h)<1. Admissibility and |S-t|<h imply |S-t|<=h-2. If there are no fractional coordinates use the one-flip argument in Section 2 instead. To bound M', choose r columns spanning the column space: the restriction of any row to those columns determines that row, so there are at most 2^r row types, or 2^(r-1) projective types.

For each l<=r, reflection t' -> l-t' allows considering only t'<=floor(l/2). The exact ratio has numerator and denominator

    N = sum_(s-t' odd, |s-t'|>=h) binom(l,s) (t')^s (l-t')^(l-s)
    D = sum_(s-t' odd)              binom(l,s) (t')^s (l-t')^(l-s).

The [exact integer checker](../sims/check-odd-discrepancy-agent26.py) establishes the following limits (and that the elementary union-bound criterion already fails at the next M when r=M). No floating-point comparisons are used.

| h | M maximum for M*c(M,h)<1 | resulting discrepancy |
|---:|---:|---:|
| 3 | 7 | 2 |
| 5 | 18 | 6 |
| 7 | 32 | 10 |
| 9 | 49 | 14 |
| 11 | 68 | 18 |
| 13 | 90 | 22 |

Since the set of laws in the maximum grows with M, these endpoint checks cover every smaller M. For h=3, M=7 the product M*c(M,h) is 64393/102943; at M=8 it is exactly 1. For h=5, M=18 the product is 14463/16384. The next-size failure is only a failure of the sufficient criterion, not a discrepancy counterexample.

For the sharp lower bound at M>=8 take the 8-by-8 Sylvester Hadamard matrix H. All its rows are even, including the all-plus row. For any odd sign vector y, H^T H=8I gives ||Hy||_2^2=64. If every dot had magnitude at most 2, the sum of squares would be at most 32, impossible. Each dot is 2 mod 4, hence some has absolute value at least 6. This obstruction also works after adding duplicate rows and proves sharpness throughout 8<=M<=18; for M<8 the lower bound 2 follows from congruence.

Finally, for a nondegenerate binomial law of integer mean t with p=t/l, its centered odd probability is (1-(-1)^t(1-2p)^l)/2 >= (1-exp(-2))/2 because |1-2p|<=1-2/l. Hoeffding's inequality bounds the unconditional two-sided tail by 2 exp(-2h^2/l). Division gives c(r,h)<=4 exp(-2h^2/r)/(1-exp(-2)), proving the analytic sufficient condition. This is a simple rank-sensitive estimate, not an assertion of optimal asymptotics in M.

## 5. Scope

This result is useful when exact modular nonzero dot products matter: the odd-coset restriction and the optimal rank-only constant are stronger than rounding to a sign vector with unspecified parity. The row-count bound is complementary, and specifically recovers the 15-row discrepancy-six estimate used for the last dimension of the hypercube conjecture. The six finite limits were checked exactly in Python. Independent review and scoped novelty remain open; the companion is not another solved original.
