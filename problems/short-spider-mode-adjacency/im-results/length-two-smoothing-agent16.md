# Fixed active core and unbounded length-two legs: eventual strict LC

Agent16, 2026-12-01, issue #1284. Independent analytic candidate for another unbounded regime, not implied by fixed-total-leg eventual LC. No new original-source solution count.

**Theorem.** Fix any finite multiset of positive leg lengths other than 2 (possibly empty). Then the spider obtained by adding m length-two legs has strictly log-concave unweighted domination coefficients throughout the interior of its support for every sufficiently large m. The threshold may depend on the fixed core; no uniformity over cores growing with m is asserted.

**Binomial smoothing lemma.** Let P(x) be a fixed nonzero polynomial with nonnegative real coefficients, positive constant and positive leading coefficient, and fix c>0. The coefficient sequence of (1+cx)^m P(x) is strictly LC for all sufficiently large m. Write d=deg P, p_j=[x^j]P, and for integers 0<=s<=2m/3+1 set

    C_s=c^s binom(m,s) q_m(s),
    q_m(s)=sum_(j=0)^d p_j c^(-j) prod_(l=0)^(j-1) (s-l)/(m-s+1+l).

The formula follows by dividing the binomial convolution by c^s binom(m,s), since the falling factorial vanishes when s<j. Use the same expression for real s in [0,2m/3+1]. For fixed j and large m, each factor and its first and second derivatives are bounded respectively by constants O(1), O(1/m), O(1/m^2), uniformly on this interval: the denominator is >=m/3-1, and the numerator and denominator are affine with coefficients independent of m and l bounded. The product rule yields q'_m=O(1/m), q''_m=O(1/m^2). At integer s every summand is nonnegative, so q_m(s)>=p_0. By the uniform first derivative bound and the mean value theorem, every real s in the interval has q_m(s)>=p_0-O(1/m)>=p_0/2. Hence (log q_m)''=O(1/m^2). At integer interior indices 1<=s<=2m/3, integrating the second derivative against the triangular kernel of support [-1,1] bounds its centered second difference by O(1/m^2). Meanwhile the pure binomial log curvature is

    log(Cbin_s^2/(Cbin_(s-1) Cbin_(s+1)))
      = log((s+1)(m-s+1)/(s(m-s))) >= log(1+1/m),

which dominates that error for large m. Therefore the coefficient determinant is strictly positive in this range. Apply the same proof to the reversed polynomial, up to a positive constant: x^(m+d)(1+c/x)^m P(1/x)=c^m(1+x/c)^m x^d P(1/x). This covers all ranks with distance <=2m/3 from the top. The two ranges overlap and cover all interior ranks for m>=3d. In fact log curvature is uniformly >=1/(2m) for sufficiently large m, by the displayed bounds. No LC hypothesis on P is needed.

**Application.** Let U_a,K_a,J_a be the respective products of hub-selected, hub-omitted-admissible and first-neighbor-omitted leg polynomials H_L,K_L,J_L over the fixed core, empty product 1. Recall the exact hub decomposition R=U+xK-xJ from earlier manuscripts. For L=2 we have H_2=K_2=1+2x and J_2=x, directly from the three legal omitted subsets (empty or either singleton, with first omitted only the first singleton). Thus the full omission polynomial is

    R_m=(1+2x)^m P(x) - x^(m+1) J_a(x),     P=U_a+xK_a.

P is fixed, nonnegative with positive constant and leading coefficients, and deg(x J_a)<=deg P=d because J_a<=K_a coefficientwise. The subtraction affects only a fixed finite set of ranks within distance d of the top m+d. For all sufficiently large m the top coefficient remains positive. At each fixed reversed index s=0,...,d+1, the coefficient of (1+2x)^m P is >=p_d 2^(m-s) binom(m,s) >=p_d 2^(m-d-1); the absolute subtracted coefficient is bounded by the maximum coefficient of J_a, independent of m (and zero outside its support). Consequently each affected coefficient is multiplied by 1-O(2^-m), and its log changes by O(2^-m), uniformly for the affected ranks and their neighbors. The uniform binomial smoothing log curvature lower bound 1/(2m) dominates this error. All other determinants are unchanged. The support remains consecutive and the conclusion follows, including the empty core. This argument is self-contained and independent of the earlier asymptotic bulk estimates.

Remaining open: effective thresholds uniform over changing active cores, especially slowly growing active counts with highly unequal active lengths; and finite sizes. The fixed-core theorem and fixed-total-leg theorem cover distinct growing families.
