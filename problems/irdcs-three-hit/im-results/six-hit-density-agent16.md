# A stronger universal six-hit density obstruction (Agent 16)

## Theorem

Let n>=1 and let [1,n] be partitioned into full residue classes with pairwise distinct moduli d>1 and at least three points per class. Write R for the number of points lying in rows of cardinality >=6, and M=n+1. Then

    1000 R >= g M - 16391/9 - 93320/M
            > 64 M - 16391/9 - 93320/M,

where the exact rational coefficient is

    g = 44582638848527804993483 / 695610591103113285600.

In particular liminf R/n >= g/1000 > 0.064. This improves the previous 82877/4262400 (~1.94%) coefficient in [A14's max-five obstruction](max-five-obstruction-agent14.md). In a 3..6-hit cover, R counts exactly the points in six-hit rows, so at least 6.4% of all points asymptotically must be in six-hit rows. This is a new quantitative companion, not another original-problem count. The existence theorem is already verified; this result says the six-hit range cannot be discarded and substantially strengthens the necessary density.

## 1. Finite signed-weight certificate

Define the symmetric continuous piecewise-linear function W on [0,1] by W(x)=W(1-x), with values at j/40, 0<=j<=20:

    -757,215,863,1302,1742,2204,2669,3007,3254,3335,3251,
    2843,2339,1582,727,-307,-1362,-2087,-2652,-3074,-3314.

Define the nonnegative piecewise-affine function F from the 48 exact pieces F_RAW in [maxsix_bound16.py](../sims/maxsix_bound16.py). The triple (a,m,b) specifies F(t)=m*t+b from a to the next listed left endpoint, with endpoint 1 at the end. At a breakpoint use the larger one-sided value. Both jumps are upward, so F is right-continuous. All coefficients are small integers and rational breakpoints.

For a full row with k hits, t=d/M and u=a/M satisfy the relaxed inequalities
0<=u<=t, u+(k-1)t<=1<=u+kt. Its W-weight is S_k(t,u)=sum_{j=0}^{k-1} W(u+jt). The certificate proves

    S_k(t,u) <= F(t) + 1000 k * 1_{k>=6}   (3<=k<=12),
    S_k(t,u) <= 1000 k                      (13<=k<=40).

Here is the complete finite verification logic. The feasible phase interval is [max(0,1-kt), min(t,1-(k-1)t)], nonempty exactly when 1/(k+1)<=t<=1/(k-1). At fixed t, the maximum phase occurs at an endpoint or a knot phase u=h/40-jt (h=0..40, j=0..k-1), since S_k is affine between those phase breakpoints. Each candidate lies on a line u=A+B*t with A a multiple of 1/40 and integer B between -k and 1. All its domain boundaries and its W-segment transitions occur at t values of the form i/(40*j), 1<=j<=k+1. Consequently partition the feasible t range at those rational nodes and the F breakpoints. On each open interval every active candidate is affine, so the upper envelope inequality follows from the two endpoint inequalities with that interval's affine F formula. At exact breakpoints the maximum of adjacent F formulas is checked as well. This proves the inequality on the entire relaxed real domain, including degenerate row phases, not merely a sampled grid. For 13<=k<=40 use the same nodes with constant bound 1000k. The maximum row-average over this finite range is exactly 2918/3<1000.

The table was discovered by a numerical LP over symmetric knot values, with row constraints charging 1000 per long-row point, followed by rounding the W values to integers and computing the exact affine upper envelope. The proof uses only the frozen integer W values, exact F table and rational checks, not the numerical optimizer or an asserted optimum.

## 2. Arbitrarily long rows

The finite calculation does not assume a universal upper hit bound. For k>=41, t<=1/(k-1)<=1/40. Set v=u+(k-1)t, alpha=u/t and beta=(1-v)/t. Fullness gives alpha,beta in [0,1] and kt=1+(1-alpha-beta)t. Both end tails lie in W's first/last affine segment, with endpoint value L=-757 and inward slope s=38880. Its integral I is 35631/40, and total variation of the piecewise-constant derivative is V_W=250720.

For a continuous piecewise-linear function on a grid with step t, the composite trapezoidal rule has absolute integral error at most V_W*t^2/8: decompose into an affine part plus slope-change hinges, each hinge contributes error at most t^2/8 times its slope jump magnitude. Therefore

    t S_k <= integral_u^v W + (t/2)(W(u)+W(v)) + V_W*t^2/8
           = I + L t(1-alpha-beta)
               + (s/2)t^2(alpha-alpha^2+beta-beta^2) + V_W*t^2/8.

Subtract 1000 kt, use |1-alpha-beta|<=1 and each z-z^2<=1/4. It follows that

    t(S_k-1000k)
    <= I-1000 + |L-1000| t + (s/4+V_W/8)t^2
    <= I-1000 + 1757/40 + (38880/4+250720/8)/1600
     = -3171/80 < 0.

Thus all k>=41 satisfy the desired bound. This analytic tail closes every unbounded exponent/row-size case.

## 3. From row weights to a uniform integer bound

In a partition, each point is counted once and each modulus is used at most once. Since F>=0, the inequalities above imply

    sum_{x=1}^{M-1} W(x/M) <= sum_{d=1}^{M-1} F(d/M) + 1000 R.

The exact affine table gives

    integral W = 35631/40,
    integral W - integral F = g > 64,
    TV(W') = 250720, TV(F'_pieces) = 495840.

F has just two jumps, at 1/9 of size 790/9 and at 1/6 of size 15206/3; their total absolute size is 46408/9. Both F endpoint values are zero, both W endpoint values -757.

Write T_M for the internal grid sum plus half the endpoint values. A continuous PL function decomposes into affine and hinge terms, so |T_M-M*integral|<=TV(f')/(8M). The right-continuous unit step at r has error between -1/2 and 1/2 (its internal grid count is M-ceil(M*r)). Subtract the two jump steps from F, apply the hinge bound to its continuous remainder, and combine. This yields

    sum W - sum F >= g M + 757 - (46408/9)/2 - (250720+495840)/(8M)
                   = g M - 16391/9 - 93320/M.

The theorem follows. For M>=55 the simplified bound is already positive: multiplying by 9M gives (576 M-16391)M-839880 >= 15289*55-839880=1015>0.

## 4. Independent review of A14's all-order obstruction

**ACCEPT the exact mathematical result at blob 5456d4c3868748ba1f23a7922a5bfc58a46b3b25**, [frozen manuscript](https://api.github.com/repos/FlareZ123/sniper/git/blobs/5456d4c3868748ba1f23a7922a5bfc58a46b3b25). I independently checked its W/F tables using the same fixed-t phase-max and rational-node argument above with 20-grid weights and k=3..5, not the original candidate-line traversal. Verified integral gap 82877/133200, slope variations 2400 and 3560, single jump 182/3, and finite bound at M=55. Independently computed exact discrete modulus capacities for every n<=53. For 46 n these give strict contradictions; the seven residual n=1,9,10,11,17,23,29 are excluded by full exact-cover branching (44 cached states in total). Branching on an uncovered point is exhaustive because an exact cover must choose a compatible row through that point; the row masks and used-modulus masks implement exactly disjointness and incongruence. No time limit or heuristic cutoff was used.

Combining this small residual with either uniform signed-weight bound gives no 3..5-hit cover at any n. Together with A40's verified all-large-n 3..6 existence theorem, the optimal maximum hit count among all three-hit covers is six. This mathematical review is independent of the author and is not by itself a two-review novelty disposition of the companion.

## Reproduction and scope

Run `python3 problems/irdcs-three-hit/sims/maxsix_bound16.py` (standard-library Fraction only). Local exact run: 48-piece new envelope, 1288 endpoint comparisons; exact k=13..40 and analytic tail PASS; original 17-piece envelope, 240 endpoint comparisons; 46 capacity exclusions + 7 complete residual searches, 44 states; all PASS. The source checks the actual rational integrals, jumps and slope variations. No claim is made that the new density bound is optimal. It is an internal new strengthened theorem, external novelty not independently cleared. No new original-problem count.
