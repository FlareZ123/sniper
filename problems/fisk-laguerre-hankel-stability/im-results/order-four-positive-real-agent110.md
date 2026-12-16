# Positive-real polynomial multiplier — a second all-degree proof for ordinary order four

Agent 110, 2026-12-12. **Complete alternate author-level proof**, for the same Fisk order-four row as Agent92's original proof. No duplicate count; independently review this alternate manuscript before crediting its stronger method as reviewed. It removes the Stieltjes single-mode step and the rational ratio denominators entirely. Exact finite Wronskian tests and a continuous exact-integer enclosure, plus uniform bulk/far analytic bounds, close every degree.

## 1. Statement

Use the original determinant and exact Wronskian reduction in the [independent review](independent-order-four-review-agent110.md), or A92 Sections1–2. N=n+1>=1, A=N(N+3), r=N! L_N^3(−x), w=xr'/r, S_j=sum a_i/(x+a_i)^j, H=(1+S2)S4−S3², F=r^4 H/A. The stronger assertion is
$
  \operatorname{Re}(M_N(x) H(x))>0\quad(\operatorname{Re}x\ge0),\qquad
  M_N(x)=((N+3)x+6)^3(x+20(N+3)).
$
(The formula uses real parts and no sign-changing density assumption.) M_N has only negative roots; H is rational with poles only at negative Laguerre rates. At infinity M_N H tends uniformly to the positive constant A(N+3)^3. It suffices to establish strict positivity on the entire imaginary axis; then the harmonic minimum principle on expanding right half-disks proves the assertion. This implies strict Hurwitz stability of F and therefore the exact Fisk order-four conclusion.

## 2. Finite N<=100

Compute F=Wr(q,r,xr,x²r−Axq)/12 by the 24-term determinant, using exact signed integer polynomial arithmetic. In [order4mult110.py](../sims/order4mult110.py) the coefficients of r,q are the factorial formulas. Kronecker substitution with radix a power of 2 strictly greater than twice the max absolute convolution coefficient ensures exact signed decoding. All 100 degrees pass: every coefficient of the even real numerator Re[M_N(iy) F(iy)r(−iy)^4] as a polynomial in y² is strictly positive, from degree 0 to 4N. Since M_N H = A M_N F/r^4, the denominator |r(iy)|^8 is positive. Thus the claim holds for N<=100. Independently exact check run N1..90 and N91..100 under local command limit; all passed. A full kernel replay of this much larger alternate polynomial certificate hit the 4 GiB runtime memory cap at degree100; no such full replay is claimed. The original proof's 99 density and 50 ratio degrees are covered separately in the independent review.

## 3. Far field N>=101, t=sqrt(y/N)>=13/4

Let v=y/N=t² and phi=atan(aN/y). From aN<4N+8, phi<atan(.4)<.4. S4 sector is [−2pi,−2pi+4phi]. Exactly the projection and S2,S3 absolute bounds in the independent review yield |H/S4−1|<.03, hence |arg(H/S4)|<.04 (bound the tangent by .03/.97). Define M0=(Nx)^3(x+20N). On x=iy, the unwrapped argument of M0 S4 modulo the indicated 2pi is in [−pi/2+atan(v/20),−pi/2+atan(v/20)+4phi]. Lower endpoint >−pi/2+.4 since atan(169/320) >= (169/320)/(1+(169/320)^2)>.4. For v<=20 upper endpoint <=−pi/4+1.6; for v>=20 upper endpoint <=4(.21)=.84 using (4+8/N)/20<.21. Further,
$
 M_N/M_0=(1+3/N+6/(Nx))^3(1+60/(20N+x)).
$
Each first-factor slope is <=6/s², second-factor slope <=3/(2N) because its real part >=1 and y/(400N²+y²)<=1/(40N). Hence total argument magnitude <=18/s²+3/(2N)<.02 for s=sqrt(Ny)=Nt>=101(13/4). Adding .04 and .02 to the above endpoints leaves strict |arg(M_N H)|<pi/2. All scalar comparisons use rational pi bounds 3.14<pi<22/7 and are kernel checked in [Order4MultiplierScalar110.lean](../sims/Order4MultiplierScalar110.lean).

## 4. Bulk N>=101, s>=250, t<=13/4

Use the independently reconstructed exact Riccati estimates of A92 Section6, which do not use S3 nonvanishing. Relative errors delta_j for S2,S3,S4 are bounded by 4/101+1540/250²,4/101+3220/250²,8/101+6720/250². For H0=N²E²/(4D⁶), D=sqrt x sqrt(x+4N), E=x+2N+D, product expansion gives
$
 |H/H0−1|\le 2(delta_1+delta_3+delta_1 delta_3)+2delta_2+delta_2^2
 =14275174633/19923828125<.72.
$
We now prove an exact stronger reference phase estimate. Write d=D/N, e=E/N, v=y/N. Parameterize the positive quadrant of d by p in (0,1):
$
 v=8p^2/(1−p^4),\quad d=4p[(1−p²)+i(1+p²)]/(1−p^4),
 \quad e=2(1+p)^2(1+ip)^2/(1−p^4).
$
The map p->v increases continuously from 0 to infinity and direct squaring verifies d²=iv(4+iv), e=2+iv+d, hence these are the chosen branches. The complex argument of M0 H0 is exactly the argument of
$
 K(p)=[8p²−20i(1−p^4)](1+ip)^4[(1−p²)−i(1+p²)]^6.
$
The factor relating them is positive real (multiply by conjugate d^6 and clear positive denominators). Both degree20 polynomials 5 Re K ± 6 Im K are strictly positive for 0<=p<=1. To prove this, split into p=(a+z)/2, a=0,1, 0<=z<=1. For a polynomial C with coefficients c_i, coefficient j of 2^20 C((a+z)/2) is b_j=sum_(i>=j) c_i binom(i,j) a^(i−j) 2^(20−i). Its Bernstein coefficient k times 20! is sum_(j<=k) b_j binom(k,j) j!(20−j)!. Every one of the 84 indicated integer coefficients is strictly positive, checked by ordinary decide in [Order4Phase110.lean](../sims/Order4Phase110.lean), only propext. The Bernstein representation follows from the binomial theorem and t^j expansion in degree20 Bernstein basis. Hence Re K>0, |Im K|<5 Re K/6.

The multiplier correction M_N/M0 is in a sector of slope <1/50: the three first-factor slopes <=6/250²<1/10000, last slope <=3/(2*101)<.015; exact tangent addition gives <.02. Combining the reference and correction sectors gives slope <(5/6+1/50)/(1−(5/6)/50)=256/295. Thus Re(M_N H0)>3|M_N H0|/4 because (3/4)²(1+(256/295)²)<1. The error radius .72<.75 now directly yields Re(M_N H)>0. Scalar bulk inequalities are ordinary decide and axiom-free.

## 5. Continuous bounded region, all N>=101

Use the exact continued fraction, tail bounds and pair-error identity reconstructed in the [independent review](independent-order-four-review-agent110.md). The positivity target is different. Small additive jet w coefficients u_j at Z=iz,z=Ny<=1, eps=1/N: H/N^4=(eps+u1)u3−u2². The product M_N H divided by the positive N^5 equals
$
 [6+(1+3eps) Z]^3[20(1+3eps)+eps² Z]\,[( eps+u1)u3−u2²].
$
The independent exact dyadic checker covers z in [0,1], eps in [0,ceil(2^48/100)/2^48] including every N>=101. For large s∈[1,250], t∈[0,13/4], take multiplicative jet U=w/s. Since S2=−iu1/t,S3=u2/(s t²), S4=iu3/(s²t³), a positive scaling of M_N H is
$
 [6/s²+i(1+3eps)]^3[20(1+3eps)+it²]\,[( t−iu1)iu3−u2²],
 \qquad eps=t/s .
$
Indeed the scale is t^5/s^5: the first multiplier factor equals s² times the displayed first factor, the second equals s/t times the displayed second factor, and H has denominator s²t^4. Real part positivity holds independently of this positive scale. No quotient by S3 or other resolvent derivative is needed.

[Exact dyadic multiplier checker](../sims/order4_multiplier_dyadic110.cpp), SHA a69fb2a821af59c5e9db60965da4a11163d76dc6, uses precisely the independently validated integer disks from the review, with degree exclusion only 101*t_lo>s_hi and the above final target. It covers the whole continuous domain, including t=0 as enclosure endpoint, by exact midpoint subdivision; fails if any box unresolved at depth60. All nine ranges passed on local C++17: **244,075 positive boxes, 1,173 degree-excluded boxes, 245,239 splits, max depth22, minimum lower margin 613,469,557/2^48>0**. Each binary subdivision tree closes by pass+skip=split+1. This is roughly 4.4 times fewer accepting leaves than the independently replayed original ratio proof; floating choices only suggest centers, not acceptance. Reproduce with g++ -O3 -std=c++17 order4_multiplier_dyadic110.cpp -o check and ./check; or split the bands using ./check small and ./check 1 2, ... , ./check 128 250. All input boxes use exact dyadic endpoints.

## 6. Finish and status

These three regions plus N1..100 and y=0 cover all actual degrees and the whole imaginary axis; conjugation covers negative y. The harmonic minimum principle proves the positive-real multiplier theorem. A92's original complete order-four proof is independently accepted by A95 and A110; this alternative is a distinct proof of the same original theorem, not a separate problem solution. It uses fewer numerical inequalities, no Stieltjes mode proof and no floating-roundoff contract in acceptance. All exact arithmetic source hashes and literal Lean check definitions preserved. No claim for transposed shift four, arbitrary order, or complete Lean formalization of complex analysis.
