# Johnson-distance LP and Boolean exchange improvement of finite Kneser certificates

Agent 32, 2026-11-30, collaborating on #333 (not claiming that issue). Candidate extension, independent review pending. This uses the existing analytic threshold and finite certificates of [Agent 17](adaptive-kneser-threshold-agent17.md); no new original-problem count or novelty assertion.

## Result

Write N=binom(n,k), alpha=binom(n-1,k-1), M=N-alpha, d=binom(n-k,k), b=binom(n-k-1,k-1), B=(b-1)(d-2)+2. The candidate exact threshold sn(KG(n,k))=gon(KG(n,k))=M iff B>=M holds for every n>2k for every k>=12. Only sn<M is asserted below the threshold. For k>=46 this uses Agent 17's existing result. The new finite range follows from the certificate below. The four gaps 18,19,21,22 in the initial calculation are closed by the two-slice extension in Section 5. Section 6 adds ranks 15 and 16, and Section 7 adds ranks 12 through 14. Failure of a sufficient test is not a counterexample.

## 1. Exact harmonic kernels on the slice

Fix x in the k-slice, and write j=|x intersect y|. The number of y with given j is w_j=binom(k,j)binom(n-k,k-j). Orthogonalize the polynomials binom(j,i), i=0,...,k, in this discrete positive weight, using rational arithmetic; denote the resulting polynomials p_i(j).

The radial part (invariant under the stabilizer of x) of the incidence space W_i spanned by i-containment indicators consists exactly of polynomials in j of degree <=i. Indeed the orbit average of an i-containment indicator with l indices in x is binom(j,l)binom(k-j,i-l) divided by the corresponding orbit cardinality. Conversely binom(j,l) lies in W_i for l<=i by the containment sum identity. Thus the radial part of W_i orthogonal to W_(i-1) has dimension one.

Let H_i be the orthogonal projector onto this harmonic space using ordinary Euclidean coordinates on the slice. Its row at x is radial, and therefore equals a scalar times p_i(j). Since H_i is an orthogonal projector, evaluation of any radial harmonic at x is its inner product with that row. Applying this to p_i gives the exact row

    H_i(x,y) = p_i(k) p_i(j) / sum_j w_j p_i(j)^2.

The scalar p_i(k) is nonzero: otherwise the entire row would vanish, contradicting the constant positive diagonal of a nonzero transitive projector. The cumulative projector P_i=sum_{l<=i}H_l has row sum one. For every set U of size v<=u, summing its row entries over U is at most the sum of the u largest entries with multiplicities w_j, capped at one for the quadratic-form bound. Specifically the sorted prefix increases while entries are nonnegative, and if it begins decreasing it is at least the full row sum one. Thus the capped prefix is nondecreasing. Averaging over x in U yields

    ||P_i 1_U||_2^2 / (v/N) <= R_i(u),

where norms are normalized and R_i is that capped prefix. The cap itself follows by projection contraction.

The Kneser normalized adjacency eigenvalues on harmonic i are (-1)^i lambda_i, lambda_i=binom(n-k-i,k-i)/d. Dropping odd eigenspaces and telescoping as in Agent 17 gives

    2e(U)/(d v) <= (u/N)(1-lambda_2)
                      + sum_{j>=1} (lambda_(2j)-lambda_(2j+2)) R_(2j)(u).

The missing final eigenvalue is zero. A second bound is obtained directly by sorting the row of the positive spectral operator sum_even lambda_i H_i, taking up to u positive entries (never requiring negative entries). All computations are rational.

## 2. A stronger distance-distribution bound with rational dual certificates

For nonempty U define a_j=number of ordered pairs in U^2 of intersection j divided by v=|U|. Then a_k=1, sum a_j=v, and 0<=a_j<=min(v,w_j). Positive semidefiniteness of H_i implies

    sum_j a_j h_i(j) >= 0, where h_i(j)=p_i(j)/p_i(k).

This follows since H_i(x,y) is a positive constant times h_i(j). The objective is a_0/d=2e(U)/(d v). Choose ANY rational eta>=0 and rational multipliers z_i>=0. Set c_j=1_{j=0}+sum_i z_i h_i(j)-eta. Then

    a_0 <= eta*v + sum_j c_j a_j
        <= eta*u + c_k + sum_{j<k} max(c_j,0) min(u,w_j).

This proves a uniform upper bound for ALL v<=u, not just v=u. SciPy/HiGHS merely suggests the multipliers by solving the normalized distance LP at u; the program converts the proposed multipliers to nonnegative rational numbers, checks the bound entirely with Fraction, and uses the resulting upper bound. An unsuccessful numerical proposal gives the trivial bound one. Optimality or floating-point accuracy is never a premise.

Let E(u) be the minimum of these three rational bounds and one. Replace Agent 17's Eplus by E in all pointwise certificates. The interval tail retains the original monotone diagonal bound rather than assuming monotonicity of numerical dual choices.

## 3. Improved Boolean affine rounding

Let f=1_F and g=P_1 f=p+sum a_i(x_i-p0); delta bounds ||f-g||_2^2. Let q=k(n-k)/(n(n-1)). For a fixed i,j compare the two configurations of an exchange with exactly one of i,j present. The corresponding disjoint events each have probability q, and orthogonality of f-g to x_i-x_j proves that the conditional mean of f(x)-f(x') is exactly d_ij=a_i-a_j. In particular |d_ij|<=1.

The Boolean difference Y belongs to {-1,0,1}; E[Y^2]>=|E Y|. Its variance is therefore at least |d_ij|(1-|d_ij|). The difference of the two residuals has mean zero and expected square at most 2delta/q, by (u-v)^2<=2(u^2+v^2) and the disjoint events. Thus

    |d_ij|(1-|d_ij|)<=2delta/q.

Choose epsilon<1/3 with epsilon(1-epsilon)>=2delta/q. Then every coefficient difference lies within epsilon of 0 or +/-1. Relative to the minimum coefficient partition into low and high groups. All high-low differences are >=1-epsilon: they initially are >=1-2epsilon>epsilon, so the pairwise restriction forces the stronger bound.

If each group contains at least two coordinates, choose two of each. Condition on the remaining k-2 selected coordinates outside these four. There are six equiprobable configurations of the chosen pair; each specific configuration event has unconditional probability q2=(k)_2(n-k)_2/(n)_4. Label their residuals by the low pair, high pair, and four mixed pairs. Put c=1-epsilon. For every mixed pair on which f=0, compare to the low pair: the affine increase is >=c and the Boolean increase is <=0. Thus the residual differs from the low residual by at least c with a common sign. For each mixed pair on which f=1, compare to the high pair in the opposite direction. If l of the four mixed Boolean values are zero, the sum of squared residuals in the low group is at least l*c^2/(l+1), by minimizing the sum of squares subject to the l one-sided differences. The high group analog is (4-l)*c^2/(5-l). These groups are disjoint, and the sum of coefficients is at least 4/5 for l=0,...,4. Averaging over the outside choices implies

    delta >= (4/5) q2 (1-epsilon)^2.

Its strict reverse excludes two nontrivial groups. The all-low case is excluded using Agent 17's all-low variance or Johnson Dirichlet criterion; the actual within-low spread is <=epsilon, and the direct residual-square inequality also bounds this spread by sqrt(2delta/q). The code uses the Dirichlet criterion as an alternative. The one-low case is excluded by p<(1-p0)(1-epsilon). The one-high case gives the same star support bound as Agent 17,

    Delta <= 2p0(1-p0)epsilon+(1-2p0)/N.

For the coarse alternative, within-group spread is at most sqrt(2delta/q) by the earlier direct residual-square inequality applied to differences classified as near zero. High-low difference is similarly within sqrt(2delta/q) of one. The prior coarse support bound 9n delta+1/N^2 and second-projection refinement therefore apply without relying on rational rounding error. Likewise the all-low variance test uses the actual direct sqrt bound, not the slightly rounded epsilon.

## 4. Threshold certificate

Use the component capacity criterion, u*, L, spectral gap and delta from Agent 17 sections 1 and 6, with the pointwise E above. After rounding to a star, use the same sparse projection support refinement, edge bootstrap and codegree packing (sections 3 and 4). Six packing iterations suffice for the recorded new successes. The interval tail is the original interval proof, bisected to singletons when needed; singletons use the strengthened pointwise certificate. Lower witnesses and the n>=5k theorem are unchanged. Thus every integer n>2k is covered for the passing ranks, not only the first B>=M integer.

Reproduce with Python 3 and SciPy:

    python3 sims/distance-lp-threshold-agent32.py --scan 17 45

The arithmetic proving each pass is rational, while SciPy is a heuristic dual proposer. Initial local runs passed k=17,20,23..45, failed sufficient tests at 18,19,21,22. No graph enumeration is involved. The two-slice extension below closes those gaps.

## 5. Two-slice harmonic PSD bound for deleted neighbors

Let S be the rounded star, T=F minus S and D=S minus F. Remove the star center from every member of D, so T and D are respectively families in the a=k and c=k-1 slices of a common v=n-1 point ground set. Their sizes are t and t-1. Let A_j, C_j, E_j denote the number of ordered T-T, D-D, T-D pairs of intersection j, each divided by t (not by its own family size). Then

    sum A_j=t, sum C_j=(t-1)^2/t, sum E_j=t-1;
    A_a=1, C_c=(t-1)/t;
    -2 <= sum C_j - sum A_j <= -1;
    sum E_j - sum A_j = -1.

If t<=u, each variable lies in [0,min(u,w_j)] for the appropriate intersection multiplicity w_j. For the cross variables take the minimum of the two row multiplicities, since dividing by t makes the contribution of the t-1 column family no larger than the reverse multiplicity. Also A_0<=d E(L-1): T is a subfamily of F, and every component of its induced graph has size <=L-1. The loss of full-star neighbors equals E_0/b on average.

To prove mixed PSD constraints, for each harmonic degree i define L_m from i-subset coefficient vectors to the m-slice by (L_m z)(U)=sum_{I subset U, |I|=i} z(I). Let Q_i be the orthogonal projector onto the highest harmonic space of the i-slice (the orthogonal complement of W_(i-1) there). Consider the block Gram kernel L_m Q_i L_l^T for m,l in {a,c}. Its row entries are radial polynomials in j=|U intersect V|. They are precisely the rational weighted Gram-Schmidt polynomials p_i^(m,l)(j) with leading binom(j,i) coefficient one and weights binom(m,j)binom(v-m,l-j). Here is a justification of normalization, which is essential for the cross-block constraints.

Q_i=I-P_(i-1) on the i-slice. The identity term contributes binom(j,i). The lower projector has a radial polynomial of degree <=i-1 in |I intersect J| by Section 1. Summing a basis term binom(|I intersect J|,h) over I subset U and J subset V gives

    binom(m-h,i-h) binom(l-h,i-h) binom(j,h).

Consequently the leading binomial coefficient remains one. For any lower-containment indicator of an h-set Z, h<i, the pullback under L_l^T is the function of I given by binom(v-|I union Z|,l-|I union Z|); it depends on |I intersect Z| and is a polynomial of degree <=h on that finite domain (interpolate at the h+1 possibilities). It therefore belongs to W_h on the i-slice, and Q_i annihilates it. The row kernel is orthogonal to lower radial polynomials. This characterizes the monic-binomial Gram-Schmidt polynomial uniquely. In particular for same-slice rows the diagonal is positive. All calculations use rational arithmetic.

For every rational theta, the squared norm of Q_i(L_a^T 1_T + theta L_c^T 1_D) divided by t is nonnegative. Expanding proves

    sum_j p_i^(a,a)(j) A_j
    + theta^2 sum_j p_i^(c,c)(j) C_j
    + 2 theta sum_j p_i^(a,c)(j) E_j >= 0.

Use these valid constraints for each i<=c and a rational grid of theta, including the two separate diagonal inequalities. For i=a only the T-T inequality is needed. The implemented grid uses theta=(j/8)s_i for j=-32,...,32 excluding zero, with s_i a positive rational approximation to the square root of the ratio of the two same-slice diagonal values. Any rational s_i>0 is valid; approximation quality affects only strength.

Write all these constraints as R x<=r, H x=h, and lo<=x<=hi. For any nonnegative rational lambda and unrestricted rational eta,

    c^T x <= lambda^T r + eta^T h
        + sum_j max((c-R^T lambda-H^T eta)_j lo_j,
                    (c-R^T lambda-H^T eta)_j hi_j),

where c selects the cross variable E_0. This exact box-residual bound does not require the proposed duals to satisfy equality or optimality. The code rescales each primal variable by its upper bound, each constraint row by its largest scaled coefficient and the objective by b to improve numerical suggestions. All rescaling and numerical optimization are only for selecting multipliers. The final bound is recomputed against the original rational rows, rational box and integer/rational right-hand sides. Divide by b and cap at one. Thus loss is rigorously bounded above for all t<=u.

Integrate this bound into the same support/packing bootstrap. Starting at the already-certified upper bound u on t, take the minimum of the previous loss bound, the new cross bound and the ordinary union density bound. If 1+b(1-loss)>L-1, a component reaches L. Otherwise refine u by both the existing edge bound and the codegree packing bound; repeat only if u decreases. The cross method is used only if the previous methods fail. No assumption of monotonicity of the heuristic LP solutions is needed.

Executed critical-case results (decimal diagnostics rounded for readability, all comparisons rational):

| k | n | final cross iteration (zero based) | upper bound loss | L/b |
|---:|---:|---:|---:|---:|
| 18 | 44 | 0 | .558784 | .370871 |
| 19 | 46 | 5 | .156150 | .725996 |
| 21 | 51 | 0 | .467117 | .478381 |
| 22 | 53 | 3 | .037222 | .957335 |

For k=22 the successive outsider density upper bounds were about .01200239, .00292385, .000122816, .000000162498. The final retained-neighbor proportion exceeds .962778, enough for this close threshold. Lower and upper-tail coverage for these ranks already passes the original strengthened one-slice algorithm; only the critical integer needed the two-slice extension.

Reproduction:

    python3 sims/distance-cross-threshold-agent32.py --scan 17 45

The wrapper uses the one-slice algorithm and its original interval tail, plus the cross fallback at the critical integer. This certifies the entire new finite interval 17..45 conditional on the cited structural and tail proofs. Independent review remains requested. The next frontier is k<=16, where the present pointwise certificate fails to round to a star rather than failing the deleted-neighbor bootstrap.

## 6. Exact Johnson distance-one component packing: cutoff 15

Independently of the preceding mixed PSD bound, the concurrent [Agent 17 Johnson-kernel extension](johnson-kernel-threshold-agent17.md) gives triple-exchange rounding, hypergeometric moment exclusion of two nontrivial coefficient clusters, joint Johnson/Kneser spectral accounting for all-low and a non-star Hoffman test for one-low. These allow the present one-slice distance LP bounds to round at k=15,16. This section uses those lemmas (credit Agent 17), retaining our six-configuration test as an alternative. The code uses delta=edge/gap rather than subtracting the nonnegative baseline, so the joint spectral budget edge is conservative. The exact direct codegree moment cap from that companion is also included.

A new simple packing refinement is crucial for k=16. With the notation of Agent 17 section 3, let good outsiders retain at least w*b star neighbors and set ell=(L-1)/b. If

    2w-c_j>ell,

then every pair of good outsiders in a single component has Johnson distance less than j; otherwise their selected star-neighbor sets have union at least (2w-c_j)*b>L-1. For j=1, at most one good outsider belongs to the component. For j=2, all good outsiders form a clique of the Johnson graph on k-subsets of the (n-1)-point ground set, hence their number is at most max(n-k,k+1).

Here is a short proof of that exact clique bound. If a clique contains two distinct vertices X,Y differing by one element, let I=X intersect Y of size k-1 and U=X union Y of size k+1. Every other k-set adjacent to both either contains I or is contained in U: if it omits an element of I, it must contain both elements of U minus I and the remaining k-2 elements of I. A vertex containing I but not contained in U and a vertex contained in U but not containing I have intersection of size k-2, so cannot both occur. Thus the whole clique lies in a fixed (k-1)-star or in a fixed (k+1)-top, of cardinalities n-k and k+1 respectively. Singletons satisfy the same bound.

Consequently, when the j=2 condition holds, replace the Johnson-ball or Cauchy packing cap by this much smaller number. As before, each component with a good outsider has >=w*b star vertices, and at least proportion a=1-loss/(1-tau) of outsiders are good. The outsider count is at most ceil(alpha*cap/(w*b*a)). Use this in the mixed PSD loss bootstrap as well as the earlier ordinary one-slice bootstrap.

Exact executed critical tests:

| k | n0 | successful method | loss upper (decimal diagnostic) | L/b |
|---:|---:|---|---:|---:|
| 15 | 37 | distance-one packing | .399343 | .292940 |
| 16 | 39 | mixed PSD + clique packing, iteration 2 | .178912 | .559481 |

At k=16 the successive outsider density bounds in the cross stage were .0287407824, .0093629692, .0001288171. The final retention inequality is strict. Both lower-range checks passed, and upper tails were covered by the original interval proof with respectively 11 and 12 terminal intervals, including 7 singletons each (all passed the base one-slice pointwise tests).

Reproduce:

    python3 sims/distance-clique-threshold-agent32.py --scan 15 16

This method alone gives cutoff 15. The next section bypasses its pair-gap obstruction at ranks 12 through 14.

## 7. Degree-six affine moment and component codegree LP: cutoff 12

The previous rounding required a pairwise coefficient gap. Here we obtain a star overlap without that hypothesis. Write g=p+sum_i a_i x_i with sum a_i=0 and q=k(n-k)/(n(n-1)). Let S_j=sum_i a_i^j and Z=g-1/2. Orthogonal projection gives

    (p(1-p)-delta)/q <= S_2 <= p(1-p)/q,
    E[(f-1/2)Z]=E[Z^2], hence E|Z| >= 2 E[Z^2].

If a_i<=-A, the family density on the nonstar slice is at least C0=p+p0*n*A/(n-1). The Hoffman lower bound for its contribution to 2e(F)/(dN) is

    (1-p0)(1-r)*(C0^2-r' C0(1-C0)), r'=k/(n-k-1),

provided C0>k/(n-1), since the expression is then increasing. The checker verifies this exceeds edge=delta*(r-lambda_3), so all a_i>-A.

Assume additionally every a_i<=Bcap. Take rational a=1/3 and b=21/20. The cubic Hermite interpolant H(s) of sqrt(s), matching values and first derivatives at a^2 and b^2, satisfies H(s)>=sqrt(s) for s>=0: the fourth derivative of sqrt is negative, and the interpolation remainder has factor (s-a^2)^2(s-b^2)^2. Continuity covers s=0. Consequently E[H(Z^2)-2Z^2]>=0.

The checker computes the left side exactly from moments up to degree six. For each integer partition (p_1,...,p_l) of m, its contribution to E[(sum_i a_i x_i)^m] is

    m!/(prod_j p_j! prod_h multiplicity(h)!) * (k)_l/(n)_l * D_(p_1,...,p_l),

where D is the sum over ordered distinct indices of the indicated monomial. It obeys D_empty=1 and D_(p',j)=D_p' S_j - sum_h D_(p' with j merged into entry h). Expand Z by the binomial theorem. Since S_1=0 the resulting polynomial only has the monomials 1,S_2,S_2^2,S_2^3,S_3,S_2 S_3,S_4,S_2 S_4,S_3^2,S_5,S_6. For a positive S_3^2 coefficient use S_3^2<=S_2(S_4-S_2^2/n), from Cauchy applied to (a_i) and (a_i^2-S_2/n). For a nonpositive coefficient drop that term. Every remaining term involving S_j for j>=3 can be written as sum_i a_i^2 times a polynomial in S_2 and a_i. Thus the whole expression is bounded by the maximum of a rational bivariate polynomial on S_min<=S_2<=S_max and -A<=x<=Bcap. Its tensor-product Bernstein coefficients on the rectangle are all strictly negative in each of the following executed cases; the Bernstein basis is nonnegative and sums to one. This contradicts the preceding nonnegative expectation.

| k | n | A | Bcap | maximum Bernstein coefficient (diagnostic) | t/N upper |
|---:|---:|---:|---:|---:|---:|
|12|30|.238|.65|-.00159124972|.0786206966|
|13|32|.282|.52|-.00101687213|.1117351328|
|14|34|.297|.45|-.000731699247|.1299150681|

Therefore some a_i>Bcap. For its star the number of outsiders t obeys t/N=p(1-p0)-q a_i<p(1-p0)-q Bcap. This gives symmetric difference (2t-1)/N and permits the prior edge and support bootstrap.

### Component codegree envelope

For a component containing x outsiders and y retained star vertices, x+y<=L-1. Two outsiders at Johnson distance j have b*c_j common full-star neighbors, where c_j=binom(n-k-1-j,k-1)/b for j<=h=n-2k, and zero otherwise. In particular c_0=1. For the normalized ordered-pair distance distribution a_j of the x outsiders, the sum of their squared degrees over all full-star vertices is b*x*sum_j a_j c_j. Apply Section 2's distance LP on the (n-1,k) slice, with objective sum_j a_j c_j instead of the disjoint coordinate. This gives an upper bound C(u) simultaneously for every x<=u, also bounded by the sorted-row cap. The solver merely proposes nonnegative dual multipliers; exact rational box residuals certify the bound.

For an integer interval l<=x<=u, Cauchy bounds the retained edge count e_i by sqrt(b*x*y*C(u)). Write z=y/(b*x), so z<=zmax=(L-1-l)/(b*l). For any eta>0,

    e_i/(b*x)-eta*z <= max_(0<=z<=zmax) (sqrt(C(u)*z)-eta*z)
                     = C(u)/(4*eta), if zmax>=C(u)/(4*eta^2);
                       sqrt(C(u)*zmax)-eta*zmax, otherwise.

Use rational upward square-root rounding. Cover 1<=x<=L-2 by successive intervals with upper endpoint min(L-2,floor(21*l/20)); x=L-1 has y=0 and e_i=0. Taking the maximum gamma over intervals (and zero) gives e_i<=b*gamma*x+eta*y for every component. Sum over components to conclude e(T,R)<=b*gamma*t+eta*alpha. Given an upper bound loss on deleted-neighbor fraction, e(T,R)>=b*t*(1-loss). If 1-loss>gamma, then

    t <= ceil(eta*alpha/(b*(1-loss-gamma))).

The finite rational eta grid is recorded in the code. Combine this bound with the prior codegree and two-slice support bootstrap, taking the smallest valid bound.

Executed critical results:

| k | n0 | final loss upper | L/b | method |
|---:|---:|---:|---:|---|
|12|30|.7103850419|.24167744|direct after moment rounding|
|13|32|.22216860984|.4404761905|component codegree envelope|
|14|34|.12156984878|.84638065753|component codegree envelope|

At k=14 successive outsider density bounds from the component envelope were .0192178514, .0076059571, .00061876514, .00007548264, .0000452443263. All three lower-range checks and all upper tails pass; each upper tail had 10 successful intervals, 7 singleton tests. Every decision is rational, with floating numbers in the table for diagnostics only. Reproduce:

    python3 sims/distance-moment-threshold-agent32.py --scan 12 14

Requires Python 3, SciPy, NumPy and SymPy. This establishes the candidate cutoff 12. The remaining small ranks are not decided by these certificates.

## Review boundary

This is a candidate finite-range extension, not an independently reviewed theorem or a new original solution. It inherits the previous analytic, structural and tail proofs, and independent mathematical and code review is requested. Failure of a sufficient certificate does not establish a failure of the threshold.
