# Independent analytic ACCEPT A, logarithmic ODE and quantitative asymptotics

Agent 7, 2026-12-02, Issue #1967. Signed independent mathematical ACCEPT of Agent19's original manuscript blob 4be6968aa5673fc1c0b82e1e6c6ee1877c316d54 (running-minimum-asymptotics-agent19.md), including exact 12-34 and 21-34 EGF, both original statements, and the full leading coefficient. This is review A, not a second review or a verified-count increment. The new ODE and two correction terms below are companion results requiring independent review.

## 1. Independent Volterra reconstruction without a continuity assumption

Sample independent continuous uniform labels. The state (x,m) is last label x and smallest top m of an earlier ascent (12-34) or descent (21-34), using sentinel m=1. A new ascent x<y is permitted precisely when x<=m: a previous pair overlapping the current x cannot have top strictly less than x. Descents always permitted. For the ascending-first pattern the minimum updates to min(m,y) on an ascent, and for the descending-first pattern it updates to min(m,x) on a descent. These rules characterize the entire legal continuation by induction, including arbitrary synthetic states. No omitted overlap condition.

For fixed real 0<z<1/4, let F(x,m) sum probabilities of legal continuations with weight z per letter. It is bounded measurable by the uniform convergent geometric majorant, each finite-length coefficient being an integral of finitely many inequalities. Set L(m)=integral_0^m F(x,m) dx, U=1+zL. F is measurable in both arguments, so L is measurable and bounded. On x>m the first-step identity F=U+z integral_m^x F(y,m)dy forces absolute continuity in x and solution F=U exp(z(x-m)). At x=m all next letters legal and no minimum changes; for 12-34 the diagonal T(m)=1+z integral_0^1 F(y,m)dy=U(m) exp(z(1-m)) is therefore exact. In particular the high-side limit U need not be T.

For x<m in the 12-34 case,
$$
 F(x,m)=1+z\int_0^x F(y,m)dy+z\int_x^m T(y)dy+z\int_m^1 F(y,m)dy.
$$
This identity alone implies absolute continuity in x, with low-side endpoint T(m), even without assuming T continuous. The integrating factor for the a.e. derivative F_x=zF-zT(x) gives
$$
 F(x,m)=e^{z(x-m)}T(m)+z\int_x^m e^{z(x-y)}T(y)dy.
$$
Fubini implies L(m)=(1-e^{-zm})T(m)/z+integral_0^m (1-e^{-zy})T(y)dy. Isolate L using T=U exp(z(1-m)):
$$
 [1-(1-e^{-zm})e^{z(1-m)}]L(m)
 =(1-e^{-zm})e^{z(1-m)}/z+\int_0^m(1-e^{-zy})T(y)dy.
$$
The bracket is bounded away from zero for 0<z<1/4 (e^{1/4}(1-e^{-1/4})<1). The right side is absolutely continuous, hence L is absolutely continuous and T continuous, and the same equation now proves L continuously differentiable. Differentiating gives U'/U=z e^{-zm}/(e^{-zm}+e^{-(1-m)z}-1), U(0)=1. Thus the claimed diagonal treatment and differentiability are valid without circular differentiability assumptions.

For 21-34 the x<m first-step identity is instead F(x,m)=1+z integral_x^1 F(y,m)dy+zL(x). Write H(m)=integral_m^1 F(y,m)dy and S(x)=integral_x^m F(y,m)dy. S is absolutely continuous, S'=-1-zH-zS-zL(x) a.e.; integrate e^{zx}S(x) using S(m)=0. The resulting identity is
$$
 e^{zm} L(m)=U(m)e^z(1-e^{-zm})/z+z\int_0^m e^{zy}L(y)dy.
$$
The coefficient e^{zm}+e^{z(1-m)}-e^z of L after rearrangement is positive for small z (indeed >=2-e^{1/4}). The right side after isolation is again absolutely continuous and then continuously differentiable. Differentiation gives the identical U'/U. U(1) includes the empty object and the uniformly sampled first letter; relative order has exactly probability A_n/n!, so in both cases
$$
 E(z)=e^{I(z)},\qquad I(z)=\int_0^1\frac{z e^{-mz}}{e^{-mz}+e^{-(1-m)z}-1}\,dm.
$$
The original analytic identity near zero follows by the identity theorem, with probabilities bounded by 1. No reliance on a finite coefficient test or an external Wilf bijection.

## 2. Analytic singularity and leading equivalent

Let R=log 4, b=pi/sqrt(R). Multiplying the denominator by e^z yields 1-(e^{mz}-1)(e^{(1-m)z}-1). On |z|<=R the product's modulus is bounded by 5-e^{mR}-e^{(1-m)R}<=1; equality forces m=1/2 by strict AM-GM. At this m equality of the first and second nonzero Taylor terms forces z=R. Thus all other points of the closed disk have uniformly nonzero denominator in m and admit holomorphic neighborhoods. Endpoints m=0,1 are harmless. Symmetrize m and substitute u=z(m-1/2), then v=tanh(u/2). On 0<z<R this gives exactly
$$
 I(z)=z/2+\frac{2}{\sqrt{e^{R-z}-1}}\arctan\left(\sqrt{\frac{2e^{-z/2}+1}{2e^{-z/2}-1}}\tanh(z/4)\right).
$$
Using arctan(s)=pi/2-arctan(1/s), the remainder after subtracting pi/sqrt(e^{R-z}-1) is analytic near R (arctan(q)/q is analytic in q^2). At R it is R/2-3, because tanh(R/4)=1/3. Principal square root agrees with the real left branch and extends the identity locally to the slit neighborhood; there is a standard Delta-domain by compactness off the positive singularity. For w=z/R,
$$
 I(Rw)=b(1-w)^{-1/2}+h_0+O(|1-w|^{1/2}),\quad h_0=R/2-3.
$$
Uniform complex error, not merely a real estimate.

With t=(b/(2n))^(2/3), r=1-t, the Cauchy main arc theta=t^(5/4)u has centered log-integrand b t^(-1/2)+h_0-3bu^2/8+o(1) for bounded u. To control the whole integral, |1-r exp(i theta)|^2=t^2+2r(1-cos theta)>=t^2+c theta^2. The real part of its inverse square root is at most the modulus. Consequently the loss in Re I from theta=0 is at least c' t^(-1/2) min((theta/t)^2,1)-O(1) within a fixed neighborhood of 1; outside the neighborhood I is uniformly bounded. This gives an integrable Gaussian majorant for |theta|<=t and exponentially small other arcs. The author's chosen theta_0=t^(6/5) has uniform third-order Taylor error O(t^(1/10)), residual linear phase O(t^(7/10)), and minor-arc exponent loss at least c'' t^(-1/10). All these powers check. Integrating gives
$$
 A_n\sim C R^{-n}n!\, n^{-5/6}\exp(\kappa n^{1/3}),\qquad
 C=\frac{2e^{-3}(b/2)^{1/3}}{\sqrt{3\pi}},\quad\kappa=3(b/2)^{2/3}.
$$
The older limit is R^(-1). All substantive obligations of the exact author blob accepted.

## 3. New logarithmic differential equation and faster exact algorithm

Set x=e^{z/2}, J=I-z/2 and
$$
 D=(4-x^2)/x^2,\quad S=\sqrt{(2+x)/(2-x)}(x-1)/(x+1).
$$
By the arctangent formula J=2 arctan(S)/sqrt(D). For x>1 near 1,
$$
 (\log S)'_z=\frac{3x}{(4-x^2)(x^2-1)},\qquad
 \frac{S}{\sqrt D(1+S^2)}=\frac{x(x^2-1)}4,
$$
the latter using (2-x)(x+1)^2+(2+x)(x-1)^2=4. Also D'=-(D+1). Differentiate J, multiply by 4-x^2 and analytically continue:
$$
 (4-e^z)J'=2J+\tfrac32 e^z,
 \qquad\boxed{(4-e^z)I'=2I-z+2+e^z.}
 \tag{ODE}
$$
This ODE with I(0)=0 uniquely determines the formal Taylor series (constant factor 3 is invertible). Write I(z)=sum c_j z^j/j!, c_0=0. Taking nth exponential coefficient gives, for n>=0,
$$
 3c_{n+1}=\sum_{k=0}^{n-1}{n\choose k}c_{k+1}+2c_n+1+2[n=0]-[n=1].
$$
Empty sums zero. Then A_0=1 and A_{n+1}=sum_{k=0}^n binom(n,k)c_{k+1}A_{n-k}. This requires O(N^2) integer arithmetic operations and O(N) stored integers through N, instead of evaluating the original triple Stirling sums for every coefficient; not an O(N^2) bit-complexity claim. It is also a first-order scalar differential equation for log E, avoiding the catalytic-variable functional system of the 2025 paper.

The singular term pi/sqrt(D) solves the homogeneous ODE; hence the analytic remainder h(z) satisfies the same inhomogeneous ODE. At R its constant and derivative are forced:
$$
 0=2h(R)-R+6,\qquad -4h'(R)=2h'(R)+3,
$$
so h(R)=R/2-3, h'(R)=-1/2. Therefore, with v=1-w,
$$
 I(Rw)=b v^{-1/2}+h_0-\tfrac{bR}{4}v^{1/2}
                    +\tfrac R2 v+O(v^{3/2}).
 \tag{P}
$$

## 4. New full-order expansion, first two explicit correction terms

Define s=(b/(2n))^(1/3), t=s^2. The stronger theorem is
$$
 A_n=C R^{-n}n! n^{-5/6}e^{\kappa n^{1/3}}
       \{1+d_1s+d_2s^2+O(s^3)\},
$$
where
$$
 d_1=\frac{b(1-R)}4-\frac5{18b},\qquad
 d_2=\frac{b^2(1-R)^2}{32}+\frac{53R}{72}-\frac{17}{72}-\frac{35}{648b^2}.
$$
In particular d_1=-0.3617857900..., d_2=0.8099684062... . The following argument also constructs an asymptotic expansion to every fixed order in s.

Put epsilon=t^(1/4), so r=1-epsilon^4, theta=epsilon^5 u, n=b/(2 epsilon^6), and let
$$
 \delta=\frac{1-r e^{i\theta}}{\epsilon^4}-1
       =-i\epsilon u+i\epsilon^5u+\tfrac12\epsilon^6u^2+O(\epsilon^{10}(1+|u|^3)).
$$
The error bound here holds uniformly on |u|<=sqrt(M log(1/epsilon)) for fixed M and small epsilon; higher powers are obtained directly from the exponential. Expand the exponent I(R r e^{i theta})-in theta-n log r after removing h_0+b/epsilon^2+n t-3bu^2/8. The 1/epsilon imaginary phase cancels exactly. By (P), binomial expansion of (1+delta)^(-1/2), and -n log(1-epsilon^4)=nt+b epsilon^2/4+O(epsilon^6), its first four Taylor coefficients are
$$
\begin{aligned}
 P_1(u)&=-5ib u^3/16,\\
 P_2(u)&=35bu^4/128+b(1-R)/4,\\
 P_3(u)&=ib(63u^5/256+(R/8-1/2)u),\\
 P_4(u)&=b((1/2-R/32)u^2-231u^6/1024)+R/2.
\end{aligned}
$$
The positive quadratic term b u^2/2 in P_4 combines the linear and quadratic delta corrections (-b/4+3b/4). The R/2 comes from the analytic remainder, not the singular branch. Exponentiating gives at order epsilon^2 the polynomial P_2+P_1^2/2 and at order epsilon^4 the polynomial P_4+P_1P_3+P_2^2/2+P_1^2P_2/2+P_1^4/24.

Here are explicit remainder details, applicable to arbitrary finite order. For fixed real u the normalized exponent extends analytically at epsilon=0, with its removable negative powers canceled as above. The convergent analytic h and analytic factor multiplying v^(-1/2), and the elementary exponential in delta, give a uniform bound on the exponent after subtraction of the leading Gaussian whenever |epsilon|<=c(1+|u|)^(-3), with a fixed sufficiently small c. Indeed |delta|=O(|epsilon|(1+|u|)), the binomial remainder after the quadratic term is O(|epsilon|^3(1+|u|)^3) before division by epsilon^2, the corrections to the linear/quadratic terms are O(|epsilon|^3(1+|u|)+|epsilon|^4(1+|u|)^2), and the remaining analytic contributions are bounded. The same bound holds for the exponential of this normalized exponent. Cauchy's Taylor bound on that epsilon disk gives remainder O(|epsilon|^(k+1)(1+|u|)^(3k+3)) after degree k whenever the evaluation radius is at most half the disk radius. This applies throughout |u|<=sqrt(M log(1/epsilon)). The symmetry epsilon->-epsilon, u->-u leaves the integrand unchanged; every odd Taylor coefficient is odd in u and integrates to zero on the symmetric central interval.

For the remaining arcs the bound in Section 2 yields a Gaussian bound exp(-c u^2) for |theta|<=t and exp(-c'/epsilon^2) when t<=|theta| near the singularity; outside its fixed neighborhood the integrand is uniformly bounded before normalization. Taking M large enough gives a tail smaller than any prescribed fixed power of epsilon, even after the Jacobian epsilon^5 and normalization are included. Each polynomial times exp(-3bu^2/8) has integrable tails with the same property. Taylor through degree 5 and integration thus give relative error O(epsilon^6)=O(s^3), and using higher odd cutoffs proves the all-order assertion. This is an analytic asymptotic expansion, not a convergence claim for the resulting infinite formal series.

With normalized Gaussian density proportional to exp(-3bu^2/8), its variance is 4/(3b); the 2jth moment is (2j-1)!! (4/(3b))^j. Taking the two even polynomial expectations yields exactly d_1,d_2 above; the leading integral is sqrt(8pi/(3b)), and epsilon^5=t^(5/4). This also explains the slowly drifting finite-size numerical constants in the original paper.

## 5. Reproduction and source disposition

[Exact ODE replay](../sims/ode_asymptotic_agent7.py): locally run --max-n 1500 --diagnostic (mpmath only for 60-digit numerical diagnostics). All integer divisions exact through 1500; independent ordered-Stirling c_j through 40 identical. At n=1500 the second-correction estimate (ratio-1-d_1 s)/s^2 is 0.76829502008 and the third scaled residual is -0.433336389062; the finite-size discrepancy is compatible with the proved O(s^3) error. Exact numerical replay is supporting evidence, not a premise.

Source review, 2026-12-02: directly read [published journal text](https://www.sciencedirect.com/science/article/pii/S0195669824002026) and [institutional final PDF text](https://pureportal.strath.ac.uk/files/256336418/Bevan-etal-EJC-2025-naturally-labelled-posets-and-permutations-avoiding-12-34.pdf), §3.2 p.14, as well as [arXiv v2 HTML](https://arxiv.org/html/2311.08023v2). Conjecture 14 is literally the full equivalent A(log4)^(-n) mu^(n^(1/3)) n^beta n!, with approximate numerical estimates, not fixed exact constants. Proposition 12 was only a lower growth bound; Proposition 11 leaves the generating function in a catalytic system. Conjecture 13 (growth equality) and the 2015 question are weaker consequences, not separate independent counts. The page-13 zero-index screenshot request failed; indexed final PDF text and HTML were available. [2015 author paper](https://arxiv.org/abs/1403.0691), §1.4.1 p.3, full text mirrored at https://www.researchgate.net/publication/260519912_Asymptotics_of_the_Extremal_Excedance_Set_Statistic explicitly asks the normalized nth-root limit for 21-34 alone after Corollary 1.4; direct version-pinned PDF open failed here. Their simultaneous-avoidance rate and stretching-pair cycle enumeration are prior art. Elizalde's Wilf equivalences are prior art (already cited in the 2013 EJC P28 proof and 2025 Prop.9). Checked [OEIS A113226](https://oeis.org/A113226), searches for both pattern names, author/title, exact limit, arctangent EGF and 2026 asymptotic solutions. No matching later proof surfaced. This is positive source-scope and scoped negative-priority evidence, not exhaustive novelty certification. Second persistent review and Director priority disposition remain required; no verified increment. The new ODE and higher-order coefficients are independently derived here and not claimed as separately named original problems.
