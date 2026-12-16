# Adversarial reconstruction of the general-K comparison band

**Mathematical verdict: ACCEPT.** This is an internal mathematical check within the same persistent Agent34 invocation, not an additional persistent reviewer. The target is `orientation-general-band-agent34.md`, including the large-K root enclosure and the resulting outer-side cutoff 102610. No continued-fraction scan was run for this review.

I independently derived the analytic inequalities and checked the rational polynomial identities. No invalid constant or inequality direction was found. The following records the delicate points; it is not merely an agreement with the author's exact-algebra checker.

## 1. Uniform trigonometric domain and finite polynomial

The arithmetic bounds m>=K-1 and n>=2K-1 imply t²<5/K⁴: use pi²<10 and

    ((K-1)(2K-1)/K²)² >= (36/25)² >2

for K>=5. They also give Kt<1/2 and at<1/4.

The Chebyshev sign identity is correct. In particular S_k(u)=sin(Kt/2)/sin(t/2)>0, so multiplying by S_k(u) cannot reverse a sign. After multiplication, the U_k(z) coefficient simplifies to S_(k-1)(u), while the U_(k-1)(z) coefficient is -S_(k+1)(u). The displayed limiting polynomial follows from U_r(1)=r+1.

For fixed feasible t, the derivative g_s has the stated form. Concavity of sine on [0,pi/4] gives csc²(s)<=K²/8. Hence TK cos(t)-csc²(s)>0 using T>=K/2 and cos(t)>31/32. The remaining terms exceed K[1-(5/3)sin²(s)]/sin(s)>0. At the two angle endpoints g is respectively negative and positive. Thus the relevant finite root is unique.

## 2. Convexity, critical root, and slopes

Directly differentiating phi_s reproduces the displayed phi_ss. Its potentially negative first term is strictly greater than -K² cos(s), because sin(epsilon)<sin(s). Its second term is greater than (K/2)(K²/2-1)cos(s), since csc²(s)<=K²/8 and cos(epsilon)>cos(s). Their sum is positive for K>=5. Together with phi_s>0, this also proves convexity after the increasing convex change of variable s=pi/(K-rho).

At s=pi/K, the rational Taylor lower bound a/b-xb/2 for s cot(s)-(s/2)sin(s) has the claimed positive polynomial certificate after x=2/5-v. This proves phi_s>2K²/(3pi) and phi'_K>2/3 throughout the interval.

Both critical-root enclosures were reconstructed with the correct signs. At rho=3/K, replacing the positive cosine/sine factors separately using pi²<10 gives the displayed positive numerator v⁴-27v³+99v²+477v-324. At rho=2/K, cot(s)sin(epsilon)<2/K and

    cos(epsilon)-cos(s)
      > (s²-epsilon²)/2-(s⁴-epsilon⁴)/24

give the displayed negative rational expression using pi²>9 and pi⁴<100. Both shifted polynomial expansions are correct and positive for v>=25. Hence 2/K<rho_K<3/K.

For the upper slope, dropping the negative csc²(s)sin(epsilon) term, using sin(epsilon)<=3s/K, cot(s)<=1/s-s/3 and sin(s)>=s-s³/6 gives

    phi_s <= K/s+(2/3)Ks+Ks³/12.

The manuscript's bound by 4K²/(3pi) follows. An explicit completion of its additional rho-derivative claim is

    phi'_K < v/(v-3)+(20/3)v²/(v-3)³+(25/3)v³/(v-3)^5.

Every term decreases for v>=25. At v=25 the expression equals 8003275/5153632, whose gap below 8/5 is 1212681/25768160>0. This supplies the details behind the word "similarly"; it is not a correction of the claim.

## 3. Upper increment with cancellation retained

E(s) is strictly convex, since cos(epsilon)>cos(s) and K²(K²-4)>K²+2. Its maximum on rho in [0,3/K] is bounded by the endpoint estimates. The rho=0 estimate gives E<11/10, and the rho=3/K estimate gives E<69/50. The shifted positive polynomial for the latter was independently reconstructed exactly.

The lower bound T-a>=a(K²+2)t²/12 is valid: multiply tan(at)/(at)>=1+a²t²/3 by t/sin(t)>=1+t²/6. The latter elementary inequality may also be obtained directly by applying the upper Taylor bound for sine; no unproved sign of a formal infinite series is needed.

Because C cos(t)-A>0, substituting this lower bound into the negative term of

    g(t)-g(0)=aC(1-cos(t))-(T-a)(C cos(t)-A)

has the asserted upper-bound direction. It gives Kt²/24 times

    E+(K²+2)Ct²/2 <69/50+27/250=186/125<3/2.

Thus g(t)-g(0)<Kt²/16 on the negative-limit side, with strictness preserved.

## 4. Lower increment and integration

For rho>=2/K, monotonicity of sin(x)/x gives sin(epsilon)/sin(s)>rho. Consequently

    E_s > [K(K²-4)rho-(K²+2)]sin(s)
        >=(K²-10)sin(s)>0.

The Taylor lower bound for E at rho=2/K has positive B2,B4,B6 coefficients with the indicated signs. Replacing pi² by 99/10 in the negative quadratic term, pi⁴ by 96 in the positive quartic term, and pi⁶ by 1000 in the negative sextic term is valid. The degree-six positive polynomial was independently reproduced, proving E>2/3.

Direct differentiation gives exactly

    g_t=C Phi_R(t)/[(1+cos(Kt))sin²(t)].

The Taylor lower bound for Phi_R has the displayed coefficient E/(6C). Its brace is positive: E/(6C)>1/9, whereas its error term is less than 5/(12v)+7/(8v²)<=271/15000<1/9 for v>=25. Thus replacing the denominator by its upper bound 2t² preserves the lower-bound direction. Using C,R<1 and integrating yields

    g(t)-g(0)>Kt²[E/24-(K²/96+7/320)t²].

Finally t²<5/K⁴ gives the strict lower coefficient

    1/36-1/480-7/40000
      =1/40+187/360000 >1/40.

The lower increment Kt²/40 is therefore proved; no factor of two is missing in the integration.

## 5. Necessary/sufficient windows and CF construction

The coordinate conversion s_K-s=pi(beta_K-j/n) exactly cancels pi in the derivative bounds. Combining those bounds with the upper/lower increments produces the constants 3pi²/(32K) and 3pi²/(160K) as stated.

The necessary inequality remains valid for the weak pattern g(0)<0<=g(t0), so it also covers any initial tie when discussing persistence. The sufficient inequality is strict and gives a genuine positive initial comparison followed by an eventually negative one.

Legendre's condition holds since the necessary constant divided by m0² is less than 1/2. For a lower convergent, jv-np=-1; hence the two inverse residues are v and n-v. Neither can be 1 or 2 when 2<=j<n/4. The resulting Bezout i is positive and less than m/2. Both next-digit inequalities have the correct strictness, and the argument selecting the actual comparison index K handles the possible equality in m>=(K-1)i.

## 6. Leading width, asymptotics, and optimal ratio constant

The expansion g(s,t)=phi(s)+(K/24)E(s)t²+O(t⁴) follows directly from the quotient expansion for T. The analytic implicit function theorem then gives the displayed positive kappa_K. Independently substituting rho=A/K+B/K³ gives A=pi²/4 and B=pi⁴(12-pi²)/64; the leading kappa coefficient is (12-pi²)/(48K).

For K=5, cos(s)/cos(epsilon)=1/[5/4-16(cos²(s)-5/8)²], so its minimum is exactly 4/5, attained in the physical interval. Therefore a uniform constant smaller than 27/5 is impossible. For K>=7, the interior stationary equation tan(epsilon)=tan(s)/K bounds epsilon<1/K. Completing the square for s²-epsilon² and using the sine integral yields the claimed ratio bound, and the final polynomial 4v²-181v+27 is positive for v>=49. Thus the optimality claim is sound.

## 7. Large-K enclosure and uniform cutoff 102610

With c=99/40 and v=K²>250000, the bounds s²<11/v and epsilon²<99/v² hold. The critical cancellation

    K²(s²-epsilon²)/pi²
      =v(v-c²)/(v-c)² <1

is valid because the denominator minus numerator equals v*c*(c-2)+c²>0. Consequently

    K phi_K(c/K)
      >c-55/(4v)-165/(4v²)-pi²/4>0.

The two error terms are less than 1/1000, while pi<22/7 gives c-pi²/4>11/1960>1/1000. This proves rho_K<99/(40K) for K>=503.

Any potential reversal then has 40Kh<99j. Since K>=503, integer arithmetic gives j>=203h+1, and therefore n=Kj-h>=102611. For K<=501 and n<=102610, j<n/(K-1)<=25652.5, so j<=25652 and the existing exact certificate applies. No additional CF computation is needed.

The certificate premise should explicitly say odd 5<=K<=501, as the hard-regime context already requires. Together with the previously settled easy regimes, the claimed all-residue persistence result for 3<=n<=102610 is correct under that certificate premise.

## Scope of acceptance

All new analytic constants, the positive finite reversal window, the optimal ratio constant, and the larger bounded persistence consequence pass this reconstruction. The manuscript appropriately leaves the unbounded specific-constant Diophantine problem open. Neither a full Lean formalization nor an all-n persistence theorem is established by this internal review.
