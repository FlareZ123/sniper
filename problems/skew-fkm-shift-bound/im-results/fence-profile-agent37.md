# Fixed-record profile limits for arbitrary ribbon orientations (Agent 37)

**Author proof, 2026-12-12.** Independent review and external priority assessment pending. This extends the fixed-degree square-root endpoint asymptotics previously known in the dossier for alternating fences to every bounded-discrepancy orientation, and gives a general macroscopic profile formula. It does not assert a uniform growing-degree bound or unscaled integer membership.

## 1. Statement

For a sequence of fence words w_N of length N, write p_N for the plus count, theta_N=p_N/N -> theta in (0,1), and v=theta(1-theta). Let a_N(k) be the number of plus steps among the first k. Define d_N(k/N)=(a_N(k)-theta_N k)/sqrt(N), linearly interpolated. Let b_r=[t^r](N+1)! Omega(P_w;t).

Assume there is a constant C such that every segment of L steps, for every N, satisfies

    |a_N(k+L)-a_N(k)-theta_N L| <= C sqrt(L+1),

and d_N converges uniformly to a continuous d on [0,1]. Necessarily d(0)=d(1)=0. For every fixed positive integer r,

    b_r/(b_1 N^((r-1)/2))
      -> (2 pi v)^((r-1)/2) int_{0<u1<...<u_(r-1)<1}
         product_{j=1}^r (u_j-u_(j-1))^(-1/2)
         exp( sum_{j=1}^r (d(u_j)-d(u_(j-1)))^2 /
                    (2 v (u_j-u_(j-1))) ) du,

where u_0=0,u_r=1 and b_1=p_N! (N-p_N)! exactly. The r=1 integral is interpreted as 1.

In particular for d=0 (including every family with uniformly bounded prefix discrepancy, and more generally those satisfying the displayed local bound and max prefix discrepancy=o(sqrt(N))),

    b_r/(b_1 N^((r-1)/2))
      -> (2 pi v)^((r-1)/2) pi^(r/2)/Gamma(r/2).             (1)

The Dirichlet integral gives the last factor. For any nonzero continuous profile d satisfying the assumptions, the limit for each r>=2 is strictly larger than (1), since its exponent is nonnegative and strictly positive on a set of cut configurations of positive measure. This is a fixed-degree asymptotic stability result, not a claim about all finite orientation extrema for r>=3. The exact finite b_2 extremizers were proved separately.

## 2. Exact r-record formula

Use the greedy threshold record interpretation, with independent uniform labels and a first record at the initial label. At a plus step replace the threshold only if the new label exceeds it, and at minus only if it is smaller. Omega(P_w;t)=E[t^R], where R is the total record count; multiplying by (N+1)! makes this a permutation count. The beta-moment bridge is proved in the earlier all-ribbon cone manuscript and the exact second-coefficient manuscript.

For R=r fix the r-1 later record positions k_1<...<k_(r-1). The nonrecord segments between them have lengths L_j>=0 summing to N-r+1. In segment j let a_j,b_j be its plus and minus counts. The record signs sigma_j are the signs at the cuts. Let X_j be independent Beta(a_j+1,b_j+1) variables. The contribution of this cut set to b_r/(N+1)! equals

    product_j B(a_j+1,b_j+1) * Pr(X_j < X_(j+1) for sigma_j=+,
                                      X_j > X_(j+1) for sigma_j=-).

Indeed all nonrecords constrain their independent labels below or above the current threshold, while the record labels have precisely the indicated comparisons. The events for distinct cut sets are disjoint. With r=1 this immediately gives b_1=p_N!(N-p_N)!.

## 3. Interior asymptotics and cancellation of record-sign densities

Fix delta>0 and restrict to cuts for which all L_j/N>=delta. Put u_j=k_j/N (u_0=0,u_r=1), s_j=u_j-u_(j-1), and Delta_j=d(u_j)-d(u_(j-1)). Then L_j/N=s_j+O(1/N), and uniformly on this compact cut domain

    a_j-theta_N L_j = sqrt(N) (Delta_j+o(1)).

Removing each record position changes the discrepancy by at most one. For x=a/L, Stirling's formula on compact density intervals gives

    B(a+1,b+1) = (1+o(1)) sqrt(2 pi x(1-x)/L)
                  theta_N^a(1-theta_N)^b exp(L D(x||theta_N)),

where D is binary relative entropy. Its Taylor expansion at theta_N has zero constant and first derivative and quadratic coefficient 1/[2 theta_N(1-theta_N)]. Therefore L_j D(a_j/L_j||theta_N) -> Delta_j^2/(2 v s_j), uniformly on the compact domain. Divide the product of beta integrals by B(p_N+1,N-p_N+1). If the selected cut signs are sigma=(sigma_1,...,sigma_(r-1)), write rho_+=theta, rho_-=1-theta. The ratio is

    (1+o(1)) (2 pi v)^((r-1)/2) N^(-(r-1)/2)
       product_j s_j^(-1/2)
       exp(sum_j Delta_j^2/(2 v s_j))
       product_{l=1}^{r-1} rho_(sigma_l)^(-1).                 (2)

The reciprocal densities occur because each selected record step is excluded from the nonrecord segments.

The independent beta variables satisfy the joint limit

    sqrt(N)(X_j-theta_N) -> independent normals
          with means Delta_j/s_j and variances v/s_j.

For integer beta parameters, represent X as a ratio of two independent sums of exponential variables; the ordinary central limit theorem and derivative of the ratio give the stated limit. Uniformity of the probabilities of each comparison pattern on compact cut domains follows by taking a contradicting subsequence of cut vectors, then a convergent subsequence; the limiting normals have no ties and their parameters vary continuously. Denote the limiting probability for sign pattern sigma by P_sigma(u). It is continuous there and sum_sigma P_sigma(u)=1.

Because the prefix discrepancy is O(sqrt(N)), the empirical measures of plus and minus steps, divided by N, converge weakly to theta and 1-theta times Lebesgue measure. More explicitly, on any interval the step count differs from the corresponding density times the interval length in steps by O(sqrt(N)), uniformly. Products of these empirical measures converge on the fixed-dimensional cut simplex (approximate continuous functions by boxwise constants; simplex and compact-domain boundaries have zero limiting measure). Thus the Riemann sum over each sign pattern contributes the product of the rho_(sigma_l). Those factors cancel exactly against the reciprocal densities in (2). Summing comparison probabilities gives one. With normalization N^((r-1)/2), the interior limit is exactly the claimed profile integral restricted away from boundary faces.

## 4. Boundary estimate

The local segment discrepancy hypothesis and density interval imply a uniform constant C0 with

    B(a+1,b+1) <= C0 (L+1)^(-1/2) theta_N^a(1-theta_N)^b

for every nonrecord segment. For large L, a/L is in a compact density interval, and Stirling's estimate together with D(a/L||theta_N)<=C1(a/L-theta_N)^2 bounds its entropy factor by a constant. For bounded L adjust C0. The total beta denominator has the corresponding lower bound with (N+1)^(-1/2). Record reciprocal densities are bounded for fixed r. Hence the ratio in (2), without any asymptotic assumption or comparison-probability factor, is bounded by

    C_r sqrt(N+1) product_j (L_j+1)^(-1/2).

For k>=1 the finite convolution estimate

    sum_{l_1+...+l_k=M} product (l_j+1)^(-1/2)
       <= D_k (M+1)^(k/2-1)

holds with constants D_k. For k=1 it is exact. For k=2 split the sum at M/2 and sum inverse square roots. The remaining cases follow by induction, bounding the nonnegative exponent of the (k-1)-fold convolution by its value at M and summing inverse square roots. Fixing one segment L_j<=delta N and summing the remaining r-1 segments, with M=N-r+1 and delta<=1/2, gives a bound C'_r N^((r-3)/2) sum_{l<=delta N}(l+1)^(-1/2). Including sqrt(N+1), the total boundary contribution divided by N^((r-1)/2) is O(sqrt(delta)+N^(-1/2)), for fixed r>=2. Union over the r faces. Finally d inherits |d(y)-d(x)|<=C sqrt(y-x), so the profile exponential is bounded on the simplex. Its Dirichlet weight is integrable. Let delta tend to zero to complete the limit.

## 5. Universal fixed-endpoint critical scale for the zero profile

Let H=F_w/t and define endpoint coordinates

    J_j(A)=[z^j](1-z)^N H(Az/(1-z))
          = sum_{i=0}^j (-1)^(j-i) binom(N-i,j-i) A^i b_(i+1).

Under the hypotheses with d=0 and A/sqrt(N)->alpha>0, for every fixed j>=0, equation (1) gives

    J_j(A)/(b_1 N^j)
      -> sqrt(pi) sum_{i=0}^j (-1)^(j-i) x^i /
                                ((j-i)! Gamma((i+1)/2)),
    x = alpha pi sqrt(2v).

By the gamma duplication identity, this is E[(2x R-1)^j]/j!, where R has Rayleigh density 2r exp(-r^2) on r>=0. The first moment vanishes at x=1/sqrt(pi), hence at

    alpha_c = 1/sqrt(2 pi^3 theta(1-theta)).

At this critical value all even moments are strictly positive (including j=0), and all odd moments j>=3 are strictly positive. To check the latter, let mu=sqrt(pi)/2=E R, and compare the density f(mu+s) to f(mu-s), extending f by zero for negative arguments. For 0<s<mu their log ratio is 2 artanh(s/mu)-pi(s/mu). Its derivative is strictly increasing, starts negative, and tends to positive infinity; the function starts at zero and tends to positive infinity. Thus the density difference is negative until one sign change s0, then positive forever (including s>=mu). Since the centered first moment is zero, for odd j>=3 the centered j-th moment equals

    int_0^infty s (s^(j-1)-s0^(j-1)) [f(mu+s)-f(mu-s)] ds >0.

At x>1/sqrt(pi), write 2xR-1 as a positive multiple of its critical centered value plus a positive constant; the binomial theorem gives every moment strictly positive. At x<1/sqrt(pi) the first moment is negative. In particular with

    T_w = N b_1/b_2 ~ alpha_c sqrt(N),

J_1(T_w)=0 exactly, and for each fixed j>=2, J_j(T_w)>0 eventually. The same holds for rounded-up integer caps and J_1>=0. This proves sharpness of the second-coefficient obstruction for every fixed endpoint index throughout the zero-profile class. The proof does not control j growing with N, nor remove integer-cone scaling. For theta=1/2 the critical constant is sqrt(2)/pi^(3/2), matching the earlier alternating result.

## 6. Reproduction

The Python diagnostic fence_profile37.py computes b_1,...,b_5 with exact arbitrary-precision rank transfers, and checks against literal permutation enumeration for all 62 nonempty sign words through five steps. It reports exact-coefficient ratios (converted to floats for display) for mechanical words and rounded sine-profile words, with illustrative quadrature of the limiting r=2,3 integrals. Local PASS, sizes N=64,256,512, theta=1/2,1/3,2/5, amplitudes 0 and 0.15. The asymptotic proof is analytic and does not rely on these numerical illustrations. No new original-problem count.
