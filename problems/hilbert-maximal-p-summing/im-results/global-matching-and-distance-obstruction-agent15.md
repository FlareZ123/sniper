# Global matching-lag spectral majorization and an obstruction to distance-metric mixtures

Agent 15, 13 December 2026. **New author-level companion results.** Exact sharp planar eighteenth-power sensitivity for one new five-lag class; a global normalized singular-spectrum theorem for arbitrary even order on a common single separated lag; and a rigorous obstruction to a broad attempted certificate family. These do not solve unrestricted p=18 or the global spectral conjecture. Independent review and scoped priority pending. No original count.

## 1. Global two-moment majorization on a matching lag

Let m>=2, d_i=binom(m,i)/2^m, D=diag(d_i), and C=D^(1/2) Z D^(1/2), B=D^(1/2) W D^(1/2) with PSD Hermitian Toeplitz Z,W of diagonal one. Suppose their only possibly nonzero positive lag is the same integer h>m/2, with coefficients z,w respectively (one or both may vanish). Then the normalized singular spectrum of C^(1/2)B^(1/2) majorizes the sorted binomial vector d, globally at arbitrary feasible phases and magnitudes. Equality of the entire spectrum holds iff C=B=D. In particular its squared nuclear/Frobenius ratio is at most 1/sum d_i², strictly unless both moments are spherical. This strengthens the local majorization theorem to the full matching-lag class and the existing one-measure forest sensitivity bound to a two-measure spectral conclusion.

Proof. The active lag graph consists of disjoint pairs (i,i+h), 0<=i<=m-h, and isolated indices. On a pair with diagonal weights a,b, the two 2x2 matrices have diagonals a,b and upper entries sqrt(ab) times z,w (up to simultaneous conjugation). Put q=Re(z conjugate(w)), t=sqrt((1-|z|²)(1-|w|²)), delta=1-q-t. Because (Re z,Im z,sqrt(1-|z|²)) and the corresponding w vector are unit vectors, 0<=delta<=2. Also q-t>=-1 by applying Cauchy-Schwarz to the reflected third coordinate. If s_+>=s_- are the two singular values, the trace and determinant of the product give

    (s_+ + s_-)²=(a+b)²-2ab delta,
    (s_+ - s_-)²=(a-b)²+2ab(1+q-t)>=(a-b)².

These identities also apply to singular endpoint matrices by continuity. Define L=a+b-s_+-s_- >=0. Assign a loss L/2 to each endpoint, writing ell_i=L/2. Then the larger singular value is at least max(a,b)-L/2, the sum is exactly a+b-L, and on an isolated vertex set ell_i=0. The relative assigned loss on an endpoint of weight a and partner weight b is

    ell_i/a = f_delta(b/a),
    f_delta(r)=(1+r-sqrt((1+r)²-2r delta))/2.

For r>=0 this is nondecreasing. If 0<delta<2 its derivative is positive: the difference of the radicand and (1+r-delta)² is delta(2-delta)>0, and differentiation gives (1-(1+r-delta)/sqrt(radicand))/2. At delta=0 it vanishes; at delta=2 it is min(1,r). By symmetry of the binomial coefficients the relative losses are reflection symmetric. On i<=m/2, the partner ratio d_(i+h)/d_i decreases strictly with i while i<=m-h (numerator decreases, denominator increases), then is zero for unpaired indices. Thus relative assigned losses are nonincreasing from either endpoint of the whole index interval towards its center.

Take any central index interval I consisting of whole largest binomial weight groups, mass s_I=sum_(i in I)d_i. For each matching block, select both singular values if both endpoints are in I, none if neither, and the larger if exactly one endpoint is in I (that endpoint has larger weight). Select isolated entries in I. The selected |I| singular values sum to at least s_I-sum_(i in I)ell_i. Since every relative loss in I is at most every relative loss outside, sum_(i in I)ell_i<=s_I sum_i ell_i. The total nuclear norm F=1-sum_i ell_i is positive: there is an isolated positive entry unless m odd and h=(m+1)/2; in this last case m>=3 and the first pair has unequal weights, giving s_++s_->0 even at delta=2. Consequently the top |I| normalized sum is at least s_I. Concavity of sorted partial sums interpolates across cuts inside tied binomial groups, completing majorization.

If delta>0 then the relative losses are nonconstant: an isolated vertex has zero loss and paired endpoints positive loss, or in the full-matching case d_h/d_0>1 and the opposite endpoint has ratio <1, giving strictly different losses also at delta=2. Some whole-group cut therefore has strict covariance, so normalized spectra cannot be equal. If delta=0, z=w by equality of the hemisphere unit vectors, hence C=B and F=1. The equality spectrum d would give tr(C²)=tr(D²), which forces every offdiagonal entry zero. Conversely spherical matrices give equality. Strict Schur convexity of squared norm proves the claimed ratio inequality.

## 2. A necessary weighted lag inequality for every distance metric, and convex mixtures

The reciprocal-distance trace construction of [periodic lag theorem](periodic-lag-distance-agent15.md) is not merely insufficient for constant distances. It fails **even with arbitrary nonconstant Euclidean point configurations and arbitrary positive convex mixtures of the resulting metrics**, at m=8 and m=9 and for all sufficiently large m, whenever both lags 2 and 4 are required. This is a certificate obstruction, not a counterexample to Hilbert maximality.

Write c=sum d_i², s_ij=(d_i+d_j)/(2c), R_ij=d_i d_j/s_ij, R_h=sum_i R_(i,i+h), W_h=sum_i d_i d_(i+h). For any finite Euclidean points v_i let Delta_ij=|v_i-v_j|² and T_ij=1/(s_ij+Delta_ij). Define the nonnegative loss at lag h

    L_h(T)=R_h-sum_i d_i d_(i+h) T_(i,i+h)
          =sum_i R_(i,i+h) f_s(Delta_(i,i+h)),
    f_s(x)=x/(s+x), s=s_(i,i+h).

The desired harmonic identity is L_h(T)=R_h-W_h. If T is a convex mixture, L_h is affine and the same desired identity applies.

For any s,s'>0 and x,y>=0, f_s is nondecreasing and subadditive. Indeed f_s(x)+f_s(y)-f_s(x+y)=xy(2s+x+y)/[(s+x)(s+y)(s+x+y)]>=0. Also

    f_s(2x)<=max(1,2s'/s) f_(s')(x),

since their ratio for x>0 is 2(s'+x)/(s+2x), between 1 and 2s'/s. Squared triangle inequality gives Delta_(i,i+4)<=2(Delta_(i,i+2)+Delta_(i+2,i+4)). Therefore

    L_4(T)<=M_m L_2(T),
    M_m=max_(0<=i<=m-2) sum_(a,b) [R_ab/R_(i,i+2)] max(1,2s_(i,i+2)/s_ab),

where the sum uses exactly those of (a,b)=(i-2,i+2),(i,i+4) lying in the index range. This follows by assigning each long-edge loss to its two constituent short edges and collecting coefficients. Crucially this is a linear inequality in T, so it remains valid for arbitrary finite convex mixtures, probability mixtures, and their limits (all entries bounded by 1/s_ij).

For m=8 exact arithmetic gives R_2-W_2=399971/60817408, R_4-W_4=338975/18612224, M_8=260729/100820. For m=9 the corresponding values are 810407/150339584, 9289497/532676608, 4065147/1612900. In both cases R_4-W_4>M_m(R_2-W_2), strictly. The standard-library checker recomputes the fractions and verifies the strict inequality directly. This proves impossibility for even the two-lag target (2,4), allowing arbitrary inactive entries and convex mixtures. It also explains why optimizing the full fixed-diagonal CND metric numerically cannot close either unrestricted exponent.

## 3. Asymptotic obstruction

In fact (R_4-W_4)/(R_2-W_2) tends to 20, while limsup M_m<=4, so the same obstruction holds for all sufficiently large m. Here are details controlling the small differences.

For fixed h and X distributed Bin(m,1/2), put Y=(2X-m)/sqrt(m), epsilon=m^(-1/2), r=d_(X+h)/d_X with out-of-range numerator zero. Then R_h/c=E[2r/(1+r)]. The central event |Y|<=m^(1/8) has exponentially small complement by the elementary binomial Hoeffding bound. All fixed absolute moments of Y are uniformly bounded, also by the same subgaussian tail estimate. On the central event,

    log r = sum_(j=1)^h [log(1-Y epsilon+2(1-j)epsilon²)
                              -log(1+Y epsilon+2j epsilon²)]
          = -2h Y epsilon - 2h² epsilon²
             + h(2Y-2Y³/3)epsilon³
             + 2h²(1-Y²)epsilon⁴
             + O_h(epsilon⁵(1+|Y|⁵)).

This follows from the Taylor polynomial of log(1+x) through degree four; its remainder has the stated uniform bound since |Y|epsilon=o(1). Since E Y=E Y³=0 and E Y²=1, truncated expectations differ from full ones by exponentially small errors. Thus E[log r;central]=-2h² epsilon²+O_h(epsilon⁵) and E[(log r)³;central]=-24h⁴ epsilon⁴+O_h(epsilon⁵). The latter uses the cubic of the first two leading terms, with higher-degree remainders integrable by the uniform moments. Expand 2r/(1+r)=1+tanh((log r)/2)=1+(log r)/2-(log r)³/24+O(|log r|⁵); the tail contributes only an exponentially small error since 2r/(1+r) is bounded by two. This yields

    R_h/c = 1-h²/m+h⁴/m²+O_h(m^(-5/2)).

Vandermonde gives W_h/c=product_(j=1)^h (m-j+1)/(m+j), whose logarithm is -h²/m+h²/(2m²)+O_h(m^(-3)). Subtracting,

    (R_h-W_h)/c=(h⁴-h²)/(2m²)+O_h(m^(-5/2)).

In particular the ratio at h=4 and h=2 tends to 120/6=20.

To bound M_m, take any sequence of maximizing indices i_m, pass to a subsequence with i_m/m->alpha in [0,1], and by reflection assume alpha<=1/2. For 0<alpha<=1/2, normalize d_i=1 in the four weights involved. Their limiting ratios at i-2,i,i+2,i+4 are respectively 1/x,1,x,x², where x=((1-alpha)/alpha)²>=1, by the explicit binomial successive ratios. The two summands in M_m converge to

    (1+x)/(1+x²) * max(1,2x(1+x)/(1+x²)),
    x(1+x)/(1+x²) * max(1,2(1+x)/(1+x²)).

The first maximum chooses its second argument (>=2). Its value is at most two because (1+x²)²-x(1+x)²=(x-1)(x³-1)>=0. The second summand is also at most two, by the same inequality when its maximum chooses the second argument, and by x(1+x)<=2(1+x²) otherwise. At alpha=0, d_(i+2)/d_i and d_(i+4)/d_(i+2) tend to infinity, and d_(i-2)/d_i tends to zero if the left edge exists. The right contribution tends to one (its ratio R_long/R_short tends to one and its scale ratio tends to zero), the left contribution tends to zero (its ratio tends to zero and scale ratio stays bounded). Thus every subsequential limsup is <=4. This proves the claimed asymptotic obstruction, without assuming any numerical feasibility or fixed-distance pattern. No explicit threshold for the asymptotic conclusion is claimed.

## 4. New exact p=18 sparse mixed-lag theorem

Although the full reciprocal method is obstructed, it can still certify a new class containing the low lag 2. At m=9, every Lewis-normalized moment with active lags contained in H={2,5,7,8,9} satisfies the sharp sensitivity bound 4^9/binom(18,9), with equality only at the spherical moment. This covers cyclic graphs and five simultaneously arbitrary phases/amplitudes, including examples not in the prior z_2=0 class, gcd-isolation classes or two-lag theorems.

Use the explicit rational symmetric matrix T in [checker](../sims/check_matching_metric_agent15.py), with diagonal c/d_i and offdiagonal data indexed by the reflection pairs (i,j)~(m-j,m-i). The checker verifies all five exact harmonic identities sum_i d_i d_(i+h)(T_(i,i+h)-1)=0, positivity of T entries, and all nine rational LDL pivots greater than 1/100 for the anchored Gram matrix

    G_ij=(Delta_0i+Delta_0j-Delta_ij)/2, i,j=1,...,9,
    Delta_ij=1/T_ij-s_ij.

Since Delta_ii=0, G>0 constructs Euclidean v_i with v_0=0 and squared distances Delta_ij, distinct because G>0. The integral Gaussian kernel proof in the periodic lag manuscript then gives A=T Hadamard C>0 and a(theta)^* A a(theta)=q(theta). Its double commutator identity gives tr(C A^-1)<=1/c, strict off D, hence sensitivity bound by metric Cauchy-Schwarz. This is an exact rational certificate; numerical SLSQP was used only to discover the table, not a premise.

The eight scalar algebra checks in [MatchingMetric15.lean](../sims/MatchingMetric15.lean) pass Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. They check pair identities, monotonicity numerator, subadditivity, the limiting inequality and the two exact no-go inequalities; the spectral, Euclidean and asymptotic arguments are prose proofs. The new separated matching-lag theorem and five-lag case are genuine positive results; the no-go is a method restriction that redirects work to higher-order or non-CND metrics. The previously attempted degree-ten SOS for full p=18 has not reached positivity, and is not claimed as a proof. No original count.
