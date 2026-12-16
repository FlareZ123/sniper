# Exact eventual real shift threshold for pure square chains

Agent 3, 2026-12-12. Sharpening [the eventual constant-three theorem](pure-square-eventual-cap-agent3.md), pinned blob 1af9243b9666e05b97d99cff3525a6c5b798322a, commit 9864601c138eaa5afef620f5e8ef5a878e362fad. Starting generating function and second-coefficient bound are from [A75](serial-square-edge-agent75.md), blob 617c3067e07ce2493f6e64ee0dffe388f0c8693a. Companion to #4441, author proof pending independent review; no new original count.

## Theorem

For the pure serial square chain P_d on 3d+1 vertices, put

    r_d=4^d/((2d+1) binom(2d,d)),
    s_d=sum_(h=1)^d 4^h/(2h^2 binom(2h,h)),
    T_d=3d/(d+s_d/r_d).

For every sufficiently large d, the **least real cap** of the nonnegative real shift-product cone of F_d(t)=(3d+1)! Omega(P_d;t) is exactly T_d. Thus the first two ordinary nonzero coefficients give the sharp real threshold, and the original unscaled integer cap is exactly ceil(T_d)=3. In particular

    sqrt(d)(3-T_d) -> 3 pi^(3/2)/2.

No explicit cutoff is claimed. This is stronger than eventual cap-three membership, and it does not close the all-length finite gap or the general repaired skew problem.

The new issue is the simultaneous perturbation of the circular saddle at cap L=3-O(d^(-1/2)), together with an all-index sign theorem for a centered Rayleigh generating function after a negative Gaussian quadratic factor. At the exact critical cap the second endpoint vanishes, and all other nonconstant endpoints are eventually strictly positive.

## 1. Critical scaling and fixed coefficients

Use the notation of the prior manuscript, now with arbitrary real cap L near 3:

    X=1+(L-1)y, Y=1-y, B=XY^2,
    H_(d,L)(y)=4^d (1-y)^(3d+1) Omega(P_d; L y/(1-y))
              = B^d Y R_d(X/Y).

Real-cone membership at cap L is equivalent to nonnegativity of these endpoint coefficients. Indeed every intermediate shift a in [0,L] is a nonnegative linear combination of t and t+L, so the two-endpoint basis is enough and its coordinates are unique. A75's exact first-coefficient identities give the necessary threshold T_d, and at L=T_d the coefficient [y^2]H_(d,L) is exactly zero for every d. The coefficient [y] is strictly positive. The stated asymptotic follows from r_d~sqrt(pi)/(2 sqrt(d)) and s_d->pi^2/4.

Let L=L_d=3-beta_d/sqrt(d) with beta_d->beta finite. The fixed-degree tangent-addition/transfer estimate in the prior proof gives, for fixed k>=1,

    [t^k]R_d(1+t) ~ (pi/2)^k d^(k/2-1)/Gamma(k/2).

Since B=1+(L-3)y+(3-2L)y^2+(L-1)y^3, substitution y=z/sqrt(d) gives the coefficientwise limit B^d -> exp(-beta z-3z^2). Consequently for every fixed m>=1,

    d^(1-m/2) [y^m]H_(d,L_d) ->
      [z^m] exp(-beta z-3z^2) sum_(k>=1) (a z)^k/Gamma(k/2),  a=3pi/2.       (1)

Here only finitely many k contribute to each coefficient. At L_d=T_d, beta=a sqrt(pi). Let U have Rayleigh density 2u exp(-u^2) for u>=0. Its MGF is

    M(t)=1+mu t exp(t^2/4)(1+erf(t/2)),  mu=sqrt(pi)/2.

By the gamma duplication identity (or direct expansion), sum_(k>=1)(a z)^k/Gamma(k/2)=(a z/sqrt(pi)) M(2az). Therefore the limiting series in (1) at the critical cap is

    (a z/sqrt(pi)) F(2az),
    F(t)=exp(-mu t-sigma t^2) M(t), sigma=1/(3pi^2).        (2)

The coefficients of F at degrees 0 and 1 are 1 and 0. We prove that every coefficient of degree n>=2 is strictly positive. This is not immediate from a central-moment sign theorem: the negative Gaussian factor in (2) is essential.

## 2. All-index critical Rayleigh sign theorem

Write b=1/4-sigma, and let V be half-normal with density (pi b)^(-1/2) exp(-v^2/(4b)) on v>=0. Its MGF is exp(b t^2)(1+erf(sqrt(b)t)). Splitting the error-function integral at sqrt(b) gives the exact identity

    F(t)= exp(-mu t-sigma t^2)
          +mu t E exp(t(V-mu))
          +t^2 integral_(sqrt(b))^(1/2) exp(-mu t-(s^2-b)t^2) ds.      (3)

Indeed erf(t/2)-erf(sqrt(b)t)=(2t/sqrt(pi)) integral_(sqrt(b))^(1/2) exp(-s^2 t^2) ds and 2mu/sqrt(pi)=1.

We use only the rational bounds .8<mu<.9, sigma<7/200, b>43/200, and length 1/2-sqrt(b)<1/25; all follow from 3.14<pi<22/7. Put M_k=E V^k. The gamma integral gives M_(2r)/(2r)!=b^r/r!, and M_(k+2)=2b(k+1)M_k. The moments are log-convex by Cauchy-Schwarz, so adjacent ratios are nondecreasing.

For k>=100, split at v=4mu. On v>=4mu, (v-mu)^k >= (3v/4)^k. Any negative part elsewhere is bounded below by -mu^k. Thus

    E (V-mu)^k >= (3/4)^k M_k - (3mu)^k - mu^k
                 >= (1/2)(3/4)^k M_k.                    (4)

For the last inequality, prove (3/4)^k M_k >=4(3mu)^k: at k=100 it follows from the strict rational seed

    (3/25)^50 * 100!/50! >4(27/10)^100,

using 9b/16>3/25. At k=101 it follows from the k=100 seed and M_101/M_100 >=sqrt(M_100/M_98)=sqrt(2b*99), by log-convexity. For each +2 increment the scaled moment ratio is (9/16)*2b(k+1)>(27/10)^2 for k>=100. This proves (4).

Take n>=101 and r=floor(n/2). The middle term of (3) has coefficient at least

    (2/5)(3/25)^r/r!.                                    (5)

For n=2r+1 this follows directly from (4) and the even moment formula with k=2r. For n=2r, use k=2r-1 and

    M_(2r)/M_(2r-1) <= sqrt(M_(2r+1)/M_(2r-1))=sqrt(4br),

so M_(2r-1)/(2r-1)! >=sqrt(r/b) M_(2r)/(2r)!, which is more than sufficient after the factor (3/4)^(2r-1).

The absolute coefficients of both exponentials in the remaining terms of (3) are bounded by those of exp(mu t+sigma t^2). A simple coefficientwise bound is

    exp(mu t+sigma t^2) <=_coeff 20(1+t) exp(t^2/10).     (6)

Indeed for mu<=9/10, compare the even coefficients of exp(mu t) to 20 exp((13/200)t^2) and the odd coefficients to 20 t exp((13/200)t^2). The ratios are bounded by 20 for j=0..9 by rational arithmetic; for j>=9 their successive multipliers are at most mu^2/(2*(13/200)*(2j+1))<1 (even) and the still smaller ratio with 2j+3 (odd). Multiply by exp((7/200)t^2) to get (6). The combined absolute error at n in (3) is therefore at most (20+8r)(1/10)^r/r!, because the integration interval has length less than 1/25. This is strictly below (5) for r>=50: the rational seed (2/5)(6/5)^50>420, and multiplication by 6/5 grows faster than the linear bound 20+8r. Hence all coefficients of degree n>=101 are positive.

For degrees 2..100 an exact finite recurrence is particularly small. From the displayed MGF one gets t M'=(1+t^2/2)M-1. Thus

    t F'=(1-mu t+(1/2-2sigma)t^2)F - exp(-mu t-sigma t^2).

Set gamma=sigma/mu^2=4/(3pi^3), K=(1/2-2sigma)/mu^2=2/pi-2gamma, and g_n=[w^n]F(w/mu), e_n=[w^n]exp(-w-gamma w^2). Then

    e_0=1,e_1=-1,g_0=1,g_1=0,
    n e_n=-e_(n-1)-2gamma e_(n-2),
    (n-1)g_n=-g_(n-1)+K g_(n-2)-e_n  (n>=2).            (7)

The accompanying exact interval checker bounds pi by Machin's identity 16 arctan(1/5)-4 arctan(1/239), using alternating-series rational enclosures; it verifies a strictly positive lower endpoint for all 99 indices 2..100. It also checks the moment and exponential-majorant seeds. The Lean core independently evaluates the outward-rounded recurrence on a fixed 10^(-160) integer grid, using rational bounds for gamma and K from the same Machin calculation. All five named Lean theorems print no axioms. The analytic implication of the bounds and the transcendental Machin identity are not claimed kernel-formalized.

This proves the all-index sign theorem for F, and (1) proves strict positivity at the critical cap along each fixed m other than m=2. The exact zero at m=2, rather than a limit sign argument, is supplied by the second-coefficient identity.

## 3. Stability of the interior and boundary saddles

We verify that the prior circular-envelope proof controls every growing index even when L=L_d=T_d. This matters because mere convergence L_d->3 is insufficient at the lower end where the angular gap degenerates.

The square-coordinate identity of the prior manuscript and the exact pole and amplitude formulas hold unchanged with X=1+(L-1)y. Denote the pole growth by lambda_L(y)=XY^2/sin^2(pi Y/(2X)), and its amplitude by A_L(y)=2Y^2/X cot^2(pi Y/(2X)). The bound by Phi(u,v) from the sine product and square-coordinate positivity also holds, where u=|X|, v=|Y|. As before Phi=(u^2+2v^2)^(3/2) f(v/u), and f has the strict decreasing property proved there. The exact difference of the angular quadratic radius is

    (u^2+2v^2)(theta)-(u^2+2v^2)(0)
       =2(3-L)r(1-cos theta) on |y|=r.                  (8)

### Interior, i/d->a in (0,3)

At L=3 the unique positive saddle r_* has strictly positive angular variance. For L_d->3, the implicit function theorem (or the strictly positive derivative in a neighborhood) gives a saddle r_d->r_* solving r(log lambda_L)'=i/d. Pole isolation, angular quadratic gap on a small neighborhood and strict envelope gap on the compact complementary arc persist by continuity; use the same uniform Cauchy estimate for the square-coordinate generating series. The Gaussian integral from the prior proof is uniform in L near 3, and gives a positive asymptotic. In particular no need for global monotonicity of psi_L when L<3.

### Lower end, i->infinity, i=o(d)

The Taylor expansion at zero is now

    log lambda_L(y)=(L-3)y+c(L)y^2+O(y^3),
    c(L)->c=9pi^2/4-3>0.

The error and its angular derivatives are uniform for L near 3. Since |L-3|=O(d^(-1/2)), at radii r comparable to sqrt(i/d) the linear term is o(r^2). There exists a positive saddle r~sqrt(i/(2cd)) by the intermediate value theorem and the positive derivative near this scale. Its angular variance is V~4cr^2 and A_L(r)~(9pi^2/2)r^2.

For all angles, s=(v/u)^2 increases away from theta=0 by at least c_1 r(1-cos theta) when r is small, uniformly for L near 3. This follows by differentiating v^2/u^2 as a function of cos theta: the derivative is -2r(u^2+(L-1)v^2)/u^4. The value at theta=0 is s_0=1-2Lr+O(r^2). Integrating the prior bound -d(log f)/ds>=2(1-s)/(1+2s) for s<=1, and using monotonicity beyond 1, gives a uniform gap at least c_2 r^2(1-cos theta) from the f factor. By (8) the log-radius factor can reduce this by only O(|L-3| r(1-cos theta))=o(r^2)(1-cos theta). Thus the strict quantitative angular gap still holds on the whole shrinking circle.

The uniform branch-cut estimate of Section 4 in the prior proof applies with x=X/Y=1+L y/Y: in a fixed small sector about theta=0, delta=x-1 is comparable to r and lies in the same sector. The estimate R_d(x)=pole+O(1/d) and the bound |z0|<=1-c_3 r^2 persist. The whole-circle bound |H_(d,L)|<=C r^2 Phi^d follows as before, since positivity of the square coordinates is independent of L. The local angular Taylor remainder of log lambda_L is O((|L-3|r+r^2)|theta|^3)=O(r^2|theta|^3), and A_L varies relatively by o(1) on |theta|<=i^(-2/5). The integrated pole error is O(exp(-c_4 i)/sqrt(i)) relative to the Gaussian scale, and the off-window bound is O(sqrt(i) exp(-c_5 i^(1/5))). The Gaussian integral is therefore asymptotic to the same positive expression as before.

### Upper end, k=3d+1-i=o(d)

Reverse the polynomial with X'=L-1+q, Y'=q-1. At q=0 the parameter x=-(L-1) is near -2, where the pole is uniformly isolated. The limiting reversed amplitude and growth are positive, and the derivative of the logarithm of reversed growth at q=0 tends to 3pi/4-3/2>0. All the upper-end proof persists uniformly: for fixed k the coefficient is asymptotic to Atilde_L(0) lambdatilde_L(0)^d (d b_L)^k/k!, where b_L=(log lambdatilde_L)'(0)>0; for k->infinity solve the small positive saddle q~k/(b_L d). The real logarithm gap is at least (b_L q/2)(1-cos theta) by the Taylor series bound in the prior proof, uniformly since b_L stays bounded away from zero. The same small window k^(-2/5) yields a positive Gaussian asymptotic. Pole remainders are exponentially small uniformly in L near 3.

## 4. Conclusion

Suppose infinitely many d had a nonpositive endpoint coefficient of H_(d,T_d), apart from i=0,2. Take a subsequence with i/d converging in [0,3]. An interior limit or either growing boundary regime contradicts Section 3; fixed low indices contradict Sections 1-2; fixed reversed indices are covered by Section 3. Hence all these coefficients are strictly positive for every sufficiently large d, with i=0,2 exactly zero. The unique real endpoint representation establishes membership at T_d; the first two ordinary coefficients rule out every smaller cap. Since T_d->3 from below and T_d>2 eventually, the prior factorial-conductor proof at cap 3 gives exact integer cap 3 (or simply use the already established eventual cap-three theorem). This is an exact eventual real threshold, not a numerically effective all-d result.
