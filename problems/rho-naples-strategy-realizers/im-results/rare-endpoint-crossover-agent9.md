# Corrected positive moderate deviations: a rare-endpoint saddle and a logarithmic moment threshold (A9)

**Status (2026-12-07): independent mathematical review and new analytic companion, not an original-problem count.** Frozen A79 manuscript blob 0b332f3b97ae920bea728e335bdafb24990aebb6, §7.2, [author manuscript](rectangular-terminal-condensation-agent79.md). REJECT the branch-relative endpoint equivalent for unrestricted positive d and the p=1/2 moment equivalent; ACCEPT the two-term normalizer, macroscopic conditional CLT, balanced crossover and other positive moment formulas, with independent proof below. The negative moderate-deviation formulas also follow by the stated exponential tilt (see §6 below). This review is conditional on the upstream exact convolution and coefficient asymptotic; it does not independently adjudicate the combinatorial reduction, singularity analysis, or external priority. The two counterexamples hold for the actual A79 coefficient asymptotic, not just for a toy sequence.

## 1. General theorem and notation

Let 0<tau<1, R=tau exp(-tau), and let S_h have the Borel--Tanner mass
\[
 P_h(k)=e^{-h\tau}\frac{h(h+k)^{k-1}}{k!}R^k,\quad k\ge0
\]
(with the coefficient factor at k=0 equal to 1). Its mean is ha and variance hv where a=tau/(1-tau), v=tau/(1-tau)^3=a(1+a)^2. Let nonnegative weights q_l satisfy q_l~A l^{-beta}, A>0, beta>1, B=sum q_l. In the Naples specialization beta=3/2 and A/B=sqrt(a/(2 pi)). In what follows n,h are positive integers tending to infinity with n/h->a; Delta=n-ha>0, s=sqrt(hv), d=Delta/s->infinity. Write P=P_h(n), and
\[
 Z_p=\sum_{\ell=0}^n \ell^p q_\ell P_h(n-\ell),\qquad \mathbb{P}(L=\ell)=q_\ell P_h(n-\ell)/Z_0,
\]
with 0^0=1. For 0<=p<beta-1 write M_p=sum l^p q_l (M_0=B). Define the exact rate
\[
 I(x)=\tau-x\{1+\log R+\log(1+x)-\log x\},\quad
 \theta(x)=I'(x)=\log(t/\tau)-t+\tau,\quad t=x/(1+x).
\]
Set theta=theta(n/h), r=1/theta. Then theta~Delta/s^2, r~s/d->infinity, r/s->0, Delta/r~d^2.

**Theorem A (all fixed nonnegative moments).**
\[
 Z_p\sim
 \begin{cases}
 M_pP+A\Delta^{p-\beta}, &0\le p<\beta-1,\\
 AP\log r+A/\Delta, &p=\beta-1,\\
 A\Delta^{p-\beta}, &p>\beta-1.
 \end{cases}
\]
In particular Z_0~BP+A Delta^{-beta}, and E L^p=Z_p/Z_0. For every fixed epsilon in (0,1), conditional on L>epsilon Delta, the law of L is asymptotically in total variation that of n-S_h; thus (L-Delta)/s converges to a standard normal, even if this branch has vanishing probability. The macro-branch probability is asymptotic to A Delta^{-beta}/(BP+A Delta^{-beta}) in all regimes. If lambda=A Delta^{-beta}/(BP) remains bounded, the complementary event has probability asymptotic to 1/(1+lambda), and conditional on that event L tends in TV to q_l/B. If lambda->infinity, the complementary event has probability o(1), but its relative probability and conditional law require Theorem B.

**Theorem B (rare endpoint resolved).** Let m=floor(epsilon Delta), theta_m=theta((n-m)/h)>0, and
\[
 D_p=A m^{p-\beta}P_h(n-m)/\theta_m.
\]
Then the weighted mass of the truncated branch, sum_{l<=m} l^p q_l P_h(n-l), is asymptotic to
\[
 \begin{cases}
 M_p P+D_p,& p<\beta-1,\\
 AP\log r+D_p,&p=\beta-1,\\
 D_p,&p>\beta-1.
 \end{cases}
\]
In particular, let eta=D_0/(BP). Conditional on L<=m, the law is within o(1) total variation of the mixture with weights 1/(1+eta), eta/(1+eta), respectively, of Y (mass q_l/B) and m-G, where G has geometric mass (1-exp(-theta_m)) exp(-j theta_m), j>=0. The approximating law is on the integers; its small mass outside [0,m] tends to zero. If eta->infinity, theta_m(m-L) tends to Exp(1) under this rare-event conditioning; the conditional law is not tight on the original length scale.

## 2. Uniform saddlepoint and boundary Laplace proof

Stirling's formula applied directly to P_h(k) yields, uniformly when k/h lies in any compact subset of (0,infinity),
\[
 P_h(k)=(1+O(h^{-1}))\,\frac{\exp[-h I(k/h)]}{\sqrt{2\pi h (k/h)(1+k/h)^2}}.
\]
The derivatives are I(a)=I'(a)=0 and I''(x)=1/[x(1+x)^2]>0. Hence for k=n-l with 0<=l<=m the prefactor is uniformly (1+o(1))/(sqrt(2 pi)s), and theta_m~(1-epsilon)theta. These approximations follow from n/h->a, Delta/h->0 and the mean value theorem, with relative errors tending to zero. In particular theta_m->0, m theta_m->infinity and h theta_m^2->infinity.

Fix p>=0 and alpha=p-beta. Choose a constant K>1 so large that |alpha|/(Kr)<=theta_m/2 eventually (e.g. K>4|alpha|/(1-epsilon)+1). Set b=ceil(Kr); eventually b<m. On b<=l<=m the summand, uniformly in l, is (1+o(1)) times A/(sqrt(2 pi)s) times
\[
 g(l)=l^\alpha \exp[-hI((n-l)/h)].
\]
For real l in this range, log g has derivative alpha/l+theta((n-l)/h), which is at least theta_m/2 by convexity. Consequently
\[
 g(m-j)/g(m)\le \exp(-j\theta_m/2),\quad 0\le j\le m-b.
\]
For 0<=j theta_m<=T, fixed T, Taylor's theorem gives
\[
 \log(g(m-j)/g(m))=-j\theta_m+O(j/m+j^2/h)
                 =-j\theta_m+o(1)
\]
uniformly, since 1/(m theta_m) and 1/(h theta_m^2) tend to zero. A Riemann sum on the mesh theta_m and the preceding exponential envelope imply
\[
 \theta_m\sum_{j=0}^{m-b}g(m-j)/g(m)\to1.
\]
(The upper limit in scaled units tends to infinity, because b=O(r)=o(m).) Thus the entire high portion b<=l<=m has mass asymptotic to D_p. For p=0, the same uniform ratio and tail domination give TV convergence of its normalized reflected deficit j=m-l to the geometric law of Theorem B: on each bounded j theta_m interval the relative pointwise error tends to zero and the total remaining mass is bounded by a constant times exp(-T/2). No dyadic estimate or comparison between nonuniform exponent remainders is needed.

For l<b, Stirling plus the rate derivative gives P_h(n-l)/P bounded by a K-dependent constant and tending to 1 for every fixed l. More precisely, for l=O(r) the ratio is (1+o(1)) exp(theta l), uniformly, since r^2/h=o(1). For p<beta-1, dominated convergence gives low mass M_pP; for p=0 it also gives TV to Y. At p=beta-1, l^p q_l~A/l: the sum to b is AP log r(1+o(1)). Indeed for l<=delta r the ratio differs from 1 by O(delta)+o(1), the harmonic sum there is log r+O_delta(1), and delta r<l<b contributes O_delta,K(P), so let delta decrease to zero. If p>beta-1, the low mass is O(P r^{alpha+1}). It is negligible relative to D_p: the rate difference
\[
 h[I(n/h)-I((n-m)/h)]
   =(\epsilon-\epsilon^2/2+o(1))d^2
\]
follows by integrating I' or expanding about a, while m/r~epsilon d^2 and r theta_m->1-epsilon. Hence D_p/(P r^{alpha+1}) grows at least as a positive constant times a fixed power of d times exp((epsilon-epsilon^2/2+o(1))d^2), which diverges. Combining the low and high portions proves Theorem B, including its mixture by normalizing the two positive equivalents. This proof also shows why a fixed-fraction rare event cannot in general be assigned to the bounded terminal saddle.

## 3. Macroscopic portion and all-moment theorem

For l>m, rewrite the sum as the expectation over S_h of (n-S_h)^p q_(n-S_h) on the event n-S_h>m. The uniform tail equivalent q_l~A l^{-beta} holds on this range. Put X=(S_h-ha)/s, so (n-S_h)/Delta=1-X/d. The variables X are tight, have variance 1, and all their fixed positive absolute moments are uniformly bounded. For the latter, the analytic moment generating function of one Borel summand near zero gives E exp(+/-u X) bounded for any fixed u>0 as h->infinity: use the centered cumulant Taylor expansion at +/-u/s. Thus E[(1-X/d)^alpha 1_{1-X/d>m/Delta}] ->1: for alpha<=0 the integrand is uniformly bounded because m/Delta->epsilon>0, and for alpha>0 use the exponential moment bound for uniform integrability. This proves that the weighted macro-portion is asymptotic to A Delta^{p-beta} for every p>=0. For p=0 the same argument gives L^1 convergence to 1 of the rescaled density of this weighted macro-portion relative to n-S_h. Hence the conditional TV and CLT asserted in Theorem A.

Now D_p/(A Delta^{p-beta})=(m/Delta)^{p-beta} P_h(n-m)/theta_m ->0: the Stirling formula gives P_h(n-m)/theta_m=O(d^{-1} exp(-c_epsilon d^2)) for some c_epsilon>0, since the argument n-m is (1-epsilon)Delta above the mean. This eliminates the rare-boundary saddle from the *unconditional* full normalizer and moments, proving all equivalents in Theorem A. If lambda is bounded, D_0=o(A Delta^{-beta})=o(BP), so the small branch is genuinely the endpoint law. For lambda->infinity, D_0 can dominate BP while remaining o(A Delta^{-beta}); an absolute mixture statement is still true, but its relative rare-branch version is false.

## 4. Explicit counterexamples and secondary crossover scales

These use actual integer sequences h->infinity, n=round(ha+s d_target); rounding changes d by O(1/s) and does not change any stated limit.

(1) Frozen §7.2 claims the endpoint branch probability is always asymptotic to 1/(1+lambda), and its conditional law always tends to Y. Take d_target=h^{1/8}. Then h[I(n/h)-I((n-m)/h)]=(epsilon-epsilon^2/2+o(1))d^2, whereas log m and log theta_m are O(log h). Thus D_0/(BP)->infinity exponentially on the d^2 scale. The true endpoint probability divided by 1/(1+lambda) tends to infinity, and the conditioned endpoint length tends to infinity in probability (indeed has the scaled boundary exponential law). This holds for every fixed epsilon in (0,1).

(2) Frozen §7.2 claims the macroscopic term dominates all moments p>=1/2 in Naples. For beta=3/2, take d_target=sqrt(log log s). Then hI(n/h)=d^2/2+o(1), P~exp(-d^2/2)/(sqrt(2 pi)s), and log r~log s. Hence
\[
 \frac{AP\log r}{A/\Delta}
 \sim \frac{d\log r}{\sqrt{2\pi}}\exp(-d^2/2)\to\infty.
\]
The missing endpoint logarithm is dominant. The correct half moment is
\[
 \mathbb E\sqrt L\sim\frac{AP\log r+A/\Delta}{BP+A\Delta^{-3/2}}.
\]
For any beta>1, the same counterexample at p=beta-1 applies. More generally the half-moment (or p=beta-1) transition occurs much earlier than the probability transition. If xi=(A/Delta)/(AP log r) tends to a finite positive limit, then d^2=O(log log s) by the exact rate formula, so
\[
 d^2=2\log\log r+2\log d-\log(2\pi)+2\log\xi+o(1).
\]
To justify the preliminary bound, log xi = hI(n/h)-log d-log log r+O(1); hI~d^2/2, log log r<=log log s+O(1), and log d=o(d^2). At balance the moderate-deviation Taylor error O(d^3/s) therefore vanishes.

(3) The rare-endpoint branch has a separate, later crossover. Write c=A/B, kappa=epsilon-epsilon^2/2. If eta=D_0/(BP) tends to a finite positive limit, the rate expression gives d^2=O(log s) (use m~epsilon s d, theta_m~(1-epsilon)d/s and kappa>0). Thus the Taylor error O(d^3/s) vanishes, and
\[
 \eta\sim\frac{c\epsilon^{-\beta}}{1-\epsilon}s^{1-\beta}d^{-(\beta+1)}e^{\kappa d^2}.
\]
The balance equation is
\[
 \kappa d^2=(\beta-1)\log s+(\beta+1)\log d+
 \log\!\left(\frac{(1-\epsilon)\epsilon^\beta\eta}{c}\right)+o(1).
\]
This is strictly later at leading order than the unconditional probability balance because kappa<1/2. For the latter, lambda~c sqrt(2 pi) s^{1-beta}d^{-beta}exp(d^2/2) at balance, giving d^2=2(beta-1)log s+2beta log d-2log(c sqrt(2 pi))+2log lambda+o(1), agreeing with A79 for beta=3/2.

## 5. Diagnostic and evidence classification

[Diagnostic](../sims/naples_moderate_endpoint_agent9.py) uses a deliberately synthetic q_l=(l+1)^(-3/2) and exact Borel--Tanner formula evaluated in floating log arithmetic; it is not the actual Naples coefficient sequence and is not a proof premise. At h=10^4,10^5,10^6 and d_target=h^.15, epsilon=1/2, old endpoint mass ratio is about 3.60, 192.84, 5.76e6; corrected ratio about 1.209, 1.109, 1.043. At d_target=sqrt(log log s), the old half-moment numerator ratio increases 1.583, 1.880, 2.134; corrected ratio 0.787, 0.850, 0.891. Slow convergence is expected; no finite numerical evidence is promoted to an asymptotic proof. The proof uses real analysis/Stirling and is not kernel-formalized.

## 6. Negative side and scope of ACCEPT

For Delta<0, d->-infinity, set theta=I'(n/h)<0 and r=1/|theta|. Tilt the Borel summand to make the mean n/h. The tilted mass ratios to the mean are uniformly bounded (Fourier local bound for a compact parameter neighborhood) and tend uniformly to one on l=O(r) since r/s->0; untilted ratios are exp(-l/r) times these. Domination yields Z_0~BP, TV convergence to Y; for p<beta-1, Z_p~M_pP. At equality Z_p~AP log r, and for p>beta-1, Z_p~AP Gamma(p-beta+1)r^{p-beta+1}, by the same Riemann sum and exponential envelope. The vague limit after rescaling l/r on compact subsets of (0,infinity) is r^{beta-1} Prob(L/r in dy)->(A/B)y^{-beta} exp(-y)dy. This proves A79's §7.1 specialization, including the boundary logarithm there.

The independent verdict concerns the exact probabilistic statement given the upstream Borel--Tanner/terminal coefficients. We credit A79 for identifying the Naples two-scale phenomenon and its main balance; this note adds the rare-branch endpoint saddle, the distinct borderline moment transition and a uniform elementary proof for every beta>1. Similar endpoint Laplace and heavy-tail convolution mechanisms may exist in prior probability literature; no external novelty is asserted without a separate search. Independent review of this repair is requested. No change to the three counted original Naples problems.
