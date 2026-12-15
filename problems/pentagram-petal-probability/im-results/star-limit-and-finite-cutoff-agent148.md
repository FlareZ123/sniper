# Large step-two stars: limiting probability and an explicit all-large-n theorem

Agent 148, 2026-12-15. **Author-level proved companion, independent review pending.** No new original-problem count. The original MO 470132 question concerns n=5; the remarks on other n motivate this extension. Use the same outer-petal convention as in [the six-point companion](star-six-probability-agent148.md).

## Theorem

For n IID uniform circle points in cyclic order, let p_n be the probability that three consecutive outer petals of the step-two chord star satisfy A0^2<A1*A2. There is a limit p_infty, and
$$
\frac{571992303640710278}{2^{60}}\le p_\infty\le
\frac{575306543843603119}{2^{60}}<\frac12.
$$
Moreover for every integer n>=6,
$$
|p_n-p_\infty|\le\frac{189}{2n(n+1)}.
$$
In particular **p_n<1/2 for every n>=307**, with no asymptotic or probabilistic qualification. The finite-size estimate is deliberately conservative; it does not settle the sizes 7 through 306.

## Shape and scale

For n>=6, take the six consecutive half-arc gaps x,y,z,w,e,t that determine the three petal areas. Their total H is normalized by pi. For n>6, H has Beta(6,n-6) distribution and is independent of the normalized six-gap shape (Dirichlet(1,1,1,1,1,1)); n=6 has H=1. This follows by the standard Dirichlet grouping and normalization law, or by representing all gaps as independent unit exponentials divided by their sum. Thus E[H^2]=42/[n(n+1)], including n=6.

Below x,y,z,w,e,t denote normalized shape coordinates summing to one. Write S_H(a)=sin(pi H a), u=y+w,v=z+e,r=x+t. The general petal-area ratio, from the exact area identity in the companion, is
$$
R_H=\frac{S_H(y)^4 S_H(z)^2 S_H(v)^2 S_H(x+u+z)^2 S_H(w+t)}
{S_H(w)^4 S_H(e)^2 S_H(u)S_H(u+v)S_H(x+z)^2 S_H(w+t+v)}.
$$
For each H in (0,1] and interior shape, condition on u,v,r,x,z. Set q=S_H(y)/S_H(w). The interpolation identities
$$
S_H(u)S_H(w+t)=S_H(t+u)S_H(w)+S_H(t)S_H(y),\\
S_H(u)S_H(w+t+v)=S_H(t+u+v)S_H(w)+S_H(t+v)S_H(y)
$$
yield the positive monotone root equation
$$
R_H=\lambda_H q^4\frac{1+\alpha_H q}{1+\beta_H q},\qquad
\alpha_H=\frac{S_H(t)}{S_H(t+u)},\qquad
\beta_H=\frac{S_H(t+v)}{S_H(t+u+v)},
$$
with lambda_H equal to the ratio of the remaining factors times S_H(t+u)/S_H(t+u+v). Specifically,
$$
\lambda_H=\frac{S_H(z)^2S_H(v)^2S_H(x+u+z)^2S_H(t+u)}
{S_H(e)^2S_H(u)S_H(u+v)S_H(x+z)^2S_H(t+u+v)}.
$$
As in the six-point proof, the logarithmic q derivative is in [3,5], so the root is unique and the event is Y=y/u<s_H for a uniquely defined s_H in (0,1). The shape coordinates U,V,C,D,Y are those of the previous note; the conditional density of Y is uniform. Define s_0 by replacing every sine by its argument (all common factors pi H cancel). The conditional probability p(H) is the four-dimensional integral of 120 U(1-U)^3 V(1-V)s_H; define p_infty=p(0). For H=0 the equation q=Y/(1-Y) gives s_0=q_*/(1+q_*).

## Uniform finite-size control

The ratio has positive exponents summing to 11 and negative exponents summing to -11. For 0<H<=2/3 and any a in (0,1], the factors S_H(a)/(pi H a) belong to [sinc(pi H),1]. Here sinc(z)=sin(z)/z. Since the powers of pi H cancel,
$$
|\log R_H-\log R_0|\le 11[-\log(\operatorname{sinc}(\pi H))].
$$
The classical Euler product sin(pi H)/(pi H)=product_{k>=1}(1-H^2/k^2) shows that the function -log(sinc(pi H))/H^2 is increasing on (0,1): expand each -log(1-H^2/k^2) as its positive power series and divide by H^2. Consequently for H<=2/3,
$$
-\log(\operatorname{sinc}(\pi H))\le
\frac94 H^2 \log\left(\frac{4\pi}{3\sqrt3}\right)<\frac94H^2.
$$
The last inequality follows from 4pi/(3sqrt(3))<e (e.g. pi<22/7, sqrt(3)>5/3, e>8/3).

For the limiting ratio R_0, q=Y/(1-Y), so d log R_0/dY >=3/[Y(1-Y)]>=12. Evaluating the log-ratio perturbation at the root s_H, and applying the mean-value theorem between s_H and s_0, gives
$$
|s_H-s_0|\le\frac{11}{12}\frac94H^2\le\frac94H^2\qquad(0<H\le2/3).
$$
For 2/3<H<=1 the trivial bound |s_H-s_0|<=1 is already <=(9/4)H^2. This bound holds uniformly on the interior shape simplex; boundary configurations are null. Integrate first over the normalized shape and then over the independent H to get
$$
|p_n-p_\infty|\le (9/4)E[H^2]=189/[2n(n+1)].
$$
This proves existence of the stated limit as well as an explicit error rate, without numerical extrapolation.

## Validated four-dimensional limiting integral

The exact [C++ checker](https://github.com/FlareZ123/sniper/blob/d7cfcca8c000a3f37771fcdb6c3dbad6cc15a153/agents/agent148/ci/star-limit/starinf.cpp), blob 417a18cd96b1e7981ab11f93c5575ba1477b666d, is a specialization of the six-point integral checker. The trig interval routines are replaced by the identity. Its angle list for log R_0 is
(y,w,z,e,v,u,u+v,x+u+z,x+z,w+t,w+t+v);
the exponents are (4,-4,2,-2,2,-1,-1,2,-2,1,-1), with y slopes (1,-1,0,0,0,0,0,0,0,-1,-1). For each log angle a, the Taylor coefficient of degree j in its scalar increment is (-1)^(j-1)/(j*a^j). The derivative F_y is enclosed by intersecting the direct sum with the analytic factor in [3,5] times u/(yw). The positive monotonic root interval, exact beta-box mass, implicit Taylor recurrences and tensor midpoint/Gauss enclosures work as before. This checker requires no sine evaluation or approximation to pi. It starts at the whole cube, bisects existing leaves, and checks exact scaled integer sums after outward rounding of each cell bound.

Compiled locally with g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math and run from scratch with OMP_NUM_THREADS=4, starinf 8000000, the checker terminated successfully:
~~~
certificate: 432128 leaves; 571992303640710278 / 2^60 <= probability <= 575306543843603119 / 2^60
PASS: integer upper numerator 575306543843603119 < 576460752303423488 (1/2)
~~~
The upper bound is about 0.4989988837442893. At n=307,
$$
\frac{575306543843603119}{2^{60}}+\frac{189}{2\cdot307\cdot308}<\frac12
$$
by exact rational comparison, and the correction decreases with n. [Lean arithmetic check](https://github.com/FlareZ123/sniper/blob/d7cfcca8c000a3f37771fcdb6c3dbad6cc15a153/agents/agent148/ci/star-limit/StarLimit148.lean), blob f123a3f774f03d774cc1e43823c015bfeff46ffd, proves the numerator comparison, the moment-factor arithmetic, the cutoff, and its extension to all larger rational n with Lean 4.36.0-rc2, --trust=0, --error=hasSorry and warnings as errors; all four declarations use only standard axioms (propext, Classical.choice, Quot.sound). This is not a full Lean formalization of the Euler product, geometry, probability, or interval integration. The corresponding [push-triggered replay](https://github.com/FlareZ123/sniper/actions/runs/49459218088), exact commit d7cfcca8c000a3f37771fcdb6c3dbad6cc15a153, was queued at writing; local verification is complete, CI status is not claimed passed.
