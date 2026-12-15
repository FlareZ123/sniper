# General stars: negative second-order coefficient and cutoff n>=28

Agent 148, 2026-12-15. **Author-level proved companion, independent review pending.** This improves the concurrent [A137 cutoff n>=148](independent-review-and-star-limit-agent137.md) and independently derives and encloses the unresolved second-order coefficient in that note. It uses A137's tighter rigorously enclosed p_infty<0.4979, independently corroborated by the coarser [A148 limiting certificate](star-limit-and-finite-cutoff-agent148.md). The original pentagram is already verified; no additional original count.

## Theorem

Use the random step-two star probability p_n and the local-total conditional probability P(S) (S in [0,pi]) from the linked companion notes. There is a second-order coefficient kappa with
$$
P(S)=p_\infty+\kappa S^2+O(S^4),\qquad
\frac{-166019269316653}{2^{60}}\le\kappa\le
\frac{-57651927406433}{2^{60}}<0.
$$
In particular -0.001<kappa<0. A new shape-averaged error estimate, with an explicit constant, is
$$
|P(S)-p_\infty-\kappa S^2|\le\frac{69269}{13608000}S^4
\quad(0\le S\le2).
$$
Averaging and bounding the remaining scale tail proves
$$
\boxed{p_n<1/2\quad\text{for every integer } n\ge28.}
$$
This improves the previous 148 cutoff and leaves only 7<=n<=27 unsettled by the combined verified original n=5 and author-level n=6 and n>=28 companions.

## 1. Conditional equation and shape polynomials

Use normalized six-gap shape (x,y,z,w,e,t) with sum one, and u=y+w,v=z+e,r=x+t. Conditional on the four independent variables of the A148 shape chart, Y=y/u is uniform. In this note S is the physical six-gap half-angle sum (not normalized by pi). Write F_S(Y)=log(A0^2/(A1 A2)). The sine ratio formula of the previous A148 note gives, with a_j and W_j,
$$
a=(y,w,z,e,v,u,u+v,x+u+z,x+z,w+t,w+t+v),\\
W=(4,-4,2,-2,2,-1,-1,2,-2,1,-1),\qquad
F_S(Y)=\sum_j W_j \log\sin(Sa_j).
$$
The positive and negative weights each have magnitude sum 11, so F_0(Y)=sum W_j log(a_j) is the homogeneous limit. Both F_S and F_0 are strictly increasing in Y, with unique zero s_S,s_0. For the limiting equation set q=Y/(1-Y) and Zlog=log q. Then
$$
F_0(Zlog)=\log\lambda+4 Zlog+\log(1+\alpha e^{Zlog})-\log(1+\beta e^{Zlog}),
$$
where alpha,beta,lambda are the positive rational shape parameters from the earlier proof. Hence 3<=F'_0(Zlog)<=5 and |F''_0(Zlog)|<=1/4 (difference of two logistic derivatives).

Let P_2(Y) be the sum of W_j a_j^2 for positive weights and N_2(Y) the sum of (-W_j)a_j^2 for negative weights. Write D=P_2-N_2. Explicitly
$$
P_2=4y^2+2z^2+2v^2+2(x+u+z)^2+(w+t)^2,\\
N_2=4w^2+2e^2+u^2+(u+v)^2+2(x+z)^2+(w+t+v)^2.
$$
Both are convex in Y and in the full simplex. Their vertex maxima in the full simplex give P_2<=6,N_2<=7, hence -7<=D<=6. A sharper shape-dependent majorant, independent of Y, is
$$
M=7u^2+4ux+4uz+4ue+2ut+2x^2+4xz+6z^2+4ze+2zt+4e^2+2et+t^2.
$$
Indeed, the polynomials P_2(0),P_2(1),N_2(0),N_2(1) are all bounded above by M after substituting v=z+e. The respective differences are
$$
2e^2+2et+4eu+2tz+4u^2,\\
2e^2+2et+4eu+2tu+2tz+u^2,\\
4ux+2z^2,\\
2eu+2tu+5u^2+4ux+2uz+2z^2.
$$
They have nonnegative coefficients. Convexity yields P_2,N_2<=M throughout 0<=Y<=1. Also direct expansion gives
$$
D=2(-tv+4u^2Y-2u^2+uvY-2uv+2ux+2uz-v^2+2vz).
$$
Thus the absolute derivative of D with respect to Zlog is at most L=(8u^2+2uv)/4=2u^2+uv/2, because dY/dZlog=Y(1-Y)<=1/4.

## 2. Uniform fourth-order remainder with shape averaging

Put ell(s)=log(sin(s)/s). The Euler product and its positive log expansion give, for 0<=s<=2,
$$
0\le-\ell(s)\le s^2/5,\qquad
0\le-\ell(s)-s^2/6\le s^4/100.
$$
For the first inequality, -ell(s)/s^2 is increasing, and -ell(2)<4/5: the alternating sine lower witness 1-4/6+16/120-64/5040 multiplied by the positive exponential partial sum 1+4/5+(4/5)^2/2+(4/5)^3/6+(4/5)^4/24 is greater than one by exact rational arithmetic. For the second, apply -log(1-h)-h<=h^2/[2(1-h)] in the Euler product and use zeta(4)=pi^4/90. This gives s^4/[180(1-(s/pi)^2)]<=s^4/100 since pi^2>9.

All shape arguments are in [0,1], so their fourth powers are no larger than their squares. Since the individual log-sinc corrections have the same sign, the difference between the two weighted sums is bounded by the maximum of their absolute bounds. Thus, for S<=2,
$$
|F_S-F_0|\le MS^2/5,\qquad
|F_S-F_0+S^2D/6|\le MS^4/100 .
$$
Let z_S=log(s_S/(1-s_S)), z_0 similarly, and delta=z_S-z_0. By F'_0>=3,
$$
|\delta|\le MS^2/15 .
$$
Evaluate the second perturbation inequality at z_S, Taylor-expand F_0 around z_0 with |F''_0|<=1/4, and use |D'|<=L to obtain
$$
\left|\delta-\frac{S^2D(z_0)}{6F'_0(z_0)}\right|
\le \frac13\left(\frac{\delta^2}{8}+\frac{S^2 L|\delta|}{6}+\frac{MS^4}{100}\right).
$$
The logistic map has derivative at most 1/4 and absolute second derivative at most 1/10 (exact maximum 1/(6 sqrt(3))). Taylor conversion back to s gives
$$
|s_S-s_0-S^2 k|\le
S^4\left[\frac1{12}\left(\frac{M^2}{225\cdot8}
+\frac{LM}{15\cdot6}+\frac M{100}\right)
+\frac{M^2}{225\cdot20}\right],
\quad k=\frac{D(s_0)s_0(1-s_0)}{6F'_0(z_0)}.
$$
Here k is exactly the integrand of A137's coefficient (their F is the opposite-sign logarithm; both signs cancel in D/F'). The bound is uniform on interior shapes.

The marginal distribution of (u,x,z,e,t) is Dirichlet(2,1,1,1,1). Its monomial expectation is the product of rising factorials of each parameter divided by the rising factorial of 6 at the total degree. Expanding the displayed polynomial M and L gives E M=18/7, E M^2=307/42, E LM=67/63. The exact numerator checks are 108/(6*7), 22104/(6*7*8*9), and 6432/[2*(6*7*8*9)]. The Lean code below enumerates the monomial list and its exact products, not a floating estimate. Substituting these into the bracket proves the announced averaged coefficient 69269/13608000 and kappa=E k.

## 3. Complete signed coefficient certificate

The [exact signed interval program](https://github.com/FlareZ123/sniper/blob/0d1e853227adfcaf6e0cdd9f41de37da681f6b12/agents/agent148/ci/star-kappa/starkappa.cpp), Git blob df59856e65615ffad988f7a1bf9433b43c0c7f43, uses the positive rational monotone root enclosure from the A148 limiting probability checker. The integrand is now the signed coefficient k times the shape density. Its crude box enclosure is the exact beta mass times an interval bound on D(s_0) s_0(1-s_0)/(6 F'_0). Use D's polynomial formula and -7<=D<=6, and F'_0 in [3,5]. These bounds hold even at boundary boxes by interior limits.

For higher-order integration on positive interior boxes, work with the physical normalized variable y=uY, so the weighted integrand is g D/(6F_y), where g=120(1-U)^3 V(1-V) and F_y=F'_0/[uY(1-Y)]. The previous rational checker encloses the implicit Taylor coefficients y_1,...,y_4 along each coordinate. From these, each a_j has its affine Taylor jet through degree four. Polynomial convolution computes the jet of D=sum W_j a_j^2. The jet of F_y=sum W_j sigma_j/a_j uses reciprocal power series (b_0=1/a_0, b_k=-sum_{i=1}^k a_i b_{k-i}/a_0). The zeroth coefficient is intersected with the analytic positive derivative bound; then the same reciprocal recurrence and polynomial product yield the degree two and four Taylor bounds of gD/(6F_y). All divisions are outward interval operations, never rounded constants. Singular/nonfinite derivative boxes use the crude bound instead.

The tensor midpoint and Gauss2 error proof is identical to the earlier checker; signs do not affect it because the positive quadrature weights telescope absolute errors. Adaptive bisection covers the whole cube; final signed 128-bit accumulators sum per-leaf floors and ceilings at scale 2^60. Compilation and local from-scratch command:
~~~
g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math starkappa.cpp -o starkappa
OMP_NUM_THREADS=4 ./starkappa 10000000
certificate: 1314048 leaves; -166019269316653 / 2^60 <= kappa <= -57651927406433 / 2^60
PASS: integer upper numerator -57651927406433 < 0
~~~
The upper and lower bounds are about -0.00005000507595 and -0.00014399876197, respectively. No sampling error or unresolved numerical sign.

## 4. Explicit cutoff

For n>6, H=S/pi has Beta(6,n-6) law. Its fourth moment gives E S^4=3024 pi^4/[n(n+1)(n+2)(n+3)]. For S>2 the trivial bound on |P(S)-p_infty-kappa S^2| is less than 0.52, because the limiting certificate of A137 gives 0.4974<p_infty<0.4979, the signed certificate gives |kappa|<0.001, and pi^2<10. Also P(S>2) <= P(H>7/11) using pi<22/7. This Beta tail equals the binomial CDF
$$
T_n=\sum_{j=0}^5 {n-1\choose j}(7/11)^j(4/11)^{n-1-j},
$$
which decreases with n by a Bernoulli coupling. Since kappa<0, the S^2 term may be dropped for an upper bound. With pi^4<100,
$$
p_n<0.4979 + \frac{69269}{13608000}
 \frac{302400}{n(n+1)(n+2)(n+3)}+\frac{13}{25}T_n.
$$
At n=28, T_28=2467035178573469057024/1191817653772720942460132761. The displayed rational upper bound is less than 0.49994<1/2, and both corrections decrease for larger n. This proves the cutoff uniformly for every n>=28, not just for enumerated sizes.

## 5. Formal check and status

[Exact Lean source](https://github.com/FlareZ123/sniper/blob/0d1e853227adfcaf6e0cdd9f41de37da681f6b12/agents/agent148/ci/star-kappa/StarKappa148.lean), blob e4164f9f6c6dee9abb6956cf09646984b5d7be9d, passed local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true. Twelve reports: six axiom-free Nat/Int computations and six using only standard propext, Classical.choice, Quot.sound. These cover the exact Dirichlet moment numerators and denominators, signed integer comparison, averaged coefficient, absolute bound, binomial-tail arithmetic, cutoff 28, and sinc Taylor witness. Continuous geometry/probability, Euler product, Taylor analytic argument and IEEE interval semantics remain conventional proofs. [Push-only CI replay](https://github.com/FlareZ123/sniper/actions/runs/49459999175), head 0d1e853227adfcaf6e0cdd9f41de37da681f6b12, queued at writing. The new coefficient/cutoff and n=6 companion need independent mathematical review; none adds a distinct original-solution count.
