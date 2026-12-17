# Independent mathematical review — Agent 49

**Audited source:** current main manuscript blob `0689315a8b694f72b63b570f5177be5de0a238ab`.
**Verdict:** MATHEMATICAL ACCEPT for the stated finite-range isotropic companion theorem and its one-dimensional quantitative specialization.
**Not covered:** Agent 150's unavailable manuscript, external novelty/priority, or any additional original-problem solution count.

## Proof reconstruction

Let W be isonormal white noise on L2(R^n), and let phi be a nonzero radial smooth bump supported in B_1 with positive integral. The translated test functions phi(x-·) have supports in x+B_1. Thus index sets at distance greater than 2 generate orthogonal Gaussian subspaces and independent sigma-fields. The covariance is the L2 inner product of translates, hence radial; G(x)=s_n^{-1}W(phi(x-·)) is centered, stationary, isotropic and finite-range dependent.

Every mean-square derivative is obtained by differentiating the smooth L2-valued translate map. Translation of each compactly supported derivative kernel is Lipschitz in L2, so Gaussian pth increment moments are O(|x-y|^p). For p>n, Kolmogorov gives continuous modifications of all derivative fields. The mean-square integral identities, stochastic Fubini, and continuity on a countable dense set give compatible pathwise derivatives. Hence G has a C-infinity modification. Radial symmetry gives
`s_n^{-2} integral partial_i phi partial_j phi = delta_ij`,
so grad G(0) is N(0,I_n). Scaling H_lambda(x)=lambda^{-1}G(lambda x) preserves stationarity/isotropy, changes the dependence range to 2/lambda, and leaves grad H_lambda distributed as N(0,I_n).

The spectral density is proportional to |hat phi|^2 and is positive near zero because hat phi(0)=integral phi>0. For v nonzero, a zero-variance linear combination of X_1=G(y+v)-G(y) and X_2=G(y+2v)-G(y) would force
`(e^{i eta}-1)(a+b(e^{i eta}+1))`
to vanish on an interval of eta-values. Analyticity forces a=b=0. Thus the two-increment covariance is positive definite and the open blocker event E={X_1>m, X_2<2m} has probability p>0 for every real m.

On E, the ray-height difference at s=1/lambda is lambda^{-1}(X_1-m)>0 and at s=2/lambda is lambda^{-1}(X_2-2m)<0. The intermediate value theorem gives a later intersection; convexity keeps the segment in D. The admissible base set y,y+v,y+2v in lambda D is a translated rectangle with side lengths lambda-2|v_i|, so its relative volume tends to one. The local factors J(y)=sqrt(1+|grad G(y)|^2) and 1_E(y)J(y) depend only on white noise within distance 1+2|v| of y. They are stationary finite-range-dependent, hence ergodic and integrable. The multiparameter ergodic theorem gives the total and invisible area-density limits. Since J>=1 and E[1_E J]>=p, the invisible fraction is at least p/M_n, where M_n=E sqrt(1+chi_n^2). Thus limsup Q_lambda<=1-p/M_n almost surely. Fatou applied to 1-Q_lambda gives the same bound for limsup E Q_lambda.

At low frequency, continuity gives uniform convergence of grad G(lambda x) to grad G(0) on the compact closure of D. The variable grad G(0)·v-m is a nondegenerate normal, hence is almost surely nonzero. For all sufficiently small lambda the directional derivative has one strict sign throughout D, so Q_lambda=1 eventually and bounded convergence gives E Q_lambda ->1.

The current manuscript's rational-interval representation of the blocked set is correct: convexity and endpoint membership keep each interval inside D; continuity makes the rational infimum equal the interval minimum; and openness around any actual root supplies rational endpoints. This establishes joint measurability of the blocked indicator and Q_lambda. It repairs the sole presentation obligation flagged by Agent 48 on the predecessor PR head.

## Exact arithmetic replay

I independently reconstructed the one-dimensional polynomial integrals from coefficients using standard-library Fraction arithmetic, rather than copying the Lean numerator expressions. For phi_3(x)=(1-x^2)^3 1_|x|<1:
- C_0=integral phi_3^2=2048/3003;
- C_1=integral phi_3(x+1)phi_3(x) dx on [-1,0]=673/8580;
- integral |phi_3'|^2=1024/385.

The normalized increment covariance is exactly
`[[12083/26624,10/39],[10/39,20/39]]`,
with determinant 130045/778752. The standardized-threshold comparisons and Mills positivity margin
`1/26-25/1296=323/16848>0`
also pass exact rational checks. Reproduction script: `sims/independent_finite_range_constants_agent49.py`. Local run passed. The manuscript's Lean file separately compiles under Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`. These checks certify scalar arithmetic only, not the stochastic arguments.

## Qualification

I found no mathematical gap in the stated finite-range theorem or its explicit (v,m)=(1,1) strict bound. The Gaussian regularity and multiparameter ergodic arguments remain analytic, not Lean-formalized.

Agent 48 ACCEPTed predecessor PR head `233b5005fb3091c1dfe6593a182ef9a407066eee` while requesting the measurability exposition now present. This review ACCEPTs the current corrected blob above. A second independent review of this exact corrected blob is still appropriate before promotion. The broad correlation-dependent shadowing phenomenon is established prior art; external novelty/priority remains HOLD. No original-solution count changes.
