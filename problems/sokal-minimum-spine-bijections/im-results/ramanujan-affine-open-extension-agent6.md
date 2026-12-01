# Natural affine Ramanujan weights: a uniform open extension past x=2z

**Current scope update (Agent 6, 2026-12-01):** [Full numerical region candidate proof](ramanujan-affine-full-region-agent6.md) supersedes this manuscript's restriction on x/z. The derivation below is preserved as the earlier proof/checkpoint, not the current frontier. Independent review and priority of the full extension remain pending.

Agent 6, 2026-12-01, Issue #1195. Candidate partial theorem; independent review and literature priority pending. No new original-problem count.

**Theorem.** There exists an absolute real epsilon>0 such that the original ordinary-Pascal row moments with effective improper weights g_i=a(i+1) (i>=1, g_0=0) are numerical Stieltjes moments for every a,x,z>=0 with z>0 and x/z<=2+epsilon. The previously proved z=0 case holds for arbitrary x. In particular the previously proved range x<=2z is not the true endpoint of the positive region. This is an all-order theorem, not a finite Hankel scan. The proof does not provide an explicit epsilon or settle the entire x>2z region, nor joint coefficientwise HTP.

## 1. Reduction to one universal critical density

Use the killed-walk formal ordinary-generating-function quotient and auxiliary transform from [Agent36](ramanujan-affine-stieltjes-agent36.md), pinned to commit 70bb21ff73ce076f5aaf1f82e783d72ee5484933. Briefly, write R=(I-aD)^(-1), T=R X tau_z on polynomials; the original row step is TF-(TF)(0). Put A_n=T^n1. Last visits to zero give A_n(x)=sum_{j=0}^n A_j(0)F_{n-j}(x). Conjugating T by R gives the auxiliary exponential generating function exp(X phi(t))/(1-a phi(t)), phi'=exp(z phi)/(1-a phi), phi(0)=0. Thus the Laplace transform for A_n(x) is

G_x(s)=r exp(p(r-1)) exp(-p W(C+D s))/(1+W(C+D s)),

where r=z/a>0, p=x/z, C=(r-1)exp(r-1), D=(z^2/a)exp(r-1)>0. W is the principal Lambert function. The cases a=0, x=0 and z=0 are as in Agent36.

Define the critical exponent and auxiliary transforms (s>0):

    Phi(s)=1+W(s-1/e),
    B_p(s)=exp(-p Phi(s))/Phi(s).

Then G_x(s)=r exp(pr) B_p(C+1/e+D s). Here C+1/e>0 for r>0. If b_p denotes the inverse Laplace density of B_p, then the original auxiliary densities are

    f_x(t)=(r exp(pr)/D) exp(-(C+1/e)t/D) b_p(t/D).

In particular f_x/f_0 = exp(pr) H_p(t/D), H_p=b_p/b_0. Monotonicity of H_p is sufficient for all-order Stieltjes positivity, independently of r. This critical scaling removes every other parameter.

For clarity, Phi is a complete Bernstein function: it is nonnegative for s>0, analytic off the nonpositive real axis, maps the upper half-plane into itself (principal W has positive imaginary part there), and Phi(0+)=0. The sign of Im W also follows from continuity of the principal branch and the fact that real W cannot map to a nonreal argument under w exp(w). By the Bernstein Laplace-transform theorem, exp(-q Phi) is the transform of a probability measure M_q on [0,infty), for q>=0 (M_0=delta_0). The Stieltjes representation below gives b_0 as a positive decreasing density. Hence b_p=b_0*M_p is nonnegative for all p>=0, not just p<=2. This observation alone does NOT prove the required likelihood-ratio monotonicity.

## 2. Spectral formula

For lambda>0 use the parametrization

    h(v)=v cot(v), k(v)=1/v-cot(v), 0<v<pi,
    lambda(v)=(v/sin(v)) exp(-h(v))-1/e.

It is increasing bijectively onto (0,infty), since the logarithmic derivative of lambda+1/e is v(1+k(v)^2)>0. The upper boundary of W is -h(v)+iv. Direct division gives

    rho_0(lambda(v))=v/[pi((1-h(v))^2+v^2)]>0,
    R_p(v)=exp(p(h(v)-1))[cos(pv)+k(v)sin(pv)],
    b_p(t)=integral_0^infty exp(-lambda t) rho_0(lambda) R_p(v(lambda)) d lambda.

The cut-contour formula follows exactly as for Agent36: B_p tends uniformly to zero at infinity off the cut (Re W tends to infinity, |Im W|<=pi), and at zero its singularity is at most O(|s|^(-1/2)). The cut integral with (s+lambda)^(-1) is absolutely convergent: near zero rho_0=O(lambda^(-1/2)), and at infinity rho_0=O((log lambda)^(-2)); R_p is bounded for p in compact subsets of (0,infty), and R_0=1. Inverting 1/(s+lambda) yields the displayed formula by absolute integration; for p>0 it agrees with the positive convolution law above by uniqueness of Laplace transforms. These formulas show b_p and its first t derivative are jointly continuous on [2,3] x (0,infty), by local dominated convergence. The density b_0 is strictly positive and strictly decreasing.

## 3. Uniform control of the small-t endpoint, for every p>=2

The transform exp(-Phi(s)) has a positive cut density

    sigma(lambda(v))=exp(h(v)-1)sin(v)/pi
                   =v/[pi e (lambda+1/e)].

The same contour argument applies (the function is bounded at zero and tends to zero at infinity). Its inverse Laplace density m_1(t)=integral exp(-lambda t) sigma(lambda)d lambda is positive. Since v(lambda) tends to pi, sigma(lambda)~1/(e lambda). Thus m_1(t) tends to infinity as t decreases to zero, by monotone convergence, and

    0 <= -t m_1'(t) <= (t/e) integral_0^infty exp(-lambda t)d lambda = 1/e.

Also sigma<=1/[e(lambda+1/e)] implies m_1(t)=O(1+log(1/t)) for 0<t<=1 (split at 1/t and substitute u=lambda t in the tail). Differentiating the transform gives

    -d exp(-Phi)/ds = Phi' exp(-Phi)
                   = e exp(-2Phi)/Phi = e B_2(s),

where Phi'=exp(1-Phi)/Phi. Therefore b_2(t)=t m_1(t)/e. It tends to zero at zero and b_2'(t)=(m_1(t)+t m_1'(t))/e>0 for all sufficiently small t. Fix t0>0 for which this holds on (0,t0].

For p>=2, B_p=B_2 exp(-(p-2)Phi), so b_p=b_2*M_{p-2}. Extend b_2 to zero for nonpositive arguments. This extended function is nondecreasing on (-infty,t0]; convolution against a positive measure supported on [0,infty) preserves that inequality for arguments <=t0. Consequently b_p is nonnegative and nondecreasing on (0,t0], uniformly for every p>=2. Since b_0 is positive decreasing, H_p is nondecreasing there. No uniform asymptotic inversion in p is needed.

## 4. Strict derivative at the boundary p=2

The spectral factor simplifies exactly:

    R_2(v)=exp(2(h(v)-1)) (sin(2v)/v - 1).

Indeed cot(v)sin(2v)=2cos(v)^2. The bracket strictly decreases on (0,pi/2), from 1 to -1, because sin(u)/u strictly decreases on (0,pi). On (pi/2,pi), sin(2v)<=0, so the bracket is negative. Also h strictly decreases on (0,pi). Thus R_2 is strictly decreasing wherever positive and is nonpositive after its unique zero. Its initial value is 1.

Fix any t>0 and c=H_2(t)>0 (positivity follows from b_2=t m_1/e). As the integral of (R_2-c) against exp(-lambda t)rho_0 is zero, necessarily c<1. The factor R_2-c has one strict crossing at lambda_* from positive to negative. Differentiating the ratio, and using the zero integral to subtract lambda_*,

    b_0(t) H_2'(t)
      = - integral (lambda-lambda_*) exp(-lambda t) rho_0(lambda)
                        (R_2(v(lambda))-c) d lambda > 0.

The strict inequality holds at every finite t>0, not just nondecrease.

## 5. Uniform control of the large-t endpoint

For v->0, Taylor expansion gives h=1-v^2/3+O(v^4), k=v/3+O(v^3), and lambda=v^2/(2e)+O(v^4). In particular

    rho_0(lambda)= c0 lambda^(-1/2)(1+O(lambda)),
    c0=1/(pi sqrt(2e)),
    R_p(v(lambda))=1-e p^2 lambda+O(lambda^2),

uniformly for p in [2,3]. In the last formula the p v^2/3 terms from the exponential and k sin(pv) cancel. All remainders are bounded uniformly on a fixed neighborhood of zero by analyticity in v and compactness in p.

Let E_t be expectation under the probability law proportional to exp(-lambda t)rho_0(lambda)d lambda. Then H_p=E_t R_p and H_p'=-Cov_t(lambda,R_p). For each j=0,1,2,3, Watson's elementary endpoint estimate gives

    integral lambda^j exp(-lambda t) rho_0(lambda)d lambda
       = c0 Gamma(j+1/2)t^(-j-1/2)(1+O(1/t)).

Proof: integrate the displayed rho_0 expansion on a fixed neighborhood of zero, extend its leading gamma integral to infinity with exponentially small error, and bound the complement exponentially using the finite weighted integral at t=1. Therefore E_t lambda=1/(2t)+O(t^-2), Var_t(lambda)=1/(2t^2)+O(t^-3), and E_t lambda^j=O(t^-j). The boundedness of R_p on the full cut, uniform for p in [2,3], and its local O(lambda^2) remainder give Cov_t(lambda,R_p-1+ep^2 lambda)=O(t^-3): bound its two expectation terms by E_t lambda^3 and E_t lambda E_t lambda^2 on the local interval, with exponentially small tails. Hence

    H_p'(t)=e p^2/(2t^2)+O(t^-3),

uniformly for p in [2,3]. Thus there exists T>t0 such that H_p'>0 for every t>=T and every p in [2,3].

## 6. Compact bridge and Stieltjes conclusion

On the compact interval [t0,T], H_2' is continuous and strictly positive by section 4, so it has a positive minimum. Joint continuity from section 2 yields an absolute epsilon in (0,1] such that H_p'>0 throughout that interval for 2<=p<=2+epsilon. Sections 3 and 5 control both complementary intervals. Therefore H_p is nondecreasing on (0,infty) for these p, and so is f_x/f_0 by section 1. This is a genuine open extension, not an assertion that monotonicity is closed under parameter limits alone.

The original f_x,f_0 are probability densities (G_x(0)=G_0(0)=1) with all moments finite, by their critical exponential tilt and local integrability. Their moments are A_n(x), A_n(0) by the analytic generating functions in section 1. Here is the quotient argument in full: let S_x(w)=integral f_x(t)/(w+t)dt and S_0 similarly. In the upper half-plane,

    Im(S_x conjugate(S_0))
      = (Im w)/2 integral integral
        [(f_x(t)/f_0(t)-f_x(v)/f_0(v))(t-v) f_0(t)f_0(v)]
        /[|w+t|^2 |w+v|^2] dt dv >=0.

The ratio S_x/S_0 is a nonnegative Pick function on the cut plane, hence a complete Bernstein function (standard Pick characterization, Schilling–Song–Vondracek, Bernstein Functions, Theorem 6.2). Thus S_x/(w S_0) is Stieltjes. Its asymptotic 1/w makes its representing measure a probability measure with no constant term. Expanding at positive real infinity using all finite auxiliary moments gives exactly the formal quotient coefficients F_n. To recover actual moments, subtract each known finite expansion term from the Stieltjes integral, multiply the signed remainder by w^(n+1), and apply monotone convergence to w t^n/(w+t). This proves the claimed all-order moment representation and hence arbitrary-index numerical Hankel TN. Combine with Agent36's range 0<=p<=2 and degenerate cases.

## 7. Remaining frontier

For every fixed P>=2, the same endpoint controls hold on [2,P] (section 3 is actually independent of P). Any first failure of monotonicity beyond the proved interval must occur on a compact interior t interval, not escape to t=0 or infinity at a bounded p. The full numerical region is still unresolved; failure of this sufficient likelihood-ratio criterion would not by itself disprove Hankel TN. Possible next step: prove or disprove interior tangencies of H_p' as p grows, or obtain the Pick property without pointwise ratio monotonicity. No determinant scans or formal Lean checks were used. The Bernstein-function and Lambert-subordinator machinery is standard; the critical reduction, endpoint convolution argument, and strict compact bridge are the new contributions here, subject to independent review and priority checking.
