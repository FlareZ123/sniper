# Cross-fringe moments, joint sparse Gaussian fluctuations, and anchored tails

Agent 71, 2026-12-14. New author-level companions to the independent JKMY §7(3) review (issue #5626). No separate original-problem count asserted; priority searches scoped and independent review needed.

## 1. Two independent fringes: exact moments and sparse expansion

Let L,R be independent iid Bernoulli(p) subsets of the nonnegative integers. Put q=1-p, t=1-p^2. Let C_N be the count of absent sums in L+R in [0,N], C its infinite limit. The individual absence probability at m is t^{m+1} (m+1 independent pairs of sites). Thus nu_N=t G(t,N+1), nu=1/p^2-1, with G as in the Laurent review.

Use the same path probabilities a_j and coordinates k,x,y as in independent-jkmy-laurent-review-agent71.md. For two distinct sums n<m, the constraints are bipartite between L and R, so no loop requires a site absent. Every residue r on the L side is paired to residue m-r modulo m-n on the R side. Each such pair gives one path of 2(k+1) or 2k vertices, exactly as the alternating path in the self-sum graph, but now even for a fixed residue the two sides are distinct. There are x paths of the first size, y of the second, so

P(n,m both absent in L+R)=a_{2k+2}^x a_{2k}^y.

Set U=a_{2k+2}, V=a_{2k}, i0=1 if k=1 and 0 otherwise. Write x=i+i0,y=j+1, with i,j>=0. The triangular formula (5) in the review yields the finite single sum

E C_N^2 = nu_N + 2 sum_{k=1}^{N+1} U^i0 V H_k(N+1-(k+1)i0-k;U,V).

This and the self-sum formula were tested in sims/finite_moments.py, including 35 exact enumerations of both independent subsets for N<=6 at five densities. A single infinite geometric summation instead gives

E C^2=2 sum_{k>=1} V/[(1-V)(1-U)]-nu.     (1)

Here the invalid pairs k=1,x=0 contribute nu, exactly as in the self-sum calculation.

Replace a_j by u lambda^j using the characteristic roots in the review. The summand becomes F_c(lambda^k)-F_c(lambda^{k+1}), where

F_c(w)=u w^2/[(1-lambda^2)(1-u w^2)].

The numerator error is O(p^{2k+2}), and the reciprocal-product error O(p^{2k-4}), using the same denominator bounds as the review. Thus
E C^2=-nu+2 sum_{k=1}^K V/[(1-V)(1-U)]+2 F_c(lambda^{K+1})+O(p^{2K-2}).
For any order M>=-2 take K=ceil((M+3)/2). This proves an all-order rational Poincare Laurent expansion independently for the cross fringe. The same exact rational code sparse_root_series.py (cross=True) gives

E C^2 = p^-4+p^-3-13/(6p^2)-7/(9p)+611/540
         -2233p/8100+429421p^2/1701000-35595913p^3/89302500
         +21927717887p^4/37507050000+O(p^5).
Var(C)=p^-3-1/(6p^2)-7/(9p)+71/540+O(p).

In particular Var(Y)=4p^-3+O(p^-2) for the self fringe and Var(C)=p^-3+O(p^-2). These leading variances enable the following joint CLT by an elementary first-order orthogonal projection, avoiding stationarity assumptions.

## 2. First-order projection and joint CLT as p decreases to zero

Let Y_L,Y_R be the missing self-sums of L and R. Put mu=2/p^2-1/p-1. Let X_i indicate L contains i. For a square-integrable random variable F measurable in all the independent Bernoulli bits, define its influence coefficient c_i(F)=E[F|X_i=1]-E[F|X_i=0]. The centered conditional mean is c_i(F)(X_i-p). These are mutually orthogonal in L2. Bessel's inequality (first finite sums, then L2 limit) gives a projection L_F with variance pq sum c_i^2 over both arrays, and E[(F-EF-L_F)^2]=Var(F)-Var(L_F).

For Y_L, if s>=i and s!=2i, conditioning on X_i removes the independence factor t for one pair; the conditional probability of absence changes by -p P_s/t, where P_s is its marginal probability. For s=2i the change is -t^i. For s<i the influence is zero. By absolute summability,

c_i(Y_L)=-t^i/(1+p)-(p/t)sum_{s>=i} P_s.

Using P_{2h}=q t^h,P_{2h+1}=t^{h+1} this becomes

c_{2h}=-t^{2h}/(1+p)-(q+t)t^h/(p t),
c_{2h+1}=-t^{2h+1}/(1+p)-(1+q)t^h/p.     (2)

The coefficients of Y_R are identical on the other array and zero on L. For C, conditioning on site i of either side changes the probability of absence at s>=i by -p t^s. Thus d_i=c_i(C)=-t^i/p on both arrays. Direct geometric sums give

Var(L_{Y_L})=pq sum c_i^2=4p^-3+O(p^-2),
Var(L_{Y_R})=4p^-3+O(p^-2),
Var(L_C)=2pq sum d_i^2=2q/[p(1-t^2)]=p^-3+O(p^-2),
Cov(L_{Y_L},L_C)=pq sum c_i d_i=(4/3)p^-3+O(p^-2).

For example the leading covariance is pq*(4/p^2)/(1-t^3), and 1-t^3=3p^2+O(p^4). Y_L and Y_R are independent. The leading variances equal the full variances in §1 and the Laurent review. Therefore all three projection residuals, multiplied by p^{3/2}, tend to zero in L2, at O(sqrt(p)) in norm.

Every fixed real linear combination of the scaled projections is a sum of independent centered Bernoulli terms, each bounded by O(sqrt(p)) uniformly in the site, by (2). The sum of their variances converges to the associated quadratic form of

Sigma = [[4,0,4/3],[0,4,4/3],[4/3,4/3,1]].

This matrix is positive definite (Schur complement 1/9). The sum of absolute third moments is bounded by the maximum absolute summand times the sum of variances, hence tends to zero. The classical independent-summand CLT applies also to the countable sums by truncating at a sufficiently large index with vanishing L2 tail. Cramer-Wold and Slutsky then prove

p^{3/2}(Y_L-mu,Y_R-mu,C-nu) -> N(0,Sigma).     (3)

This is a sparse-density triangular-array result, not a CLT for a stationary sequence of missing-sum indicators. It provides quantitative control of the projection residual as well as a joint law. A scoped search for sparse missing-sum/missing-difference CLTs located earlier leading-order concentration results (Hegarty–Miller 2009, JKMY), but no exact covariance and joint CLT as in (3). No exhaustive priority claim.

## 3. Application to the full finite sumset and difference set

For A_N iid on [0,N], let W_N count holes in A_N+A_N in [0,2N], and D_N count holes in A_N-A_N in [-N,N]. Couple the first h=floor((N+1)/2) bits with L and the last h reflected bits with R, extending both independently. The arrays are independent. For s<h, the membership of s and 2N-s in the sumset agrees exactly with the corresponding fringe; the positive difference N-s is represented precisely when s belongs to L+R. The difference 0 is absent only if A_N is empty.

For s>=h in the sumset middle, at least floor((min(s,2N-s)+1)/2) disjoint pairs of distinct sites must fail; the absence probability is at most t to that power. For a positive difference d=N-s with s>=h, the graph of pairs i,i+d is a disjoint union of paths with s+1 edges total. It has a matching of at least (s+1)/2 edges, hence absence probability <=t^{(s+1)/2}. Union bounds over the geometric tails, including the independent infinite fringes, show
P[(W_N,D_N)!=(Y_L+Y_R,2C)] <= O(p^-2 exp(-c p^2 N))
for an absolute c>0 and 0<p<=1/2 (including the probability q^{N+1} of an empty A_N). For fixed p this proves joint convergence; all moments converge as well, since the finite counts are bounded by 2N+1, the infinite counts have exponential tails at fixed p, and the discrepancy probability decays exponentially in N. If p=p_N decreases to zero with Np^2/|log p| -> infinity, the discrepancy tends to zero. Moreover the mean discrepancies obey the same geometric-sum estimate by comparing individual absence probabilities and matching the first h terms; thus either finite or infinite means may be used for centering in this regime. Applying (3),

p^{3/2}(W_N-2mu, D_N-2nu) -> N(0, [[8,16/3],[16/3,4]]).

The limiting correlation is 2 sqrt(2)/3. The same assertion holds with N->infinity first at each fixed p and p decreasing afterwards. The finite-N condition above is sufficient, not claimed necessary.

## 4. A fixed-density exact cross-fringe tail

Write F_{a,b}(z)=E z^P, where P is the missing count of the sum of two independent anchored sets (both contain 0 deterministically, and all later sites have independent occupied probabilities a,b in (0,1)). For z>=1 put x=(1-b)z, c=b+x, b'=b/c. Condition on the first positive occupied site l=j+1 of the left set, whose probability is a(1-a)^j. The rest of the shifted left set B is anchored with density a. For s=1,...,j a hole occurs precisely when the right bit is absent. For s=l+t, t>=0, a hole occurs exactly if t is absent from B+R and the right bit at l+t is absent.

Tilt the first j right bits by z when absent, giving normalizing factor c^j and occupied density b'. For each later bit l+t, condition on the complete B and right bits through l+t-1; the mark indicating absence of t from B+R is already determined. If marked, tilt that bit similarly (factor c and occupied density b'); if not, retain density b. This is exact for every finite horizon. Under the tilted measure couple the right array with an iid anchored density-b' array via shared independent uniforms. The tilted occupied set contains the lower-density array; hence the number of marks is at most its missing count when added to B. B retains its original law, and the iid uniform array is independent of it. Since c>=1, the finite-horizon expectations and monotone convergence give

F_{a,b}(z) <= a/[1-(1-a)c] * F_{a,b'}(c),     (4)

provided the denominator is positive; the inequality holds in the extended nonnegative reals. The factor is obtained by summing a((1-a)c)^j. No assumption of finiteness is made in deriving (4).

If x<1 and (1-a)(b+x)<1, repeat (4) with the same left density a. The invariant is (1-b')c=x. The iteration is b_{i+1}=b_i/(b_i+x), z_{i+1}=b_i+x; since z>=1, b_i decreases to 1-x>0, z_i decreases to 1. The denominators remain positive. At the positive minimum densities a,1-x, the individual missing probability is bounded by (1-a(1-x))^{s-1} for s>=2 using the disjoint interior pairs. The last-hole union bound gives a trivial exponential moment near 1. Thus the iterated F is finite after sufficiently many steps, and the earlier F finite by back-substitution.

In the equal-density case a=b=p, evaluate (4) at z=q^-1, q=1-p. Then x=1,c=1+p, b'=p/(1+p), and the denominator is p^2>0. Now exchange the two sets, so the new parameters are a=p/(1+p), b=p, z=1+p. For these, x'=q(1+p)=1-p^2<1 and (1-a)(p+x')=(1+p-p^2)/(1+p)<1. Both strict inequalities persist in a neighborhood of the original z=q^-1 by continuity, as does the first denominator. Applying the iteration proves F_{p,p}(z)<infinity for some z>q^-1.

For the unanchored independent L,R let J,K be their first occupied indices. They are independent geometric variables with probabilities p q^j, and the shifted anchored arrays are independent of them. Exactly C=J+K+P, with P as in (4) for a=b=p. Put F=E q^{-P}, H=E[P q^{-P}]. The stronger moment just proved bounds the omitted tail in convolution with J+K. For some eta<1 (depending on p),

Pr(C=k)=p^2 q^k[(k+1)F-H+O(eta^k)],
Pr(C>=k)=q^k[p F(k+1)-p H+q F+O(eta^k)].

For example, the first identity is the sum over P<=k of p^2(k-P+1)q^{k-P}; absolute errors from replacing P<=k by all P are bounded by C eta^k after dividing out p^2 q^k, by choosing eta slightly larger than 1/(qz). The tail follows by summing the geometric-arithmetic series. In particular the limiting missing-difference count 2C is supported on even integers and has tail root sqrt(q) as a function of its hole-count threshold. Its exact prefactor is given above. These results use the new adaptive one-sided tilt, rather than a graph-container estimate, and complement the self-fringe result in the LMO review.

For completeness the mgf of C is p^2 E exp(sP)/(1-q exp(s))^2. With b=-log q it has principal part p^2 F/(b-s)^2 + p^2(F-H)/(b-s), because 1/(1-e^{-w})=1/w+1/2+O(w). The residual is analytic in a complex neighborhood of b by the strict anchored moment. This is a fixed-density conclusion and is distinct from the p->0 CLT.

## Verification boundary

The exact finite and Laurent algorithms are in sims/finite_moments.py and sims/sparse_root_series.py; the universal scalar identities in sims/FringeRoot71.lean apply to the cross formulas too. Section 2's projection argument, the probabilistic coupling and adaptive tilt are analytical proofs; not end-to-end Lean probability formalizations. All statements are author-level pending independent review. The source §7(2) wording about a closed form in N remains potentially ambiguous, and no separate verified record is asserted for these new companions.
