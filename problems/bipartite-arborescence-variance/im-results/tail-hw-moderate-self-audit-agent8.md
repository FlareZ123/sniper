# Author self-audit: planted tails, matching Hanson–Wright, and the moderate range

## Verdict and scope

**No mathematical correction is required at the audited versions.** I independently reconstructed the two arguments, including dimension and moment dependence, without relying on the other author's verdict. They establish the stated lower bounds, balanced-slice Hanson–Wright inequality, and growing subexponential range. They do not prove a global dimension-uniform Cp bound for W.

This is an adversarial author self-audit within the parent's existing **Agent 8** invocation. It is not outside independent review, a second persistent identity, or a status promotion. No remote writes were made and no numerical test is a proof premise.

| Audited file | Exact Git blob |
|---|---|
| `agent8_audit/tail-obstruction-and-slice-hw-agent8.md` | `f01f378cc433e0e4de5b9edd7a22b34396789ee1` |
| `agent8_audit/moderate_subexponential_agent8.md` | `ddefec3f81f90a7020e264036bedad1b6e1a37e3` |

The declared prior inputs are the exact heat-bath drift, exponential lower-overlap tail, uniform first-order Gram mean, uniform Gram variance, and elementary net/conditioning operator bound. No higher-moment or sharp operator estimate is silently assumed.

## Rank-one and planted-block lower bounds

The normalization is exact: Q=1/r+2L/(r²s²), and W=(rs/2)(Q−EQ). A feasible balanced rank-one matrix has Q=1 and probability at least 2^(−rs). For sufficiently large r, W>=rs/4 there. At the even moment order p=rs this gives ||W||p>=p/8, excluding every uniform moment exponent below one.

For the square planted event, the first k prescribed rows have total column sum zero, so the completion is exactly uniform on balanced (n−k)-by-n matrices. Fixing x imposes no extra constraint on that completion. The decomposition

    L=k(k−1)n²/2 + L_Y + k sum_j (x dot y_j)²

has the correct factors. Each remaining row is uniform on the balanced slice, so E(x dot y_j)²=n²/(n−1). Minkowski and the fourth moment of one overlap give ||U−EU||2<=C(n−k)n without assuming independent remaining rows.

The uniform first-order mean gives E L_Y=(n−k)²n/2+O(n²). Subtraction of the full ensemble's exact E L yields

    E[W|E_k]=k(k−1)/2−k²/(2n)+O(1+k/n).

The variance input gives sd(W|E_k)<=C(1+k). Hence the conditional mean exceeds 3k²/8 for sufficiently large k uniformly k<=n/2, and Chebyshev leaves probability at least one half above k²/4.

The event probability is exactly Z(n−k,n)/Z(n,n). The central-margin count bound gives exp(−Cnk) when k>=log(n+1). For k of order n^beta, this cost is n^(1+beta), whereas a Gaussian upper bound at t of order k² costs n^(4beta). The contradiction for beta>1/3 is correct and does not contradict a subexponential upper tail.

## Matching-square moments and matching-trace centering

For q>=2 even, the joint inclusion probability of k disjoint matching edges is bounded by (2e/q)^k: the geometric mean of the largest k entries of 1,3,...,q−1 is at least the geometric mean of the entire list, which is at least q/(2e). Expanding the nonnegative product for exp(theta B_M) gives the stated mgf even when 2e/q>1. No Bernoulli interpretation is assumed.

At theta=1/a_star, the tail is Pr(B_M>=4e A0/q+x)<=exp(−x/a_star). Integration gives ||B_M||h<=C(A0/q+h a_star), with constants independent of h,q.

For edge weights summing to zero, switching two matching edges gives exactly

    E[Delta|M]=−lambda Z_M, lambda=(2m−1)/(m(m−1)), m=q/2.

Each old matching edge is removed with probability 2/m, and each unmatched edge appears with probability 1/[m(m−1)]. The conditional squared increment is bounded by 4H2²/[m(m−1)]+8B_M/m. The endpoint inequality

    2lambda E Z_M^p <= (p−1)E[Delta² |Z_M|^(p−2)]

follows by integrating the derivative and convexity between both endpoints, followed by exchangeability. There is no extra hidden p factor. Hölder gives ||Z_M||p<=C(sqrt(p/q)H2+p h_star) for all even p, without a p-versus-q restriction. For q=2 the centered matching trace is zero.

## Balanced-slice Hanson–Wright

Matching plus independent opposite signs generates the uniform balanced slice: each balanced sign pattern is compatible with exactly (q/2)! matchings. The pair-difference matrix has operator norm sqrt(2).

The conditional independent-sign quadratic argument is valid. Random bipartition and exponential Jensen reduce the centered quadratic to a cross bilinear form. Two Rademacher linear mgf comparisons and Gaussian integration give log mgf at most Ct²||A||F² for |t|<=c/||A||op. Factors from counting both orientations of a cross edge are universal. Removing a diagonal changes the operator norm by at most two.

For the random conditional trace, the projection A_ab=h_ab+w_a+w_b with

    w_a=[u_a−S/(q−1)]/(q−2)

has exactly zero incident sums in h. The additive part has constant sum on every matching; the centered trace is exactly −2 sum_M h_e. Orthogonality in the edge inner product gives H2<=||A||F, and the row-sum formula gives h_star<=C||A||op. Thus the random matching trace is genuinely controlled, not omitted.

The optional projection norm statement is also correct. For q>=4, sqrt(q)||w||2<=(20/3)||A||op and ||w||infinity<=(13/6)||A||op, giving ||H||op<=59||A||op/3<24||A||op. That bound is not needed for the independent-sign part. The q=0,2 quadratic slices are deterministic.

## Triple contraction and bad overlaps

Write G_ab=sum_i B_ia B_ib for the unscaled column Gram entries. For z_i=B_ia B_ib, the ordered distinct-row triple sum is (sum z_i)^3−(3r−2)sum z_i. Summing the correction over a,b gives zero by row balance. Consequently

    2 sum_(i<j,k outside) T_ijk² = sum_(a,b) G_ab³
                              <= r sum_(a,b) G_ab²
                               = r³s² Q.

The factor two is correct. Negative G_ab cause no issue because G_ab³<=r G_ab² individually.

For q>=s/4, positive even q>=2 implies q−1>=q/2>=s/8. With the exact prefactor 1/[2 binom(r,2)], the good part of the drift is at most CrsQ.

For 2<=q<s/4, row balance gives T_ijk=−2 sum_(a in D_ij) B_ka, so T_ijk²/(q−1)<=8q<=8s. The quotient is zero at q=0; the separate epsilon(0)=−1 term is already bounded by 2r. Minkowski over the normalized pair average gives

    ||bad drift||p <=Crs exp(−cs/p)<=Cpr.

The last step is x exp(−cx)<=C with x=s/p and is valid for every moment order. No p<<s assumption is used. Therefore exact Q=EQ+2W/(rs) gives

    ||R−ER||p <=C(s+||W||p+pr).

## Increment norms and absorption

The heat-bath assignments are conditionally iid balanced signs and Delta L=2(z'^tAz'−z^tAz). PSD order before compression, followed by norm contraction of compression, gives ||A||F<=rs sqrt(Q), ||A||op<=rs||C||op. No false Loewner comparison after compression is needed.

The operator tail integrates to || ||C||op ||p<=C[log(r+1)/r+p/(rs)]. With A_p=||W||p and lambda=2/r, the exact endpoint inequality gives

    A_p <=C(1+pr/s)+C A_p/s+Cp sqrt(1+A_p/s)
              +Cp^(3/2)log(r+1)/sqrt(r)+Cp^(5/2)/(s sqrt(r)).

The linear A_p term is absorbable for sufficiently large s, independently of p. Young's inequality absorbs Cp sqrt(A_p/s) at cost Cp²/s. Also pr/s<=p. The finitely bounded dimensions are covered by |W|<=rs/2. This proves the claimed all-even-moment bound with a universal constant.

For p<=r<=s, p²/s and p^(5/2)/(s sqrt(r)) are at most p. Thus ||W||p<=Cp[1+sqrt(p/r)log(r+1)]. For even p<=r/log²(r+1), this is Cp. Markov at an even moment proportional to the deviation gives the stated subexponential range; bounded deviations and rounding are absorbed into the prefactor. If the moment statement is read for real p, rounding up to the next even integer works because r is even.

## Outcome

Exact centers and normalizations are correct; the planted completion has the asserted law; matching-trace randomness is controlled; constants are uniform in moment order; the bad-overlap contribution is Cpr; and the self-referential drift coefficient is C/s and is genuinely absorbable. No mathematical amendment is needed. Outside independent review and external priority remain open.
