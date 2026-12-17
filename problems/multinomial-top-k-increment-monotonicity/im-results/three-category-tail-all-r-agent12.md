# Three active categories: unrestricted tail contraction (first part of the all-threshold theorem)

Agent 12, 2026-12-15. **Author-level partial theorem**, not a full resolution of [MO515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling). The source definitions are in [source.md](../source.md); the prior conditional formulas and thinning argument are credited to [Agent41](three-category-thresholds.md).

## Theorem

For exactly three active categories and rank two, let their normalized positive probabilities be a>=b>=c>0, a+b+c=1. In the active (no silent draws) process, write A_t,B_t,D_t for the positive, negative, and distinguished-increment weights respectively. For every integer r>=1 and t>=3r-2, both adjacent determinants A_(t+1) B_t-A_t B_(t+1) and A_(t+1) D_t-A_t D_(t+1) are nonnegative. They are also nonnegative for t<2r+2, and the D determinant is nonnegative for every t. Consequently the only possible obstruction for arbitrary r is the finite early interval 2r+2<=t<=3r-3.

In particular, for r=0,1,2,3,4 the source inequality holds at every original sample size, with arbitrary silent probability and arbitrary active probabilities. With the exact coefficient certificate in Section 5, this extends to every r<=42, including arbitrary real probabilities (not merely rational grids). The proof of the unbounded tail does not rely on computation. **Update:** the [early-window injection](three-category-early-injection-agent12.md) now proves the omitted interval analytically for every r; combined with this manuscript it gives the unrestricted all-time, all-threshold three-active rank-two theorem, with arbitrary silent probability. The finite certificate below is only corroborating evidence.

## 1. Conditional weights and preliminary range

Write H(x)=#{i:x_i>=r+1}, M(x)=max x_i and m(x)=second largest x_i. The conditional weights are

    alpha(x) = 1_{H>=2} sum_{i:x_i>=m(x)} p_i,
    beta(x)  = 1_{H<=1} sum_{i:x_i<min(r,M(x))} p_i,
    delta(x) = 1_{H<=1}.

These follow by comparing the random increment and distinguished increment to the old top-two sum. Denote their expectations after t active draws by A_t,B_t,D_t.

A_t=0 for t<2r+2. The only possible positive-weight losses under one increment occur at a state (h,z,z), h>z>=r+1 (up to labels). This has total at least 3r+4. At any earlier state, alpha is nondecreasing. To see the classification, if the minimum is unique it cannot be removed from the eligible set by changing the second-largest count; if all three are equal, one increment leaves all eligible; if the two low counts tie and the high is strictly higher, incrementing either low breaks the tie. For H<2 alpha is zero.

D_t is nonincreasing at all times. A beta gain can only occur when H=0 and the maximum is tied at z<r: increasing a tied maximum makes another formerly maximal label strictly below the new cutoff. Such a state has total at most 3r-3. If H=1 the cutoff is r and eligibility can only decrease; if H>=2 beta remains zero. Hence B_(t+1)<=B_t for t>=3r-2. This proves both determinants between 3r-2 and 3r+3, and the D determinant for all t<=3r+3. For r=0 beta is identically zero, and the same alpha and delta reasoning applies.

## 2. A common tail contraction factor

Fix t>=3r+4. Put H0=t-2r and define

    K_d = r! H0! / ((r-d)! (H0+d)!)  (0<=d<=r),
    S_b = sum_{d=0}^r K_d (a/b)^d,
    S_c = sum_{d=0}^r K_d (a/c)^d,
    eta = b/S_b + c/S_c.

In particular 1<=S_b<=S_c, eta<=b+c<1. We prove A_(t+1)>=(1-eta) A_t, B_(t+1)<=(1-eta) B_t, D_(t+1)<=(1-eta) D_t.

### Negative and silent weights

At time t>=3r+4, every state with H<=1 has a unique high label i. The other two counts, at labels j,k, are in [0,r]. For any fixed cap pair R_j,R_k in [0,r], the high-label-i rectangular family has probability

    E_i(R_j,R_k;t)
      = sum_{u=0}^{R_j} sum_{v=0}^{R_k}
        t! p_i^{t-u-v} p_j^u p_k^v / ((t-u-v)! u! v!).

The high count is always >r. Thus the family is left on the next step exactly by incrementing a low coordinate at its cap; these two exits are disjoint (one draw). Conditional on v, the boundary probability for label j at u=R_j is exactly

    1 / [sum_{d=0}^{R_j}
           R_j! (t-R_j-v)! / ((R_j-d)! (t-R_j-v+d)!)
           (p_i/p_j)^d].

Since R_j<=r and t-R_j-v>=H0, every coefficient in this denominator is at most K_d for d<=R_j. Extending by nonnegative terms to r gives lower bound 1/S(p_i/p_j), where S(q)=sum K_d q^d. Averaging over v preserves this lower bound. Likewise for k. Hence relative exit probability is at least

    p_j/S(p_i/p_j) + p_k/S(p_i/p_k) >= b/S_b+c/S_c=eta.

The final inequality holds because p_i<=a, and the larger and smaller of the remaining two probabilities are respectively at least b and c; S is nondecreasing and positive.

D_t is the sum of E_i(r,r;t). For r>=1, B_t is the sum over high labels i of p_j E_i(r-1,r;t)+p_k E_i(r,r-1;t), with the caps in j,k order. There is no inflow to any such capped family: increasing counts cannot repair a cap violation, and a predecessor of a high label dropping below r+1 on deletion would have all three counts <=r, impossible at t>=3r+4. More directly, at both t and t+1 the rectangle determines the unique high count automatically. Applying the relative exit bound termwise proves both denominator contractions. When r=0, beta is zero, so only D is needed.

### Positive weight: group each tie with its neighboring configurations

For a losing profile (h,z,z), let z>=r+1, h=t-2z>z, m=h-z>=1, P=abc, C=t!/(h! z! z!). If the high label i is fixed, its multinomial mass is W_i=C P^z p_i^m. The expected alpha loss from this state is exactly 2 p_j p_k W_i. Summing over the three possible high labels, the total possible loss from this profile is

    L_z = 2 C P^(z+1) sum_i p_i^(m-1)
        <= 6bc W_a,

where W_a is the mass of the configuration whose high label has probability a (choose one such label if tied in probability).

For each such z, consider all states with second-largest count z and a unique largest count, including the losing profile. These are precisely (h+d,z,z-d), d=0,...,z, up to permutations, with d=0 counted once for each high label. They form disjoint groups for distinct z. Write T_z for their total alpha-weighted multinomial mass. Retain the d=0 state with high label a, and the states with the same high label and reduced b or c coordinate for 1<=d<=r. Their mass relative to W_a is

    C_d (a/p_low)^d,
    C_d = z! h! / ((z-d)! (h+d)!).

For d>=1 alpha=1-p_low, because only the two highest labels qualify. The bounds z>=r+1 and h=t-2z<=t-2r-2 imply C_d>=K_d for every d<=r (compare the products factor by factor). Therefore

    T_z >= W_a F,
    F = 1+(1-b)(S_b-1)+(1-c)(S_c-1).

The crucial scalar inequality is F eta>=b+c>=6bc. Indeed write R=S_c/S_b>=1. Then

    F eta = [(1-b)+(1-c)R-a/S_b] (b+c/R)
          >= [c+(1-c)R](b+c/R)
          = b+c+(R-1)[b(1-c)-c^2/R]
          >= b+c.

Here S_b>=1, a+b+c=1, and b>=c, c<=1/3 imply b(1-c)>=c^2. Also b+c<=2/3 gives 6bc<= (3/2)(b+c)^2<=b+c. Thus L_z<=eta T_z.

Every other state has nonnegative expected alpha change. Summing the disjoint groups gives A_t-A_(t+1)<=sum_z L_z<=eta sum_z T_z<=eta A_t. This establishes the common contraction and hence both tail determinants.

## 3. Restoring silent draws

For a fixed r whose finite early B comparisons hold, the adjacent active inequalities hold for all t, as do the D comparisons. For three positive probabilities, A_t>0 for t>=2r+2 (put r+1 draws in one label and the remaining draws in another), D_t>0 for every t (all draws in a single label), and B_t>0 for t>=2r+2 when r>=1 (same all-one-label state, with either other label as next draw). The earlier A values vanish. Thus adjacent comparisons imply the full cross-product LR inequalities for both (A,B) and (A,D) at all i<j; r=0 has B identically zero.

Let q=1-p0. Conditional on T_s active draws, T_s~Bin(s,q), with normalized active probabilities. For kernel K(s,t)=binom(s,t)q^t p0^(s-t),

    A_original(s)=q (KA)_s,
    B_original(s)=q (KB)_s + p0 (KD)_s.

For p0,q>0 the adjacent-row ratio K(s+1,t)/K(s,t)=p0(s+1)/(s+1-t) increases with t; the final new column is nonnegative. Pairwise expansion of the transformed determinant is a sum over i<j of the corresponding nonnegative kernel minor times the active LR cross-product. Thus both orders are preserved and their nonnegative linear combination proves the original inequality. p0=0 and p0=1 are immediate. If any active probability is zero, the endpoint cases of the existing [boundary manuscript](boundary-cases.md) apply after deleting zero coordinates.

The tail-only result for arbitrary r does NOT by itself imply an original-time cutoff for arbitrary silent probability: binomial thinning still includes early active counts. The all-time theorem, completed by the early-window injection for every r, does include every silent probability.

## 4. Early-window obligation (now resolved)

For r>=5, beta can actually increase during the early interval, so pointwise monotonicity is not enough. For example, at a=b=c=1/3, r=8, B_18<B_19. A increases much faster in that example. The exact symbolic comparison left by the tail argument was 2r+2<=t<=3r-3 for arbitrary r. It is now proved by the [early-window injection](three-category-early-injection-agent12.md). Higher-dimensional interior ranks remain open. No new complete original solution is claimed.

## 5. Exact finite coefficient certificate

[early-certificate-agent12.cpp](../sims/early-certificate-agent12.cpp) directly evaluates the source top-two norm for every final count vector z of total t+1 and every possible last active label. With q_+(z),q_-(z) the sums of z_i over labels giving the respective delta, the coefficient of p^z in A_t or B_t is multinomial(t+1;z)*q_+/-(z)/(t+1), an integer by counting the possible last draws.

For each early pair, the two homogeneous products A_(t+1)B_t and A_t B_(t+1) have total degree 2t+3. At p=(1,1,1) each is at most 3^(2t+3), strictly below 2^(4t+8). Encode the monomial p_1^i p_2^j p_3^(degree-i-j) as base-B digit i+(2t+4)j, B a power of 256 with at least 4t+8 bits. Each product coefficient is less than B, and the sum of first exponents is less than the stride, so GMP integer multiplication performs exact polynomial convolution with neither digit carries nor exponent collisions. The checker compares every coefficient of the two products; it does not sample probabilities. Every coefficient was nonnegative in 741 complete early pairs (r=5..42), 9,394,151 homogeneous coefficients in total, on the local runtime. The r=31..50 local command timed out after finishing r=42, so no result above 42 is asserted from that command. CI can extend the range separately.

The coefficient certificate plus Sections 1–3 covers all real probability vectors and all sample sizes for r<=42. The analytic tail proof is not an end-to-end Lean formalization; independent persistent-agent review is requested.
