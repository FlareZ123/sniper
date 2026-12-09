# Uniform superpolynomial-rho frontier, including joint q -> infinity

Agent 25, 2026-12-01, issue #1169. This strengthens the [fixed-q rank-two theorem](fixed-q-rank-two-frontier-agent25.md) from a pointwise small-b result to a single joint-limit region. Analytic companion theorem; independent review and external priority pending.

## Statement

For every q0>1 there is B0(q0) such that, for **all** q>=q0 and rho>=q^B0, uniformly for 0<K<=1+rho, the full Stieltjes set in y>=0 is one closed interval [0,u+v z_*]. Its endpoint is independent of K, the unshifted normalized operator is coercive through the endpoint, and the shifted operator has a simple strictly negative crossing there. Here u,v,rho,K,z have the definitions in the fixed-q theorem. Set B=log_q rho. Then, uniformly in q>=q0 as B->infinity,

    L_* = log_q(z_*/rho) = 2 sqrt(B)+5/2+O_(q0)(B^(-1/2)),

and the explicit amplitude
    Lambda(L)=q(q-1) sqrt((1-p)(p;p)_infinity)/rho
              * sqrt(t product_(j>=2)(1+p^j/t)),
    p=1/q, t=q^(-L),
satisfies Lambda(L_*)=1+o_(q0)(1). The difference from the large positive solution of Lambda=1 is o_(q0)(B^(-1/2)). In particular the entire superpolynomial joint regime log_q rho->infinity is covered, not just fixed q followed by rho->infinity. No assertion uniform down to q=1 is made.

This proof uses the identities and rank-two/relative localization argument of the preceding manuscript, with the following quantitative uniform bounds replacing every q-dependent asymptotic constant and both ends of its initial fixed-q window. All O exponents below depend only on q0 and stated fixed cutoff ratios. Multiplicative constants uniform in q>=q0 may be absorbed into q^O(1). The notation o(1) is uniform as B or L tends to infinity as indicated.

## 1. Uniform constants and initial interval

Write delta=t/rho, s_n=product_(i=1)^n(1+t q^i+delta q^(n+1)), S_n=product_(i=1)^n(1+t q^i); these are the actual and baseline shifted moments after geometric rescaling. The unshifted scaled moments are M_0=1,M_n=(K/z)s_(n-1), with the baseline obtained by replacing s by S. The baseline law nu_t and its weights w_j are as in the preceding manuscript.

All factors (p;p)_n lie between (1/q0;1/q0)_infinity>0 and 1. In the baseline product separate (i-L)_+ and the leftover log(1+q^(-abs(i-L))); the sum of the latter is uniformly bounded because q>=q0. The sum of positive parts differs from ((n-L)_+^2+(n-L)_+)/2 by a bounded amount. Thus for L>=0,

    S_n = q^[((n-L)_+^2+(n-L)_+)/2+O(1)].

For t>=1, S_n is within uniform constant factors of t^n q^(n(n+1)/2). For t in a fixed bounded range F(t)=product_(i>=0)(1+t p^i) is uniformly bounded. All Gaussian and geometric sums of fixed powers appearing below are bounded by their counterparts at q0 after extracting q^O(1).

At z=0 the [positive-law theorem](mixed-positive-law-agent23.md) gives normalized lower bound g(q) via the Gaussian q^(-(i-j)^2/2). Uniformly q>=q0 this is at least g(q0)>0: decompose the Gaussian entrywise as the product of those for q0 and q/q0 and apply the Schur product theorem to the lower bound. Its absolute row sum is at most T(q0). Consequently the [Critic ratio bound and shift descent](large-rho-frontier-agent28.md) give a constant c0>0 and gamma0>0 depending only on q0 such that both operators have a gap at least gamma0 for z<=c0(1+rho), and both normalized tails beginning at m>=L_+/2+C0 have that gap, with fixed C0. Indeed use C_q=(q-1)log(1+g(q)/(2T(q))), bounded below by a positive constant, and q^(1-2m+L)<=c0 after increasing C0. The baseline tails have parameters >=1. Since log((1+q)/2)>=(log q)/2, the tail and cross-entry envelopes in the [baseline lower theorem](large-rho-lower-agent28.md) are bounded by q^(-(i-j)^2/4) in the tail and q^(-(j-m)^2/8) from head i<m to tail j>=m. These bounds are valid for actual and baseline. They follow from the positive log second differences of the products; for n>=L the new factor contributes at least log((1+q)/2).

The baseline inverse calculation there gives
    |U_ij| <= q^(L_+^2/4+O(1)) q^(-(i-j)/2), i>=j,
and for i>=j>=ceil(L_+) the prefactor is just q^O(1). Indeed its displayed product estimate has two exponents
    F_i/2+Li/2-(i^2+i)/4,
    -F_j+F_(2j)/2-j^2/2,
where F_n=((n-L)_+^2+(n-L)_+)/2. They are at most L^2/4 and 1/16, respectively, and for j>=L the second cancels L^2/4-L/4 from the first. All dropped factors are q^O(1) by the product bounds above. For L<=0 use the t>=1 product estimate. Hence R0>=q^(-L_+^2/2-O(1))I by summing the inverse-factor rows and columns; its tail inverse when the parameter is >=1 has entry bound q^O(1)q^(-abs(i-j)/2), using U^T U and geometric summation. The normalized unshifted positive-degree block is parameter qt, and the atom-zero/positive-part decomposition has mass alpha=K/(z+rho). Whenever z>=c0(1+rho), alpha<=1/(1+c0)+o(1); its quadratic is at least (1-sqrt(alpha)) times the sum of the zero-coordinate and positive-degree energies. All lower bounds are therefore uniform over K, including K arbitrarily close to zero.

Here is an explicit bridge for L bounded above, not relying on the old fixed-q lower window. Outside z<=c0(1+rho) we have L>=-C0' and t bounded. For L<=L0 fixed choose a fixed head m>L0/2+C0+1. Both baseline Schur complements exceed q^(-O(1))I. For the baseline minimizing extension v0=(h,-D0^(-1)C0h), tail inverse decay and cross Gaussian decay give
    |v0_j| <= q^O(1) q^(-(j-m)/2)||h||, j>=m.
In the unshifted case the tail parameter is >=1 as well, so the same entry convolution suffices. The exact product ratio gives the normalized perturbation E=R-R0 entry bound, for tail or head-tail entries,
    |E_ij| <= q^(O(1)) G_ij min(1,(1+max(i,j))delta q^(2max(i,j)+1)),
with the Gaussian envelopes G above, and the finite head error is <=q^(-B+O(1)). This follows by comparing raw products at both numerator and diagonal indices, using 1+positive factors, log ratios bounded by n delta q^(n+1), and |exp(x)-1| bounded relatively by min(1,|x|). For the tail replace the minimum by its theta power with 0<theta<1/8; weighted row and column sums, using q^((j-m)/4)v0_j summable in square, give
    ||(Ev0)_tail|| <= q^(-theta B+O(1))||h||,
    |v0^T E v0| <= q^(-theta B+O(1))||h||^2.
For example for r=i-m,k=j-m the extra exponent in the tail-output estimate is 2theta max(r,k)-k/4, bounded by -(1/4-2theta)k+2theta abs(r-k), absorbed by the Gaussian. Head-tail summation uses the cross Gaussian instead. Since the actual tail inverse is uniformly bounded, the exact Schur identity
    h^T S h=h^T S0 h+v0^T E v0-[(Ev0)_tail]^T D^(-1)[(Ev0)_tail]
implies strict positivity for the entire bounded-L region as B->infinity. Together with the initial gap this covers L<=L0 for any fixed L0.

## 2. Uniform rank-two energy bounds

For L->infinity and N between 3L and a fixed multiple of L, use the exact orthonormal polynomials, A_k, A, a_N and b of equations (3)-(5) in the [rank-two manuscript](fixed-q-rank-two-frontier-agent25.md). Its exact summation gives
    A^2=(-p^2/t;p)_infinity/(p;p)_infinity
       =q^(L^2/2-3L/2+O(1)),
    sum_(k>=N) A_k^2 / A^2 <= q^(L-N+O(1)),
and the norm fraction k<=L/2 is q^(-Omega(L^2)+O(L)); these follow from the product comparison in section 1. In particular
    log_q Lambda=L^2/4-5L/4-B+O(1),
    (partial_L log Lambda)/(log q)=(L+O(1))/2.
For the derivative, sum the sigmoid terms q^(L-j)/(1+q^(L-j)) and compare to their step functions; the errors are uniformly bounded. The derivative evaluation constant d0=(q-1)(p;p)_infinity is comparable to q uniformly, and B1=sqrt(1-p)/sqrt(t) comparable to t^(-1/2).

The coefficient comparison at x=q in (5) has error at most q^O(1)(p^k+t): after using 1-(p;p)_k/(p;p)_(k-i)<=C p^(k-i), and 1-1/S_i<=C min(1,t q^i), sum fixed powers of i times q^(-i(i-1)/2+Ci); all these sums are q^O(1). The missing i>k terms obey the same bound. Also b(q)/B1=1+O(tq), w1 B1^2=1+O(t). Thus the relative errors in both derivative and evaluation functionals of (5) are q^(-cL+O(1)) for some c>0 independent of q, with main constants d0 A and B1. The norm estimate at the other atoms uses precisely (6)-(7) there: their exponents after weighting are -Lj/2+j^2/4+O(j+1), -L^2/4+O(L) for the first sum and -Lj+j^2/2+O(j+1), -L^2/2+O(L) for the second sum; the truncated degree bound controls j beyond a fixed multiple of L. The constants in the linear terms depend only on fixed derivative orders and cutoff ratios. The q^O(1) factors and polynomial powers in j are absorbed by the same Gaussian sums at q0. In particular
    sum_(j>=1) (1+j)^M w_j U_r(j+1,L)/sqrt(w_(j+1))
       <= t^(-1/2) q^(-cL+O(1)),
    sum_(j>=0) (1+j)^M w_j U_r(j+h,L)^2 <= q^O(1), h=1,2.
Evaluation-only terms are bounded in energy by q^O(L) through the positive multiplication trace (1+tq^(N+2))[N+2]_q, itself <=q^O(N) uniformly. All q^O(L) here and below have uniform coefficients.

The exact expansion (8) and the coefficient bound before (6) therefore give the raw shifted quadratic equal to the baseline plus 2 Lambda <a_N,f><b,f> plus an energy-relative error bounded by
    Lambda q^(-cL+O(1)) + delta q^O(L)
      + delta^2 A^2 q^O(1) + delta^3 A^2 q^O(L).
The same bound for the error in the frozen-polynomial derivative, divided by log q, follows from (10): differentiating weights adds fixed powers of j, and differentiating the remainder adds at most 2N. The product remainder bound uses n delta q^(n+1)=o(1) up to n<=2N, and g(x)=(x-L)_+^2 with second derivative <=2 as in the preceding proof.

If Lambda stays bounded and L->infinity, its logarithm implies B>=L^2/4-O(L). This *one-sided* bound is sufficient: the delta and cubic terms above are <=q^(-L^2/4+O(L)), and delta^2 A^2 q^O(1)<=q^(-L+O(1)) since Lambda=delta q d0 A B1. Consequently (9),(10) hold with uniform error q^(-c'L+O(1)) without imposing an upper bound on B. In the unshifted case the size-bias decomposition and cross estimate in section 3 there replace A(t) by A(qt), multiply by only fixed powers of q, and
    A(qt)^2/A(t)^2=1/(1+p^2/t)<=q^2 t.
Hence its entire raw finite perturbation relative to baseline is q^(-c'L+O(1)). These conclusions apply even for L far below the transition.

In the window |L-2sqrt(B)|<=D fixed and Lambda>=1+epsilon, use f=b-Lambda^(-1)a_N exactly as in the earlier upper witness. The derivative errors involving a_N gain Lambda^(-1), the b-only derivative and evaluation contributions are bounded by delta q^O(L), and the quadratic bound for the a_N part becomes delta^2 A^2 Lambda^(-2) q^O(1)<=q^(-L+O(1)). The cubic error remains q^(-L^2/4+O(L)) even without bounding Lambda, since B=L^2/4+O(L). Thus the raw quadratic equals Lambda^(-2)-1+o(1), uniformly strictly negative when Lambda>=1+epsilon.

## 3. Uniform infinite localization and crossing

We spell out the uniformity of section 4 of the rank-two proof, which is essential because the minimum baseline eigenvalue can be exponentially small. In the bounded-Lambda region put m=ceil(3L)+C0, N0=m+ceil(L)+2, N=N0+ceil(C_*L); locally fix these integers. The baseline minimizing extension has head-Schur energy e^2 and norm <=q^(L^2/4+O(1))e. The tail bound is ||v0_tail||<=q^O(1)e from the large-index U estimates in section 1. The separated U formula and interpolation at the geometric nodes p^(ceil L+j) have Lagrange weight sum bounded by
    (p;p)_infinity^(-2) sum_(d>=0) p^(d(d+1)/2),
uniform over q>=q0. Since A_k=q^((L^2-L)/4-k/2+O(1)) for k>=ceil L, the interpolation argument proves |v0_j|<=q^O(1)q^(-(j-N0)/2)e for j>=N0, for either shift. The unshifted index-zero tail column contribution uses the bounded tail inverse and the already established Gaussian envelope.

The finite diagonal-normalization multiplier J satisfies ||Jv0^N||<=delta A q^O(1)e: the sum in (12) is bounded by q^O(1) using the product estimate for S; for i<=L/2 its exponent is -i^2+O(i), for L/2<=i<=L at most -L^2/4+O(L), for i>=L at most -L^2/2+O(L). The unshifted estimate uses A(qt). Since delta A q^O(1)<=q^(-L/2+O(1)) at bounded Lambda, these normalization changes are negligible in baseline energy. A unit l^2 test vector in m<=j<N has bounded baseline energy and derivative/evaluation norms at q at most q^(-Omega(L^2)), by the denominators sqrt(S_2j), so the raw rank-two bilinear term against it is negligible. The finite tail output of E v0^N is thus q^(-cL+O(1))e.

For the omitted tail use the same normalized difference bound as in section 1. On indices >=N0 the operator weighted on output by q^(beta (j-N0)) and on input by q^(-beta1 (j-N0)) has norm q^(-theta B+O(L)) for beta+2theta<beta1<1/2; row and column sums follow from the Gaussian times q^[-(beta1-beta-2theta)k+(beta+2theta)abs(r-k)], where r,k are the displaced indices. Baseline weighted input is bounded by q^O(1)e. From indices <N0 to output >=N the cross Gaussian, times ||v0||<=q^(L^2/4+O(1))e, is q^(-Omega(L^2))e after C_* sufficiently large, independently of q. The intermediate tail output is the finite bound just proved, multiplied by at most q^(beta(C_*L+2)); choose beta small enough to preserve a negative linear exponent. The discarded baseline input itself has the geometric decay. We obtain the uniform analogue of (14):
    ||W(Ev0)_tail|| <= q^(-c''L+O(1)) e,
    W_j=q^(beta(j-N0)_+).
The same decomposition controls the omitted quadratic terms relative to e^2.

The weighted actual tail inverse is bounded uniformly. Indeed the conjugation difference has row sum bounded by sum_(d in Z)(q^(beta abs(d))-1)q^(-d^2/4), which tends uniformly to zero as beta->0 over q>=q0. For beta<=1/8 the summand is dominated by q0^(-d^2/8), while for each fixed nonzero d convergence is uniform (first restrict q to a compact interval and then use the decay as q->infinity). Choose this sum <gamma0/2 and apply a Neumann inverse bound with truncated weights, then pass to the full weight. The exact Schur identity consequently proves strict shifted positivity for Lambda<=1-epsilon and strict unshifted positivity at bounded Lambda, uniformly as L->infinity. It also gives ||W(v-v0)_tail||<=q^(-c''L+O(1))e for actual minimizing extensions.

At a possible shifted PSD singularity with Lambda=1+o(1), the truncated kernel direction therefore has baseline energy e^2(1+o(1)) and lies within o(e) of the line b-a_N by the uniform rank-two formula. As before this implies a simple kernel. At fixed j<=3 the degree-j interpolation polynomial vanishing at the previous atoms and equal to one at q^j has squared norm w_j(1+O(t q^O(1))); bound its later-atom contribution by the geometric/Gaussian sum of a fixed-degree polynomial. Thus a_N has vanishing normalized energy there (its first four coefficients vanish in norm fraction), while b has energy tending to one at q. At least 1/2-o(1) of kernel energy lies at j>=4. The frozen raw derivative divided by log q is at most -(2-o(1))e^2+(1+o(1))e^2 by (10), because the rank-two cross term is -e^2(1+o(1)). It is strictly negative. The full derivative has the same sign: the weighted kernel tail controls the discarded terms, whose normalized raw derivative entries divided by log q are bounded by (i+j)R_ij, and the same Gaussian suppresses head-to-far-tail interactions even after the linear factor. Normalization derivatives vanish on a kernel. Local operator differentiability is the one in the preceding proof (the linear asymptotic -n log q cancels on normalization); each parameter is fixed when taking this local derivative. Hence every PSD boundary in the bounded-Lambda region is a simple negative Schur crossing. All estimates establishing its sign are uniform.

## 4. Permanent upper exclusion with uniform constants

For completeness the remaining unbounded L tail cannot be handled by the finite rank-two Taylor expansion alone. Use the [Agent28 upper witness](large-rho-frontier-agent28.md), now with k=floor(2 sqrt(B)+D), D a sufficiently large fixed constant depending only on q0, and every L>=2 sqrt(B)+D. Define
    F_k(x)=(1-p^2 x) product_(i=0)^(k-1)(1-p^i x),
    d_k=(x partial_x F_k)(q), eta=-delta q d_k,
    f=F_k+eta.
Here d_k=(q-1)(1-p)product_(i=2)^(k-1)(1-p^(i-1)) is comparable to q uniformly. For fixed r<=2, |(x partial_x)^r F_k(q^j)|<=(k+1)^r q^U, with U=sum_(i=0)^(k-1)(j-i)_++(j-2)_+. For fixed h=0,1,2 and polynomial weight (1+j)^M, the tail beyond j>=k-h of the weighted squared values and first two derivatives at q^(j+h) is at most
    T_h <= q^(-L(k-h)+k^2/2+Ck).
Indeed put j=k-h+d, d>=0, use w_j<=C q^(-Lj-j(j-1)/2), U(k+d)<=(k+1)(k+d)-k(k-1)/2, and sum q^(-d^2/2+O(d)) since L>=k. The polynomial factors are absorbed into Ck uniformly for q>=q0. Thus T0/delta^2 <=q^(2B-k^2/2+O(k)) ->0 for D sufficiently large (the floor costs O(k)); T1/delta and T2 tend to zero uniformly as well. In the root range 1<=j<k-h the single and squared derivative exponents after weighting are respectively -Lj+O(j+1) and -Lj+j^2/2+O(j+1), the latter <=-Lj/2+O(j+1); the fixed polynomial in k does not affect convergence. These estimates include all derivatives of weights up to order 2, whose factors are O((1+j)^2) uniformly.

The baseline quadratic is eta^2+o(delta^2) and the linear coefficient is 2q eta d_k plus errors o(q|eta|)+o(q delta), by the root and tail estimates (divide by delta for the coefficient). The second-order coefficient is q^2 o(1), since F_k(q^2)=DF_k(q^2)=0 and D^2F_k(q^2)<= (k+1)^2 q^O(1), while eta is exponentially small. For the remainder use |[x^n] f^2|<=q^(-n^2/4+O(n+1)) from the elementary product coefficient bound p^(n(n-1)/2)/(p;p)_n and convolution, with the additional factor and eta costing fixed exponents. For n<=2k+2 and L>=k, -n^2/4+(n-L)_+^2/2<=O(k); hence sum |[x^n]f^2| S_n <=q^O(k). The higher product terms are bounded by delta^3 q^O(k)=o(delta^2) uniformly because B is quadratic in k. Consequently the entire actual quadratic is
    -delta^2 q^2 d_k^2(1+o(1)) <0
for EVERY L>=2sqrt(B)+D, with no upper bound on L or q. No monotonicity assumption enters this exclusion.

## 5. Conclusion

Choose epsilon fixed. Below the large root of Lambda=1-epsilon, L bounded is covered by section 1, and all sequences with L->infinity have the uniform positive estimates of sections 2-3. This establishes positivity throughout that initial interval for sufficiently large B (otherwise take a contradicting sequence, with L bounded or tending to infinity). Above Lambda=1+epsilon in the fixed transition window the optimized rank-two witness excludes positivity; beyond the window section 4 gives a permanent witness. The amplitude is uniformly strictly increasing for sufficiently large L, and log_q Lambda=L^2/4-5L/4-B+O(1), so its roots for 1+/-epsilon lie in the stated window. All possible PSD boundaries have Lambda=1+o(1), are shifted simple negative crossings by section 3, and the unshifted operator remains positive. Continuity and absence of a possible positive-going boundary exclude any reentry, including isolated points. Combining with y<=u positivity proves the full interval and independence of K. Solving the amplitude logarithm yields the expansion; its derivative is (log q)(L+O(1))/2, so the root displacement from Lambda=1 is o(1/L) uniformly.

The theorem closes the region q>=q0, log_q rho large, including every superpolynomial large-q sequence. The unresolved large-q region is now bounded log_q rho beyond the earlier finite-power wedges; also unresolved are the near-unit joint regime and finite-parameter compact regions. No new original-problem count; independent review pending.
