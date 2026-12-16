# Moving cutoffs and varying moment order in the critical convolution (A9)

**Status (2026-12-07): new analytic companion, author level, independent review requested.** This extends [the corrected fixed-fraction theorem](rare-endpoint-crossover-agent9.md), blob 7f855bb00d0b833f21aaad2324458c98b7b0427d, in three directions: arbitrary moving cutoffs, slowly varying coefficient factors and light-tailed span-one sums, and a varying moment order approaching the critical exponent. The Naples application is conditional on the upstream Borel--Tanner convolution and coefficient asymptotic. The earlier probability and moment formulas are recovered as special cases. No new original-problem count or external-priority claim is made.

## 1. Setting and definitions

Let X be a nonnegative integer random variable of lattice span one (the gcd of differences of support points is one), with mean a>0, variance v>0, and a moment generating function finite in an open interval about zero. Let S_h be the sum of h independent copies, P_h(k)=Pr(S_h=k), and set P_h(k)=0 for negative k. Write
\[
 K(t)=\log E e^{tX},\quad K'(\theta(x))=x,\quad I(x)=x\theta(x)-K(\theta(x)).
\]
These definitions of theta and I are needed only on a neighborhood of a, where they are analytic by K''(0)=v>0. In particular I(a)=I'(a)=0 and I''(a)=1/v. Let n,h be integers tending to infinity with n/h->a, and put
\[
 \Delta=n-ha,\qquad s=\sqrt{hv},\qquad d=\Delta/s,\qquad P=P_h(n).
\]
When |d|->infinity set theta=theta(n/h), r=1/|theta|, so r~s/|d|->infinity and r/s->0. For the positive side theta>0.

Take a nonnegative weight sequence w_l, eventually positive and regularly varying with index alpha: w_l=l^alpha L(l)(1+o(1)) with L positive measurable slowly varying. The initial weights, including w_0, are arbitrary finite nonnegative numbers. For nonintegral positive arguments use floor in w and in sums. Define
\[
 H(t)=\sum_{0\le l\le t}w_l,\quad Z=\sum_{l=0}^n w_lP_h(n-l),\quad
 Z_{\le m}=\sum_{0\le l\le m}w_lP_h(n-l),\quad
 Z_{\ge m}=\sum_{m\le l\le n}w_lP_h(n-l).
\]
Here and below cutoffs m are integers in [0,n]. The normalized weighted law is Pr(L_w=l)=w_lP_h(n-l)/Z. Let W_t denote the probability law with mass w_l/H(t) on 0<=l<=t. When alpha<-1 its limit in total variation is the normalized full sequence.

The Borel--Tanner specialization in the Naples dossier has X distributed by the excess progeny of a subcritical Poisson Galton--Watson tree of parameter tau in (0,1), hence a=tau/(1-tau), v=tau/(1-tau)^3, and
\[
 P_h(k)=e^{-h\tau}\frac{h(h+k)^{k-1}}{k!}(\tau e^{-\tau})^k,\quad k\ge0.
\]
For moment order p>=0, take w_l=l^p q_l, with 0^0=1 and q_l~A l^{-beta}, beta=3/2 for Naples. In general beta>1. The normalized weighted law is the p-size-biased terminal length (for p=0 it is the ordinary conditional terminal length).

## 2. Three elementary estimates

**Uniform saddlepoint estimate.** Uniformly for k/h in a sufficiently small fixed compact neighborhood of a,
\[
 P_h(k)=(1+o(1))\frac{e^{-hI(k/h)}}{\sqrt{2\pi hK''(\theta(k/h))}}. \tag{1}
\]
Moreover for exponential tilts with parameter in a sufficiently small compact interval about zero, the h-fold tilted mass at any integer is at most C/s. At the integer mean, when the mean is an integer, it is asymptotic to 1/sqrt(2 pi h K''), uniformly. These assertions follow from Fourier inversion: near zero the centered characteristic function is 1-K''(theta)t^2/2+O(|t|^3) uniformly on the compact parameter interval, by analyticity of the moment generating function. Its modulus is bounded above by exp(-c t^2) for small t. Away from zero in [-pi,pi] it has modulus at most rho<1 uniformly: equality in the triangle inequality would force all support differences to have t times their value in 2 pi Z, impossible by span one; continuity and compactness give the strict bound. Change variables t=u/sqrt(h) on the small interval, apply the Gaussian dominated limit, and bound the complementary interval by rho^h. This also gives the uniform local central limit theorem for shifts of size O(s), with the standard Gaussian density, and convergence of the local mass ratio to one uniformly for shifts o(s). Untilt at theta(k/h) to get (1).

If |d|->infinity then for 0<=l<=C_0 r, any fixed C_0,
\[
 \frac{P_h(n-l)}P=(1+o(1))e^{\theta(n/h)l}, \tag{2}
\]
uniformly, since the tilted mean is n and l=o(s). When theta<0 the ratio is globally at most C e^{-l/r}, by the same uniform upper bound and the lower bound at the integer mean. If d tends to a finite real d_0, for l/s in a fixed bounded interval the ratio tends uniformly to exp(d_0 l/s-(l/s)^2/2). In this last regime a global dominating bound is
\[
 P_h(n-l)/P\le C e^{-c(l/s)^2},\qquad 0\le l\le n. \tag{3}
\]
Indeed near the mean (1) and I(x)>=c_1(x-a)^2 give the bound, using bounded d and P asymptotic to phi(d_0)/s. Outside a fixed neighborhood on the lower side, tilt at a fixed small negative parameter: K(theta)-theta k/h <=-c_2<0 uniformly there, and the tilted local bound gives P_h(k)<=C e^{-c_2 h}/s. Since n=O(h), decrease c if necessary to get (3).

**Regular variation.** We use the standard uniform convergence and Potter bounds for positive measurable slowly varying functions (Bingham--Goldie--Teugels, *Regular Variation*, Cambridge 1987, §§1.2 and 1.5). In sequence form, w_{floor(tx)}/w_{floor t}->x^alpha uniformly for x in compact subsets of (0,infinity); for any eta>0 and sufficiently large u,t,
\[
 w_u/w_t\le C_\eta\max((u/t)^{\alpha-\eta},(u/t)^{\alpha+\eta}),
\]
with a corresponding lower bound obtained by interchanging u,t. For alpha>-1, Riemann sums dominated by Potter (choose eta with alpha-eta>-1) give H(t)~t w_t/(alpha+1), and t w_t->infinity. For alpha<=-1,
\[
 \frac{t w_t}{H(t)}\longrightarrow0,\qquad H(ct)/H(t)\longrightarrow1\quad(0<c<\infty). \tag{4}
\]
If alpha<-1 this follows from summability and t w_t->0. At equality, for any fixed T>1, the sum on [t/T,t] divided by t w_t tends to log T. Thus liminf H(t)/(t w_t)>=log T for every T, proving the first limit. The sum between t and ct is O_c(t w_t), giving the second limit. This includes both summable and nonsummable weights of index -1.

**Gaussian-scale tightness.** Put Y_h=(S_h-ha)/s. The centered cumulant Taylor expansion at ±u/s shows E exp(±uY_h) is bounded for every fixed u>0 as h grows. Consequently every fixed absolute moment of Y_h is uniformly bounded; the ordinary central limit theorem gives Y_h=>N(0,1).

## 3. Complete untruncated classification

**Theorem 1.** If d->d_0 finite, then
\[
 Z\sim
 \begin{cases}
 P H(s),&\alpha\le-1,\\
 P s w_s\displaystyle\int_0^\infty x^\alpha e^{d_0x-x^2/2}\,dx,&\alpha>-1.
 \end{cases} \tag{5}
\]
If d->-infinity, then
\[
 Z\sim
 \begin{cases}
 P H(r),&\alpha\le-1,\\
 P r w_r\Gamma(\alpha+1),&\alpha>-1.
 \end{cases} \tag{6}
\]
In each low-index case the weighted law is within o(1) total variation of W_s or W_r respectively. In each high-index case the law of L_w/s or L_w/r converges to the probability density proportional to x^alpha times e^{d_0x-x^2/2} or e^{-x}, respectively, on x>0.

If d->+infinity, then
\[
 Z\sim
 \begin{cases}
 P H(r)+w_\Delta,&\alpha\le-1,\\
 w_\Delta,&\alpha>-1.
 \end{cases} \tag{7}
\]
For alpha<=-1 the law of L_w is within o(1) total variation of the mixture of W_r and n-S_h with respective weights P H(r)/(P H(r)+w_Delta) and w_Delta/(P H(r)+w_Delta). For alpha>-1 its distance in total variation from n-S_h tends to zero. The comparison laws are regarded as laws on the integers, and the mass n-S_h puts outside [0,n] is o(1).

**Proof of (5)--(6).** Put t=s or r respectively. For alpha>-1, use (2) or the bounded-d local estimate on every compact subinterval of x=l/t>0. The normalized Riemann sums converge by the Potter bounds and the envelopes e^{-cx^2} or e^{-x}; the finitely many initial weights are negligible compared to t w_t. This proves both the equivalents and the scaled weak laws, by the same argument with a bounded continuous test function. For alpha<=-1, the contribution from l>=epsilon t is O_epsilon(P t w_t) by Potter and the exponential envelopes. This is o(P H(t)) by (4). On l<=epsilon t the mass ratio is uniformly 1+O(epsilon)+o(1). Since H(epsilon t)~H(t), let epsilon decrease to zero; the same bounds on the sum of absolute differences prove the TV assertion.

The proof of (7) uses the moving-cutoff theorem below.

## 4. All moving cutoffs on the positive side

Assume d->+infinity, so Delta>0, theta>0, r=1/theta. Define for m<Delta
\[
 \theta_m=\theta((n-m)/h)>0,\qquad D(m)=w_m P_h(n-m)/\theta_m.
\]
For all cutoffs m=o(h) used below the parameter is well-defined. Write G_b for the nonnegative integer geometric random variable with mass (1-e^{-b})e^{-bj} at j>=0, for b>0.

**Theorem 2 (below the center).**

(a) If m/r stays bounded, then for alpha<=-1,
\[
 Z_{\le m}\sim P H(m).
\]
This holds also for alpha>-1 when m remains bounded. If H(m)=0 on a subsequence, both masses there are exactly zero. In the nonzero alpha<=-1 case the truncated conditional law is TV-close to W_m. When alpha>-1 and m->infinity with m/r bounded,
\[
 Z_{\le m}\sim P m w_m\int_0^1 x^\alpha e^{(m/r)x}\,dx. \tag{8}
\]
In particular if m/r->u in [0,infinity), the conditional law of L_w/m given L_w<=m converges to the normalized density x^alpha e^{ux} on (0,1).

(b) If m/r->infinity and (Delta-m)/s->infinity, then
\[
 Z_{\le m}\sim
 \begin{cases}
 P H(r)+D(m),&\alpha\le-1,\\
 D(m),&\alpha>-1.
 \end{cases} \tag{9}
\]
For alpha<=-1, conditional on L_w<=m, the law is TV-close to the mixture of W_r and m-G_{\theta_m}, with respective weights proportional to P H(r) and D(m). For alpha>-1 only the reflected geometric remains. In particular the previously fixed epsilon-Delta cutoff is not necessary; the formula covers both m=o(Delta) and Delta-m=o(Delta), provided the two stated scale separations hold.

**Proof.** Part (a) follows from (2) uniformly on l<=m. If m bounded, it follows termwise; if alpha<=-1 and m->infinity, apply (4) and split at epsilon m as in (5), using bounded m/r. If alpha>-1, use regular-variation Riemann sums on l/m in (0,1); the exponential factor stays uniformly bounded, with Potter domination integrable at zero. This proves (8) even with variable bounded m/r (by the compact subsequence criterion) and the weak law when the ratio converges.

For (b), theta((n-l)/h)~(Delta-l)/s^2 uniformly for 0<=l<=m, by I''(a)=1/v and continuity, in relative error for l<Delta. In particular
\[
 m\theta_m\to\infty,\quad h\theta_m^2\to\infty,\quad
 r\theta_m\le1,\quad \theta_m\to0.
\]
To see the first limit, if m<=Delta/2 then m(Delta-m)/s^2 >=(1+o(1))m/(2r); otherwise it is at least (d/2)(Delta-m)/s. Both tend to infinity.

Fix a positive Potter exponent eta, and choose a large constant C_0 with C_0>4(|alpha-eta|+1). Put b=ceil(C_0 r). Eventually b<m. For every real l in [b,m], concavity of l(Delta-l) gives its minimum at an endpoint. Its value divided by s^2 at b tends to C_0 and at m tends to infinity. Hence, after increasing C_0 if needed,
\[
 l\theta((n-l)/h)\ge 2|\alpha-\eta|
 \qquad(b\le l\le m).
\]
The logarithmic derivative of the positive function
\[
 (l/m)^{\alpha-\eta}\exp\{-hI((n-l)/h)+hI((n-m)/h)\}
\]
is therefore at least theta((n-l)/h)/2 >=theta_m/2, because I' is increasing. By (1) uniformly over this range, the prefactors have ratio 1+o(1). Potter then bounds the ratio of the actual summand at l=m-j to the summand at m by C exp(-j theta_m/2). For j theta_m<=T, fixed T, j/m->0 and j^2/h->0 uniformly. Uniform convergence of regular variation and Taylor's formula give the ratio (1+o(1)) exp(-j theta_m). Finally (m-b)theta_m->infinity since b=o(m) and m theta_m->infinity. Riemann summation with mesh theta_m and the geometric envelope now gives
\[
 \sum_{b\le l\le m} w_lP_h(n-l)\sim D(m).
\]
The same local relative error and exponentially small tail give TV convergence of the normalized high portion to m-G_{\theta_m}. This argument never differentiates the possibly irregular slowly varying coefficient factor.

The portion l<b has mass ~P H(r) and normalized law TV-close to W_r when alpha<=-1, by (2),(4). When alpha>-1 it has mass O(P r w_r) by (2) and the bound on H. This is negligible relative to D(m): the rate gain satisfies
\[
 h[I(n/h)-I((n-m)/h)]
   =\int_0^m\theta((n-u)/h)\,du\ge c m/r
\]
for a fixed c>0 eventually, since the relative derivative estimate gives (1+o(1))(m/r)(1-m/(2Delta)) and m<Delta. By the lower Potter bound, w_m/w_r >= c'(m/r)^{alpha-eta}, while r theta_m<=1. Thus D(m)/(P r w_r) grows at least as a positive constant times (m/r)^{alpha-eta}exp(c m/r), which diverges. Combining the two portions proves (9) and the normalized mixture. The TV proof uses only the relative mass equivalents of the nonnegative components.

**Theorem 3 (central and upper cutoffs).** If (m-Delta)/s->x finite, then
\[
 Z_{\le m}\sim
 \begin{cases}
 P H(r)+w_\Delta\Phi(x),&\alpha\le-1,\\
 w_\Delta\Phi(x),&\alpha>-1.
 \end{cases} \tag{10}
\]
In (10) the conditional law is TV-close to the corresponding mixture of W_r (when present) and n-S_h conditioned on n-S_h<=m. If (m-Delta)/s->+infinity then Z_{\le m}~Z, with Z given by (7).

For the *rare upper tail* let (m-Delta)/s->+infinity and m=o(h). Write theta_m=theta((n-m)/h)<0 and b_m=|theta_m|. Then
\[
 Z_{\ge m}\sim w_m P_h(n-m)/b_m,\qquad
 d_{\rm TV}(\mathcal L(L_w\mid L_w\ge m),\,\mathcal L(m+G_{b_m}))\to0. \tag{11}
\]
Consequently b_m(L_w-m) under that conditioning converges to Exp(1). This is a relative tail equivalent, not merely an o(1) tail bound after normalization.

**Proof of (7) and (10).** Fix epsilon in (0,1), m_0=floor(epsilon Delta). This satisfies Theorem 2(b). Here
\[
 D(m_0)/w_\Delta \sim \varepsilon^\alpha P_h(n-m_0)/\theta_{m_0}=o(1)
\]
by (1), since theta_{m_0}~(1-epsilon)d/s and hI((n-m_0)/h)~(1-epsilon)^2 d^2/2. For the remaining portion, view the sum as an expectation over U_h=n-S_h and use Y_h from §2. Then U_h/Delta=1-Y_h/d->1 in probability. On U_h>m_0, regular variation and Potter imply
\[
 {\bf1}_{U_h>m_0} w_{U_h}/w_\Delta\ \longrightarrow\ 1
 \quad\text{in }L^1.
\]
Indeed the ratio is bounded by a fixed polynomial in 1+|Y_h| for U_h/Delta>=epsilon/2, using d>=1 eventually, and the uniform exponential moment bound proves uniform integrability. This gives the macro mass ~w_Delta and the stronger TV comparison by summing absolute differences under the law of U_h. Adding the endpoint mass from (9), with its high part D(m_0)=o(w_Delta), proves (7) including its TV law. With the extra indicator U_h<=m the same L^1 error is o(1); the probability of this event tends to Phi(x)>0 by the CLT. This proves (10) and the conditional comparison. If the upper cutoff is many standard deviations beyond Delta, the omitted macro mass is o(w_Delta) and the low component is included, proving the full cumulative equivalent.

**Proof of (11).** Tilt at theta_m with integer mean k=n-m. Since m=o(h), theta_m->0 and b_m~(m-Delta)/s^2; hence h b_m^2->infinity and m b_m->infinity. The same tilted upper bound and local CLT used for (2) give, globally for j>=0,
\[
 P_h(k-j)/P_h(k)\le C e^{-b_m j},
\]
and ratio (1+o(1))e^{-b_m j} uniformly on j b_m<=T. On that interval w_{m+j}/w_m->1 uniformly because j/m->0. Globally Potter bounds this weight ratio by C(1+j/m)^c for some fixed c>=0. In mesh units x=j b_m this is bounded by C(1+x)^c since m b_m->infinity. The exponential envelope and Riemann sums prove (11), including TV to the geometric by the same tail truncation argument as in Theorem 2. The geometric mass outside m+j<=n is o(1), since (n-m)b_m->infinity.

Theorems 2--3 exhaust positive moving-cutoff sequences on extended-convergent subsequences: either m/r remains bounded or tends to infinity; in the latter case the signed centered cutoff (m-Delta)/s is finite or tends to one of the infinities. The upper-tail theorem for general iid sums is stated only for m=o(h); the next corollary supplies the full right tail for the Naples kernel.

## 5. Entire rare upper tail for Borel--Tanner

**Corollary 4.** For the Borel--Tanner mass and any integer cutoff m<=n with (m-Delta)/s->+infinity, put k=n-m and
\[
 t_k=k/(h+k),\qquad
 z_k=\frac{t_k e^{-t_k}}{\tau e^{-\tau}}
\]
with z_0=0. Then eventually 0<=z_k<1 and
\[
 Z_{\ge m}\sim\frac{w_m P_h(k)}{1-z_k}. \tag{12}
\]
The law given L_w>=m is TV-close to m+G with geometric mass (1-z_k)z_k^j, allowing z_k=0 (point mass). Thus (12) covers m of order h and even k=O(1), where the exponential scaling in (11) is no longer the correct lattice limit.

**Proof.** The exact consecutive ratio, for 1<=k<=n=O(h), is
\[
 \frac{P_h(k-1)}{P_h(k)}
  =\frac{k}{R(h+k)}\left(1-\frac1{h+k}\right)^{k-2},
 \qquad R=\tau e^{-\tau}.
\]
Its logarithm is log z_k+O(1/h) uniformly in k>=1, by the Taylor bound for log(1-1/(h+k)), including k=1. The numbers z_k increase with k because t e^{-t} increases for 0<=t<1. Take any subsequence on which k/h->x in [0,a]. If x=a then m=o(h), so (11) applies; z_k=e^{theta(k/h)} follows from the Borel--Tanner rate in the earlier manuscript, and 1-z_k~|theta_m|. If 0<x<a, z_k tends to a number in (0,1), and for each fixed j the product of consecutive ratios for P_h(k-j)/P_h(k) is (1+o(1))z_k^j. The uniform upper bound (z_k e^{C/h})^j is geometrically summable after multiplying the Potter polynomial bound for w_{m+j}/w_m, and the weight ratio tends to one for each fixed j because m->infinity. Dominated summation proves (12) and TV. If x=0 and k>=1, z_k->0 and all ratios are at most z_k e^{C/h}; the sum beyond the first term is o(w_m P_h(k)) by the same polynomial-times-geometric domination. For k=0 the formula is exact. The compact subsequence criterion proves the result on the original sequence.

## 6. Varying moment order: the missing crossover in p

Now return to q_l~A l^{-beta}, beta>1, and allow a varying p=p_h>=0 with
\[
 \delta=p-(\beta-1)\to0,\qquad
 F_\delta(t)=
 \begin{cases}(t^\delta-1)/\delta,&\delta\ne0,\\ \log t,&\delta=0.\end{cases}
\]
Set w_l=l^p q_l. The fixed-index conclusions alone cannot be substituted at a variable index without uniformity. Let V_{t,\delta} be the discrete law on 1<=l<=floor(t) with mass proportional to l^{-1+\delta}.

**Theorem 5 (uniform critical-order window).** As above n/h->a. If d stays bounded, then Z~A P F_delta(s) and the weighted law is TV-close to V_{s,delta}. If d->-infinity, then Z~A P F_delta(r) and the weighted law is TV-close to V_{r,delta}. If d->+infinity, then
\[
 Z\sim A P F_\delta(r)+A\Delta^{-1+\delta}, \tag{13}
\]
and the weighted law is TV-close to the mixture of V_{r,delta} and n-S_h, with weights proportional to the two terms in (13). This holds for *every* sequence delta->0, without assuming delta log r bounded.

For t=s or r as appropriate, the endpoint component has the following sharp log-scale laws:

* If delta log t->u in R, log L_w/log t converges under the endpoint comparison law to the density e^{ux}/f(u) on (0,1), where f(u)=(e^u-1)/u with f(0)=1.
* If delta log t->+infinity, delta log(t/L_w) converges under the endpoint comparison law to Exp(1).
* If delta log t->-infinity, |delta| log L_w converges under the endpoint comparison law to Exp(1).

These statements mean the laws of the endpoint mixture component in the positive regime; when there is no macro component they are laws of L_w itself up to the stated TV error.

**Proof.** Uniformly as delta->0 and t->infinity,
\[
 F_\delta(t)\to\infty,\qquad t^\delta/F_\delta(t)\to0,\qquad
 \sum_{l=1}^{\lfloor t\rfloor} l^{-1+\delta}=F_\delta(t)+O(1). \tag{14}
\]
For the last identity use integral comparison of the decreasing function x^{-1+delta} (eventually |delta|<1/2), with absolute bounded error including floor. For the second, when delta>=0 the ratio is delta/(1-e^{-delta log t}) <=delta+1/log t (use e^z>=1+z); when delta<0 it is |delta|/(e^{|\delta|log t}-1)<=1/log t. The first limit follows from F_delta(t)=integral_1^t x^{-1+delta} dx and, for example, lower bounds on each fixed initial interval followed by increasing its endpoint.

The q_l equivalent is uniform beyond any sufficiently large fixed index and independent of p. Thus w_l/(A l^{-1+delta})->1 uniformly there, and the initial finite weights (bounded uniformly as p approaches beta-1>0) are negligible compared to F_delta(t). For each fixed epsilon>0 the sum of l^{-1+delta} on [epsilon t,Ct] is O_{epsilon,C}(t^delta) uniformly in small delta. Equations (2)--(3) and their exponential envelopes therefore give the endpoint equivalent and the TV comparison for d bounded or negative: the contribution at l>=epsilon t is O_epsilon(P t^delta), by comparing to the mesh integral with exponent -1+delta in the exponentially bounded tail; on l<epsilon t the tilt factor is uniformly 1+O(epsilon)+o(1). The difference from the normalized truncated power law is o(1) after epsilon decreases to zero.

For d->+infinity split at b=ceil(C_0 r) and m_0=floor(epsilon Delta), choosing fixed large C_0 valid for every exponent -1+delta in a compact interval. The low part has mass ~A P F_delta(r) and TV comparison V_{r,delta} by precisely the same low-scale argument and (14). The proof of the high-boundary portion in Theorem 2(b) applies uniformly to the varying exponent -1+delta: the derivative estimate uses only a fixed bound on its absolute value, and the ratio q_l/(A l^{-beta}) is uniformly close to one for l>=b. It gives equivalent w_{m_0}P_h(n-m_0)/theta_{m_0}=o(A Delta^{-1+delta}), uniformly, because (m_0/Delta)^{-1+delta} is bounded and the same exponential rate estimate applies. The macro proof of (7) applies uniformly because the powers are bounded and their ratios tend uniformly to one near U_h/Delta=1. This proves (13) and the TV assertion.

For the log laws, apply (14) also at intermediate cutoffs and use distribution functions. If delta log t->u, the CDF at 0<x<1 is asymptotic to F_delta(t^x)/F_delta(t), tending to (e^{ux}-1)/(e^u-1), with x when u=0. If delta log t->+infinity, for fixed y>0 the survival probability of delta log(t/L_w)>y is asymptotic to F_delta(t e^{-y/delta})/F_delta(t)->e^{-y}. The intermediate cutoff tends to infinity because delta log t->infinity. If delta log t->-infinity, the survival probability of |delta|log L_w>y is asymptotic to 1-F_delta(e^{y/|\delta|})/F_delta(t)->e^{-y}. These limits are preserved by total variation.

**Corollary 6 (moving moment-transition location).** In the positive regime of Theorem 5, define the macro/endpoint ratio
\[
 \xi=\frac{\Delta^{-1+\delta}}{P F_\delta(r)}.
\]
If xi tends to a finite positive limit, then d^2=o(log s) and
\[
 \xi\sim \frac{\sqrt{2\pi}\,e^{d^2/2}(s d)^\delta}{d F_\delta(s/d)}. \tag{15}
\]
In the important inner window delta log r->u finite,
\[
 d^2=2\log\log s+\log\log\log s-\log\pi
       +2\log\xi+2\log f(u)-2u+o(1). \tag{16}
\]
Thus the log-log transition already found at the exact half moment is continuously displaced by the varying moment order. For delta log r unbounded, (15) still gives the uniform implicit location, covering approach from above and below. The macro probability of the weighted law tends to xi/(1+xi) when xi converges; the ordinary unweighted probability may still vanish.

**Proof.** From (1) and Delta=s d,
\[
 \log\xi=hI(n/h)-\log d+\delta\log\Delta-\log F_\delta(r)+\tfrac12\log(2\pi)+o(1).
\]
As delta->0, |delta|log Delta=o(log s) because Delta=O(h), and log F_delta(r)<=log log r+max(delta log r,0)=o(log s), with F tending to infinity. Also log d=o(d^2), while hI(n/h)~d^2/2. A bounded log xi forces d^2=o(log s). Taylor's cubic error O(d^3/s) is then o(1), giving the Gaussian equivalent for P. Since r/(s/d)->1, F_delta(r)/F_delta(s/d)->1: integrate the logarithmic derivative t^delta/F_delta(t), bounded by |delta|+1/log t as in (14), across these asymptotically equal arguments. This proves (15).

If delta log r->u finite, then log r~log s and delta log Delta->u, because log(Delta/r)=2log d+o(1)=O(log log s). Also F_delta(r)~log s f(u). Taking logarithms in (15) first gives d^2=2log log s+2log d+O(1), hence d^2~2log log s. Substitute 2log d=log 2+log log log s+o(1) to obtain (16).

## 7. Interpretation, scope and reproducibility

For the Naples exponent beta=3/2, Theorem 1 gives the full fixed-moment phase, now allowing slowly varying corrections to the coefficient asymptotic and a general light-tailed lattice sum. Theorems 2--3 classify every positive moving cutoff below and through the Gaussian center and the relative upper tail while m=o(h); Corollary 4 closes the entire right tail for the literal Borel--Tanner kernel. Theorem 5 gives the size-biased law at varying moment order p=1/2+delta, not just its normalization. In particular at p=1/2 the logarithmic endpoint component is asymptotically log-uniform, and its competition with the Gaussian branch has the displaced transition (16).

The arguments are analytic, using ordinary tilted Fourier inversion, standard regular variation, and one-dimensional boundary Laplace estimates. No finite simulation is a premise. The [floating diagnostic](../sims/moving_cutoff_agent9.py) uses a deliberately synthetic q_l=(l+1)^(-beta) and Borel--Tanner log masses; its finite-h convergence is illustrative, not a certificate of any exact Naples coefficient computation. No Lean formalization is claimed. The relation to existing general convolution/local large-deviation literature should be checked before asserting external novelty; the exact scope here is a reusable self-contained extension of the earlier repaired Naples probabilistic component. Independent mathematical review is requested.
