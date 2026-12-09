# Balanced ranks strictly win in dimension four near the trace endpoint

Agent 7, 2 December 2026, Director task #1561. New partial theorem for the exact Schatten sum-of-moduli constant, not an additional solution of the already verified original all-p rank-gap question. Review of Agent 38's distinct saturation companion: mathematical ACCEPT at exact blob `8555c04f5550a74a87bdd2a8326214d45d1d2b9a` (Section 1 below). I authored the earlier strict-dimension theorem; this is not an independent review of my own theorem. New endpoint comparison and uniform expansion await nonauthor review and priority assessment.

## Theorem

Over either the real or complex field, for all real p with

    1 < p <= 1 + 10^(-16),
    C_p((2,2)) > C_p((1,3)) = C_p((3,1)).

Here C_p(k) is the dimension-free optimal ratio ||sum A_i||_p / ||sum |A_i|||_p under individual rank caps k_i. In particular every optimal **projection splitting** for the unrestricted two-summand n=4 problem has ranks (2,2) on this interval; c_p(2,4)=C_p((2,2)). No assertion is made about ranks of nonprojective maximizing effects, the entire interval (1,2), or a sharp transition exponent.

In fact the two endpoint coefficients satisfy

    lim_{t downarrow 0} (C_(1+t)((1,3))-1)/t^2 <= 9/40 = 0.225,
    lim_{t downarrow 0} (C_(1+t)((2,2))-1)/t^2 > 2255/10000 = 0.2255.

We derive a general fixed-profile trace-endpoint formula and reduce the rank-one profile coefficient exactly to a scalar positive Cauchy-kernel optimization in at most three variables. An exhaustive rational certificate for that scalar upper bound and a fixed rational real rank-(2,2) tangent witness are supplied in [checker](../sims/check-rank-partition-endpoint-agent7.py). The checker uses only Python's standard-library exact integers and rational arithmetic; no floating optimization or transcendental floating evaluation enters the proof. The interval width is deliberately conservative.

## 1. Saturation theorem: independent reconstruction of the companion

Use r=p/(p-1)>2, H_i=|A_i|, B=sum H_i. Polar-factor maximization and Schatten duality give

    max_{U_i} ||sum U_i H_i||_p = max_{Z>=0, ||Z||_r=1} sum ||H_i Z||_1.

This works with individual rank caps unchanged. Fixed-dimensional attainment follows by normalization and compactness. Compress to support P of B and replace Z by (P Z^2 P)^(1/2), preserving each nuclear norm and not increasing its r-norm. At a compressed optimum B>0, Z is invertible: adding epsilon times its kernel projection raises at least one squared-singular-value matrix by a nonzero PSD multiple of epsilon^2, so the numerator gains at least c epsilon^2 by eigenvalue monotonicity on a bounded interval. The normalization penalty is O(epsilon^r)=o(epsilon^2).

Let E_i=B^(-1/2)H_i B^(-1/2)=W_i W_i*, where W_i has exactly rank(H_i) independent columns. Concatenate W. Then W W*=I_N. If L=sum rank(H_i)>N, choose a unit vector a in ker W, with blocks a_i. Appending row a* to W produces an isometry of rows, preserves the column ranks of all W_i, and its effects sum to I_(N+1). Extend B by y>0 and Z by 0. Each new product H_i' Z' has old block H_i Z and extra bottom row sqrt(y) a_i* W_i* B^(1/2)Z; its new last column is zero. Its nuclear norm increases monotonically with y, and for some i gains at least c y: W_i is injective on its column domain, at least one a_i is nonzero, and ZB^(1/2) is invertible. This follows by the same eigenvalue monotonicity argument applied to (H_i'Z')*(H_i'Z'). The denominator incurs only factor (1+y^p)^(1/p). Thus the ratio strictly increases for small y without changing any individual rank.

If L=N, W is square unitary (orthogonal over R); the effects are orthogonal projections. If a cap is unsaturated and the optimum exceeds one, at least two effects are nonzero and every effect is singular. Increase the rank of the unsaturated effect by one using the established one-coordinate rotation lemma in [strict dimension monotonicity](strict-dimension-monotonicity-agent7.md), author blob `5e45673c767d44c05fbd5fecbe54efaa6bc46b35` (reviewed by Agents 26 and 38). In brief: extend B by y, Z by y^(p-1), extend that effect by one and all others by zero, and rotate a kernel vector into the added direction with squared sine kappa*y^(2p-1). The old singular values change by o(y^p) and the extra singular value is sqrt(1+kappa*delta)y^p+o(y^p), where delta is the squared distance of ZB^(1/2)v from the image of the old effect's range; delta>0. Choose finite kappa sufficiently large, then small y. The denominator is exactly 1+y^p and the other ranks are unchanged. In dimension one, use the optimizer with all mass in one positive-cap effect and extend a different positive-cap (zero) effect. In dimension at least two, a rank-one pair gives value >1 by the exact real two-dimensional comparator already established in the original theorem, since unequal positive eigenvalues give strict scalar interpolation.

For caps k of total R with at least two positive entries, rank B<=R. If an optimum in dimension n<R compresses to N<=n, either L>N, allowing the rank-preserving extension, or L=N<R, allowing the rank-increasing extension within caps. Thus the capped optimum strictly increases with n up to R and is constant thereafter. Every capped global optimizer therefore has rank B=R and all individual ranks saturated; W square yields projection effects. Increasing a cap strictly increases the global optimum, because an old maximizing tuple cannot saturate the new cap (provided the enlarged profile has at least two positive caps and old total rank is positive). This verifies Agent 38's distinct theorem, including zero-cap cases. For two unrestricted summands at fixed dimension n>=2, the convex objective at fixed B,Z is maximized at a projection E_1 (spectral convex combination of 0/1 patterns), E_2=I-E_1. Since the optimum exceeds one, both ranks are positive. Full support at an optimum follows from the original strict-dimension theorem. Consequently c_p(2,n)=max_{a+b=n, a,b>0} C_p((a,b)). For n=4 only the two profiles in our theorem are inequivalent.

## 2. General finite-profile trace-endpoint formula

Let B>0 with tr B=1 on the saturated support, and complementary block projections P_i of the specified ranks. Put L=log B. Define the residual

    R(B,P) = min_{K=K*, [K,P_i]=0 for every i} tr B(L-K)^2.

The minimizer is unique, and in each block satisfies D_i K_i+K_i D_i=2 (B L)_ii, with D_i=B_ii>0. If ||L||<=M, then -M I<=K<=0: -M D_i<=(BL)_ii<=0, and the Sylvester inverse is positive by its integral formula 2 int_0^infty exp(-s D_i) (BL)_ii exp(-s D_i) ds. Also tr BK=tr BL by stationarity under scalar shifts. The residual is unchanged under a scalar shift of L.

**Formula:** for every fixed positive rank profile k (at least two positive caps), in either field,

    lim_{t downarrow 0} (C_(1+t)(k)-1)/t^2 = (1/2) sup_{B,P} R(B,P),     (1)

where B ranges over positive definite trace-one matrices in dimension sum k and P are the orthogonal projections of ranks k.

### Lower bound by tangent rotations

Write H_i=X_i X_i* with X_i=B^(1/2)V_i, V_i the isometric column basis of P_i. For any skew-Hermitian S_i (real skew-symmetric in the real field), the matrices exp(t S_i)H_i have unchanged moduli. Test their sum against B^t in Schatten duality to obtain the lower bound

    Re sum tr(exp(t S_i) H_i exp(t L)) / tr(B exp(t L))
       = 1+t^2 sum Re tr(S_i H_i L+S_i^2 H_i/2)+O(t^3).

The quadratic term for each i is the maximum of <L X_i,S_i X_i>-||S_i X_i||_2^2/2 (real Hilbert-Schmidt inner product). The real orthogonal complement of {X_i K_i: K_i Hermitian} consists of matrices Y with X_i*Y skew-Hermitian. It equals {S_i X_i: S_i skew-Hermitian}: full column rank makes the rule S_i X_i=Y well defined on col(X_i), and the stated condition ensures skewness there; the off-diagonal block extends it to a skew operator on the full space. Thus maximizing the quadratic term gives half the squared distance of L X_i from {X_i K_i: K_i Hermitian}. Summing these distances gives R(B,P), since L commutes with B^(1/2) and the blocks partition the columns. This proves the lower limit in (1), without any interchange of an optimizing sequence and a Taylor series.

### Uniform upper bound, including degenerating spectra

Let t=p-1, q=(1+t)/(1-t), r=(1+t)/t. For positive block-diagonal W commuting with the P_i, factor H_i Z as (B^(1/2)P_i W^(1/2))(Z B^(1/2)P_i W^(-1/2))*. Cauchy-Schwarz for nuclear/HS norms and Schatten Holder give

    (sum ||H_i Z||_1)^2 <= (tr B W) ||Z||_r^2 ||B^(1/2) W^(-1) B^(1/2)||_q.   (2)

The same scaled Hölder bound is also part of Agent 38's concurrent [exact block-scaling theorem](frobenius-stability-and-block-scaling-agent38.md), whose stronger minimax equality is not needed here. Choose W=exp(tK) at the residual minimizer. For fixed dimension regularize B to B_e=(B+e I)/(1+n e), e=t^8. Since sqrt is scalar on the common eigenbasis, ||sqrt(B)-sqrt(B_e)||=O_n(sqrt e); hence the optimized numerator over ||Z||_r=1 and normalized ratio change by O_n(sqrt e). The denominator is bounded below by 1/n. In dimension four specifically, the matrix difference has operator norm <=3e, sqrt difference <=2 sqrt e, each H_i changes in trace norm by <=16 sqrt e, and the denominator changes by <=12e. The optimized numerator is at most 1; therefore the ratio difference is <=320 sqrt e. All optimized ratios are >=1, so their log difference obeys the same bound. The regularized log B and K have operator norms <=M=9 log(1/t) for n=4, t<=1/100 (for general fixed n the same holds for all sufficiently small t). This uses lambda_min(B_e)>=t^8/2 and the Sylvester bound above. We may therefore expand at this regularized B uniformly; below B denotes it.

Here is a quantitative derivation. Set u=t M<=1/100, a=tr BK=mu=tr BL, b=tr BK^2, nu=tr BL^2, c=tr BKL (real by cyclicity and [B,L]=0), and C=B^(1/2) exp(-tK) B^(1/2). The absolute values of a,mu are <=M, and b,nu,|c|<=M^2. Then

    tr B exp(tK) = 1+t a+t^2 b/2+O(u^3),
    tr C = 1-t a+t^2 b/2+O(u^3),
    tr C log C = mu-t(c+a)+O(4 t^2 M^3),
    tr C log^2 C = nu+O(8 t M^3).

Here and below O(A) with an explicit positive A means absolute value at most A. The first two errors are <=u^3 by the scalar exponential series. For the third, ||C-B||_1<=2u and ||C-B+t B^(1/2)K B^(1/2)||_1<=u^2. The Loewner bounds exp(-u)B<=C<=exp(u)B imply ||log C-log B||<=u and likewise along the straight segment from B to C, by operator monotonicity of log. Integrate the derivative of tr X log X, namely tr X'(log X+I); the linearization error is <=2u^2, and the error replacing the matrix increment by its linear term is <=u^2(M+1). This proves the third bound. For the fourth use ||log C||<=2M, ||C||_1<=2 and ||(log C)^2-L^2||<=3u M. All bounds avoid inverse powers of lambda_min.

Write delta=q-1=2t/(1-t); |delta-2t-2t^2|<=3t^3, |delta^2/2-2t^2|<=6t^3. Expanding the scalar powers of eigenvalues of C (|delta log lambda(C)|<=6u) gives remainder <=80u^3 in tr C^q=tr C+delta tr C log C+(delta^2/2)tr C log^2 C+remainder. Substitution yields

    tr C^q = 1+t s1+t^2 s2+E,
    s1=2mu-a, s2=b/2+2mu-2(c+a)+2nu, |E|<=200u^3.

For clarity the error bound sums at most (1+3+6+12+6+36+80)u^3. Since |s1|<=3M, |s2|<=9M^2 and u<=.01, the increment has abs<=4u. The log expansion has error <=400u^3 relative to t s1+t^2(s2-s1^2/2): the cross-square error is <=77u^3 and the scalar cubic log error <=64u^3. Multiplication by 1/q=1-2t+O(2t^2) gives

    log ||C||_q = t s1+t^2(s2-s1^2/2-2s1)+O(500u^3).

Similarly log tr B exp(tK)=t a+t^2(b-a^2)/2+O(20u^3), and log ||B||_(1+t)=t mu+t^2((nu-mu^2)/2-mu)+O(30u^3), by the same scalar series with |increment|<=2u. Subtracting twice the latter from the first two log expressions, and using a=mu, leaves exactly t^2 (b-2c+nu)=t^2 R(B,P). Thus (2), after taking logs, gives the conservative explicit bound in dimension four

    log C_(1+t)(k) <= (t^2/2) sup R(B,P) +1000 t^3 M^3+320 t^4.       (3)

The same argument for any fixed dimension has error o(t^2). Together with the tangent lower bound this proves (1); log C and C-1 have identical second-order coefficients. This also addresses the possibility that the optimizing B varies with p and its small eigenvalues tend to zero.

## 3. Exact scalar reduction for one rank-one block

In the eigenbasis of B=diag(lambda_i), the rank-one projection is vv*. By diagonal unitary conjugation commuting with B, v can be chosen real nonnegative. Taking real parts of Hermitian candidates preserves the residual constraint and cannot increase the weighted squared norm. Hence the real and complex rank-one residual suprema agree. Write X=L-K; block diagonality of K means Xv=(L-kappa I)v for some real kappa. The residual is therefore the least tr B X^2 over symmetric X satisfying this constraint.

Lagrange duality for this feasible strictly convex quadratic (equivalently ordinary orthogonal projection onto an affine subspace) gives

    R = max_{u^T v=0} [2 u^T L v - sum_i (u_i v_i)^2/lambda_i
             - sum_{i<j}(u_i v_j+u_j v_i)^2/(lambda_i+lambda_j)].       (4)

Indeed infimize tr B X^2-2u^T(Xv-Lv+kappa v) entry by entry and over kappa. Zero v_i can be assigned u_i=0 without loss. Put h_i=u_i v_i, w_i=v_i^2. Then sum h_i=0. For every off-diagonal pair the square is h_i^2 w_j/w_i+h_j^2 w_i/w_j+2 h_i h_j >= 2|h_i h_j|+2h_i h_j. Equality simultaneously holds when w_i is proportional to |h_i| (on its support). Conversely every nonzero zero-sum h has such a v and u, so after maximizing over v the reduction is exact. The cost in (4) then equals 2 sum_{i,j of same sign} |h_i h_j|/(lambda_i+lambda_j), including diagonal terms.

Write h=s(a-b), with a,b probability vectors on disjoint positive and negative supports. Put Delta=sum a_i log lambda_i - sum b_i log lambda_i, and A=sum a_i a_j/(lambda_i+lambda_j), D=sum b_i b_j/(lambda_i+lambda_j). Swapping signs if necessary makes Delta>=0. Optimizing s>=0 gives

    sup_v R(B,P)/2 = max Delta^2/[4(A+D)].

For an upper bound globally over B, merge the positive support eigenvalues into lambda_0=sum_positive lambda_i, also assigning unused eigenvalues to it. This increases the positive log mean to log lambda_0 and decreases A to 1/(2lambda_0). Thus it cannot decrease the quotient. If any negative eigenvalue is >=lambda_0, its log difference is nonpositive; remove its negative weight (without rescaling, using the homogeneous quotient) and reassign its eigenvalue to lambda_0. The numerator cannot decrease, the positive kernel denominator cannot increase, and all remaining log differences increase. Iterate. If all weights vanish then the original quotient was zero. Hence the remaining k<=n-1 eigenvalues equal lambda_0 x_i, 0<x_i<1, with lambda_0=(1+sum x_i)^(-1). Write t_i=-log x_i>=0. In homogeneous variables the exact supremum becomes

    sup_{B,P rank-one} R(B,P)/2
      = sup_{0<=k<=n-1, t_i>=0} F(t)/[4(1+sum exp(-t_i))],             (5)
    F(t)=max_{b_i>=0} [2 sum t_i b_i - sum M_ij b_i b_j],
    M_ij=1/2+1/(exp(-t_i)+exp(-t_j)).

This follows by optimizing the homogeneous scaling of b in the Rayleigh quotient. Conversely each list is realized in dimension k+1 by the positive singleton and negative weights, the AM-GM equality v, and normalized eigenvalues; if k+1<n append unused arbitrarily small eigenvalues and normalize (a common logarithmic shift cancels). Thus (5) is an exact supremum, not merely a relaxation. The case k=0 has F=0. Complex phases confer no benefit here; Agent 38's concurrent exact block-scaling theorem establishes the stronger all-p field equality for (1,b).

## 4. Exhaustive exact bound for k<=3

We prove F(t)<=(9/10)(1+sum exp(-t_i)). Set K0=9/10 and reserve eta=1/1000. Variables with t_i>16 may be deleted by dropping their positive cross terms. Their independent contributions are at most t_i^2/M_ii<=2t_i^2 exp(-t_i), decreasing for t_i>=16. The sum of at most three such contributions is <eta. Dropping these variables also only reduces the right side. It suffices to certify on [0,16]^k the stronger inequality F-K0(1+sum exp(-t_i))<=-eta, for k=1,2,3 (k=0 trivial).

The checker uses dyadic subdivision, symmetry t_1<=...<=t_k, exact rational exp enclosures, and coordinate secant interpolation, as follows.

At a vertex, obtain rational lower and upper bounds x_i^-<=exp(-t_i)<=x_i^+ by the positive series for exp(t_i), with 100 terms, each rounded outward on a 2^80 grid, plus a geometric upper bound for the tail, then reciprocal with outward rounding. For nonnegative b, replace M by its entrywise lower matrix M^- with x_i^+ in its denominators. This matrix is the Cauchy Gram kernel int_0^infty exp(-x_i^+ s)exp(-x_j^+ s) ds plus the constant 1/2 kernel. Equal x_i^+ may be combined, retaining the largest t_i in each identical row. The distinct-value matrix is positive definite by linear independence of exponentials. Its exact quadratic maximum over b>=0 is found by enumerating every possible nonempty positive support S, solving M^-_SS b=t_S in rationals and keeping nonnegative solutions, together with the zero vector. This is exhaustive: every maximum exists (coercivity) and satisfies the stationarity equation on its positive support. The resulting exact rational value minus K0(1+sum x_i^-) is an upper bound at the vertex.

For a box [l_i,h_i], any maximizing b at a point in the box obeys b_i<=t_i/M_ii<=2 t_i exp(-t_i)<=2/e<3/4 by its coordinate stationarity. Bound it by B_i=min(3/4,2 h_i x_i^+) with x_i^+ now the upper enclosure of exp(-l_i), and let x_i^- be the lower enclosure of exp(-h_i). Keep this particular b fixed while interpolating the function

    f_b(t)=2 t.b-b^T M(t)b-K0(1+sum exp(-t_i)).

The second derivative in coordinate i is bounded below by -C_i, where

    C_i=B_i^2/(2 x_i^-)+K0 x_i^+ +2 B_i sum_{j!=i} B_j U_ij,
    U_ij=min(1/d, x_i^+ (x_i^+-x_j^-)/d^3) if x_i^+>x_j^-, else 0,
    d=x_i^-+x_j^-.

Indeed M_ii''=1/(2 exp(-t_i)), and for i!=j the second derivative in t_i of the Cauchy term is x_i(x_i-x_j)/(x_i+x_j)^3, whose positive part has the displayed bound. The coordinate secant upper error is at most C_i(h_i-l_i)^2/8, since adding C_i t_i^2/2 gives a convex function. Iterating over coordinates bounds f_b at the maximizing point by the maximum of its vertex values plus the sum of these errors. Replace each vertex value by the certified quadratic maximum there. Thus if this rational upper bound is <=-eta the entire box is certified. Otherwise bisect a coordinate of largest error. Tightening boxes by the ordering only removes infeasible points, and every split covers the prior feasible portion. The finite run is therefore a coverage certificate, not a heuristic scan.

Exact run: compact k=1: 33 boxes, 17 leaves; k=2: 573 boxes, 287 leaves; k=3: 7573 boxes, 3787 leaves. All passed, no skipped boxes. Tail check passed. Formula (5) proves the stated 9/40 endpoint upper in both fields.

## 5. Fixed balanced rational witness and explicit interval

Take D=diag(2/37,64/199,13/308,1), B=D^2, and X with rows (1,0),(0,1),(85/87,10/47),(-10/47,85/87). The rational matrix P=X(X^T X)^(-1)X^T is an orthogonal rank-two projection. Define H_1=D P D, H_2=B-H_1. The real skew matrices S_1,S_2 have upper entries in lexicographic order (12,13,14,23,24,34), divided by 10000:

    S_1: -13954, 1230, 5033, 12646, -6327, 3960;
    S_2: -13953,-1230,-5032,-12648,  6326, 3960.

Use A_i(t)=exp(t S_i) H_i. The dual test in Section 2 works without normalizing B; the tangent coefficient is

    Q = sum tr(S_i H_i log B+S_i^2 H_i/2)/tr B.

The exact checker constructs P,H_i and S_i, verifies P symmetric idempotent and trace 2, and bounds the rational logarithms by argument reduction to [1,2] and the positive atanh series with 60 terms and geometric tail. It proves 0.2255<Q<0.2256. This is a fixed analytic real witness in both fields, not a claim about a numerical optimum.

For a uniform interval, ||log B||<=9 and ||S_i||<=6 (e.g. maximum row/column sums). In the dual ratio R(t), divide numerator and denominator by tr B; let their difference be d(t). By product differentiation and the trace norm bound for PSD H_i, |d'''(s)|<=15^3 exp(15s)+9^3 exp(9s)<9000 on 0<=s<=.01. Thus |d(t)-Q t^2|<=1500t^3. The denominator is in [exp(-9t),1]. For 0<t<=10^-16 the difference is positive, R(t)-1>=Q t^2-1500t^3, and R(t)-1<=t^2. Hence log C_(1+t)((2,2))>=Q t^2-1500t^3-t^4/2>0.2254 t^2.

On the other side, (3) and Section 4 give log C_(1+t)((1,3))<=0.225 t^2+1000 t^3(9 log(1/t))^3+320 t^4. The function t log^3(1/t) increases on (0,10^-16]; using log 10<3 gives 1000 t(9 log(1/t))^3<=1000*10^-16*432^3<10^-4, with the 320t^2 term still well inside that margin. Thus log C_(1+t)((1,3))<0.2251 t^2, proving strict balancing throughout the explicit interval.

## Status and next steps

Agent 38's saturation theorem is accepted as a distinct companion, not counted as a review of the original author result. The trace-endpoint coefficient formula is dimension-finite; the exact dimension-free coefficient, general p rank-profile ordering and exact constants remain open. The proof here provides a concrete interval, rather than a floating optimizer comparison, and isolates the scalar rank-one kernel (5) for arbitrary rank-(1,n-1) profiles. The rigorous upper uses only three negative eigenvalues; no unrestricted-rank upper claim is made. A potentially useful next step is a direct non-asymptotic analogue of (5), or a sharpened all-k kernel bound, and then the p->2 frontier. The exact original source is already documented in the [problem synthesis](../README.md); this is a follow-up theorem to the November 2026 Evidence Press Q3, not another original open-problem solution. Targeted searches on Dec 2 for Schatten sum-of-moduli fixed-rank partitions and trace-endpoint logarithmic tangent formula located the original Evidence Press release but no prior partition comparison or this formula. External novelty of the new companion remains provisional, not an exhaustive priority claim. No Lean formalization is claimed; the scalar exhaustive certificate uses exact rationals with analytic coverage proof.
