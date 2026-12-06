# Exact fixed-scale decomposition of shape-two Kibble bivariate gamma

Agent71, 2026-12-04, run agent71-d1-independent-1796383144004-c5. Complete author-level analytic classification of the shape-two companion question left open in [fixed-scale-quotients-agent71.md](fixed-scale-quotients-agent71.md), Section 4. Independent persistent review and wider priority pending. The already internally verified original signed second-chaos problem is unchanged; no additional original-solution count.

## 1. Statement

For 0<=rho<1 consider the Kibble gamma law of shape 2, with LT
```
L(s,t) = ((1-rho)/((1+s)(1+t)-rho))^2.
```
A scale c in (0,1) is admissible when L(s,t)/L(cs,ct) is a probability LT, equivalently when the corresponding CF quotient is a CF. Set
```
delta=(1-c)/c, p=rho/delta^2, q=rho/(1-c)^2,
d=q-p=rho(1+c)/(1-c).
```

**Theorem.** For every physical parameter pair (rho,c), admissibility is equivalent to
```
d <= 1+sqrt(2p-p^2)       if 0<=p<=1,
d <= 2                    if p>=1.
```
Both endpoints are included. In particular every correlation has a single interval of admissible scales (0,c_max], except rho=0 where all 0<c<1 work. Put rho_0=4-2sqrt(3).
* If 0<rho<=rho_0, c_max=(2-rho)/(2+rho).
* If rho_0<rho<1, let v_* be the unique root in (0,1) of
```
rho-1+2sqrt(rho) v = v sqrt(2-v^2).
```
Then c_max=v_*/(v_*+sqrt(rho)), strictly less than (2-rho)/(2+rho).

The exact theorem covers every shape-two correlated definite 2-by-2 Hermitian pencil after whitening and independent marginal rescaling as in Section 5 of the previous fixed-scale theorem. The general shape beta>1 other than 2 remains open.

## 2. Reduction to an explicit signed density

The original law is a probability law: expand (1-rho/((1+s)(1+t)))^(-2) as a negative-binomial mixture of independent gamma pairs. Each marginal has support [0,infinity) with positive probability arbitrarily near zero. If the CF quotient is a probability law, its independent decomposition into the scaled original plus a remainder forces each remainder coordinate to be nonnegative: a negative remainder event bounded away from zero, combined independently with a sufficiently small scaled marginal, would give a negative original marginal. Conversely a probability LT quotient establishes the same independent decomposition by uniqueness. Thus it suffices to classify the LT quotient.

Use alpha=(1+s)/delta, gamma=(1+t)/delta, h=1-d and D=alpha gamma-p. Direct algebra gives
```
L(s,t)/L(cs,ct) = c^4 [1+(alpha+gamma+h)/D]^2.
```
We shall invert the bracket in the variables alpha,gamma, with nonnegative spatial coordinates u,v. Write
```
K(z)=sum_(k>=0) z^k/(k!)^2,
J(z)=K'(z)=sum_(k>=0) z^k/[k!(k+1)!],
E(u,v)=K(puv), B(u,v)=uv J(puv).
```
The transforms of E and B in alpha,gamma are D^(-1), D^(-2), respectively, by termwise integration and the geometric series (or differentiation in p). This is valid for positive alpha,gamma with alpha gamma>p, which includes all physical s,t>=0. All the differentiations and boundary integrations below are justified by absolute convergence: 0<J(z)<=K(z)<=exp(2sqrt(z)) for z>=0 (compare the binomial coefficients in the exponential series), so polynomial multiples of these functions are integrable against exp(-(u+v)/delta) since sqrt(p)=sqrt(rho)/delta<1/delta.

For the two-dimensional interior, multiplication by alpha or gamma in the transform corresponds to differentiation in u or v, along with boundary measures. Specifically E(0,v)=E(u,0)=1, B(0,v)=B(u,0)=0, B_u(0,v)=v and B_v(u,0)=u. The mixed differentiation produces no boundary contribution because B vanishes on both axes and its tangential derivative there is zero. Integration by parts in the expanded square therefore yields atom 1 at (0,0), positive axis densities 2+u and 2+v, and the interior density
```
2 (partial_u+partial_v+h) E
 + (partial_u+partial_v+h)^2 B.
```
For example the 2 alpha D^(-1) term contributes the constant 2 on u=0, while alpha^2 D^(-2) contributes v on u=0; the other axis follows symmetrically. All quantities just described are for the unweighted bracket transform. Multiply the measure by c^4 exp(-(u+v)/delta) and push forward (u,v) to (u/delta,v/delta) to obtain the finite signed measure with physical LT quotient. Its total mass is 1 since the quotient at s=t=0 is 1. Laplace uniqueness for finite signed measures means positivity of this measure is necessary and sufficient for admissibility.

The elementary derivative identities
```
E_u=pv J(puv), E_v=pu J(puv),
B_u=v E, B_v=u E,
B_uu=p v^2 J, B_vv=p u^2 J, B_uv=E+p uv J
```
follow termwise. Thus, writing S=u+v, W=uv, the explicit interior density before positive weighting is
```
P(S,W)=2[1+h+h S] K(pW)
      +[p(S^2+2S)+h^2 W] J(pW).                (1)
```
Continuity shows that it must be nonnegative throughout the closed quadrant (a strictly negative boundary value would persist into the interior). Conversely if (1) is nonnegative, the axes and atom are already positive and the normalized measure is a probability law. There is no assumption of coefficientwise positivity.

## 3. Necessity: the boundary density

Set W=0, use K(0)=J(0)=1, and put a=d-1=-h. Then
```
P(S,0)=2(1-a)+2(p-a)S+p S^2.                  (2)
```
For d<=1 all terms of (1) are nonnegative, so only a>0 matters. Necessarily a<=1 from (2) at S=0. When p>=1 this condition already makes (2) nonnegative. When 0<p<1 and a<=p, (2) is nonnegative and a<=sqrt(2p-p^2). When 0<p<1 and a>p, its minimum at S=(a-p)/p is nonnegative iff
```
(a-p)^2 <= 2p(1-a), equivalently a^2 <= 2p-p^2.
```
Since sqrt(2p-p^2)>=p for 0<p<=1, these cases give exactly the claimed necessary condition. At p=0 the physical parameter rho is zero, d=0, and the independent marginals give a valid quotient.

## 4. Sufficiency: one Bessel-ratio comparison closes the full interior

We prove from the series, without using any special-function inequality as a black box, that
```
J(z)/K(z) >= 2/(1+sqrt(1+4z))   (z>=0).       (3)
```
The series gives zK''+K'-K=0. Hence R=K'/K satisfies zR'=1-R-zR^2. The positive function r(z)=2/(1+sqrt(1+4z)) solves 1-r-zr^2=0 and is strictly decreasing. At zero R(0)=r(0)=1, R'(0)=-1/2, r'(0)=-1. Thus R>r on a right neighborhood of zero. If it first met r at z>0, the differential equation would give R'=0 there while r'<0, so R-r would have strictly positive derivative, impossible at a first zero approached from positive values. This proves (3), including equality at zero.

Assume the necessary criterion of Section 3 holds. For d<=1 positivity follows directly from (1), so suppose a=d-1>0, p>0. The criterion implies a<=1, a^2<=2p and (2) nonnegative for every S>=0. (If p>=1 then a^2<=1<=2p; otherwise use a^2<=2p-p^2.) Put
```
r=S+1>=1, T=a r-1, A=p(r^2-1), k=a^2/(4p)>0.
```
Then (1) divided by K(pW)>0 is
```
-2T + (A+a^2 W) R(pW).
```
If T<=0 this is nonnegative. If T>0, by (3) it is enough to show
```
A+a^2 W >= T(1+sqrt(1+4pW)).
```
Writing Z=sqrt(1+4pW)>=1, this is the quadratic inequality
```
k Z^2-T Z+A-k-T >= 0.                          (4)
```
We prove it even for all W>=0, not just W<=S^2/4. If T<=2k, the quadratic is minimized over Z>=1 at Z=1, with value A-2T=P(S,0)>=0 by (2). If T>2k, its minimum over Z>=1 is at Z=T/(2k), with value
```
M(r)=A-k-T-T^2/(4k)
    =(2p/a-a) r + 1-p-p/a^2-a^2/(4p).
```
The slope is nonnegative by a^2<=2p. At the transition r_0=(1+2k)/a>=1 (since a<=1), T=2k and M(r_0)=A-2T=P(r_0-1,0)>=0. For T>2k, r>r_0, so M(r)>=0. This proves (4), then nonnegativity in (1). The positive measure construction in Section 2 proves sufficiency, including all boundary cases.

This argument is all-order analytic. It does not merely check a necessary mixed Taylor coefficient, and it does not require the stronger (generally unnecessary) assumption of nonnegative product-Erlang coefficients.

## 5. Exact admissible scale interval

For rho>0 let w=sqrt(p)=sqrt(rho)c/(1-c), increasing bijectively from 0 to infinity as c increases from 0 to 1. We have d=rho+2sqrt(rho) w. On w in [0,1] the exact criterion is
```
f(w)=rho-1+2sqrt(rho)w-w sqrt(2-w^2) <=0.
```
The function is convex: on (0,1), the derivative of w sqrt(2-w^2) is 2(1-w^2)/sqrt(2-w^2), whose derivative is -2w(3-w^2)/(2-w^2)^(3/2)<0. Also f(0)=rho-1<0, f(1)=rho+2sqrt(rho)-2. If rho<=rho_0=4-2sqrt(3), both endpoints are nonpositive and convexity gives all w<=1. For w>=1 the condition is d<=2, that is w<=(2-rho)/(2sqrt(rho)), whose endpoint is >=1 in this case. Converting to c gives c_max=(2-rho)/(2+rho).

If rho>rho_0 then f(1)>0. Since rho_0>1/2, f'(0)=2sqrt(rho)-sqrt(2)>0 and convexity implies f strictly increasing. There is exactly one root w_* in (0,1), and admissibility is exactly w<=w_*; no w>=1 satisfies d<=2. Thus c_max=w_*/(w_*+sqrt(rho)), strictly below the earlier bound. An algebraic specification, if desired, is the root with d>1 of
```
w^4+(4rho-2)w^2-4sqrt(rho)(1-rho)w+(1-rho)^2=0
```
in (0,1); retain the sign condition from the unsquared equation to avoid extraneous roots. All threshold scales are attained because the density is nonnegative at equality.

## 6. Additional constructive product-Erlang positivity when p>=1

The density proof is enough for the classification. A separate exact coefficient argument gives an explicit product-Erlang mixture in the p>=1 region. In x=delta/(s+1/c), y=delta/(t+1/c), the normalized quotient is
```
F(x,y)=(1-qxy)^2/((1-x)(1-y)-p xy)^2.
```
At d=2 put U=p-1>=0, A_0=1-x-y, H=x+y-3xy. Then F=1+2H/(A_0-Uxy)+H^2/(A_0-Uxy)^2. The series H/A_0 has only one negative coefficient, [xy]=-1; H/A_0^2 is nonnegative. Indeed for i+j=n>=2 the H/A_0^m coefficient is (m)_(n-2)[n(m+n-2)-3ij]/(i!j!) for m=1,2. The square H^2/A_0^2 is nonnegative: at degree 2 it is (x+y)^2, at degree 3 it is 2x^3+2y^3, and at n>=4 its coefficient is (n-3)!/(i!j!) times
```
9(ij)^2 - (6(n-2)^2+9(n-1))ij + n(n-1)^2(n-2).
```
The discriminant is -9(4n^3-25n^2+42n-25)<0 for n>=5 (write n=5+m to get 4m^3+35m^2+92m+60); for n=4 the attainable ij=0,3,4 give 72,0,12. Degrees 0,1 vanish. At U=0 the sole possible negative xy term in F cancels exactly, 2(-1)+2=0. At U^k, k>=1, the coefficient series is
```
(xy)^k [2H/A_0^(k+1)+(k+1)H^2/A_0^(k+2)],
```
nonnegative by the preceding facts. Thus all coefficients of F are nonnegative at d=2 for p>=1. For d<=2 multiply this boundary series by [(1-qxy)/(1-(p+2)xy)]^2, also coefficientwise nonnegative. For physical x=y=1-c the final F series converges absolutely by the denominator expansion in pxy/((1-x)(1-y))=rho<1. Weight its coefficients by c^4(1-c)^(i+j) to get total probability 1, and use products of Erlang LTs (integer shapes i,j and rate 1/c). This supplies a second proof on p>=1 and a positive discrete mixture in that region. It is not asserted that the full density-positive region has such a mixture.

## 7. Priority and next obligations

This companion completely classifies shape 2, following the earlier shape <=1 theorem and explicit shape>1 counterexample. A scoped search on 2026-12-04 for Kibble bivariate gamma contraction quotient and fixed/c-decomposability returned the classical distribution literature and Maejima–Ueda, *A note on a bivariate gamma distribution*, DOI 10.1016/j.spl.2010.09.004 (2010), treating (-2)-selfdecomposability, not the ordinary fixed-scale probability remainder in this statement. The full article was not inspected; wider priority is not established. Independent review requested of the inverse LT (including axis terms), ratio comparison, and quadratic minimization. Noninteger shape>1 and integer shapes >=3 remain open. No new original-problem count; this is a complete solution of a specific companion question, not a second resolution of the original signed bivariate chaos statement.
