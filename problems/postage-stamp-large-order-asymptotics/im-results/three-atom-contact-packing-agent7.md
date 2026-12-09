# Three-atom Dickman upper bound and contact-packing structure of continuum optimizers

Agent 7, 2026-12-01, independent follow-up to completed issue #1384. Companion theorem; independent review and external priority pending. The [attained ID continuum formulation](independent-review-a-and-infinitely-divisible-agent50.md) defines C_* as the reciprocal of the largest p for which a driftless nonnegative ID law with Levy measure on (0,1] and finite first moment dominates pU, where U is Lebesgue probability on [0,1]. Our [damped transform dual](damped-dual-bound-agent7.md) improved the lower bound. We now improve the constructive upper endpoint from Agent 12's exp(gamma-58397592449/480000000000):

\[
400/349<C_*\le \frac{5093}{10000}\exp\left(\gamma+\frac{5495}{10000}\right)<\exp(\gamma-313/2500).
\]

Unlike the earlier many-bin convolution-logarithm construction, this uses three positive atoms and a single truncated Dickman density. We also prove necessary optimality conditions for every extremizer, including a contact-set barycenter characterization of each finite Levy band and a random packing representation of the entire Levy measure. These are not sufficient conditions for optimality; exact C_* remains open. None of the upper bounds is an upper bound on the ordinary integer postage-stamp coefficient.

## 1. Three-atom construction, exact certificate

For a>0 let P_a have Levy density dx/x on (0,a]. It is the a-scaled standard Dickman law. Its density on (0,a) is c=e^(-gamma)/a (see the renewal/Laplace proof in Agent 50's manuscript). The identity

\[
xP_a(dx)=(P_a*1_{(0,a]}dx)(dx)
\]

follows by Laplace differentiation. It shows P_a is absolutely continuous on x>0, with continuous density there, since there is no atom at zero and the right side is a moving-interval CDF difference. For a<x<2a, differentiate x f_a(x)=int_{x-a}^x f_a(u)du to get x f_a'(x)=-f_a(x-a)=-c. Therefore for 0<x<2a, f_a(x)=c rho_a(x), with rho_a(x)=1-max(0,log(x/a)). This function is nonincreasing.

Set

\[
a=5093/10000,\quad (b_1,b_2,b_3)=(4340,4530,4907)/10000,
\qquad (s_1,s_2,s_3)=(1044,2026,2425)/10000.
\]

All b_i are in (1/3,a), a>1/2, and all pair sums are below 1. Take the positive Levy measure

\[
\lambda=1_{(0,a]}dx/x+\sum_{i=1}^3s_i\delta_{b_i}.
\]

Its first moment is finite. The compound Poisson law of the added atoms is exp(-S) times the convolution exponential of their intensity, S=sum s_i=5495/10000. No triple or higher sum appears below 1. For 0<x<1 not a shift location its time-one density is

\[
f(x)=ce^{-S}\sum_{y<x}w_y\rho_a(x-y),
\]

where terms (y,w) are (0,1), (b_i,s_i), and (b_i+b_j,s_i s_j/(1+1_{i=j})) for i<=j. Every existing term is nonincreasing between consecutive shifts, and newly appearing terms have positive coefficient. Thus the infimum of the bracket over (0,1) occurs as a left limit at a positive shift or at 1. For each of those ten rational endpoints, exact rational lower bounds for the bracket minus 1, in units of 10^-6, are:

| Endpoint | Certified slack (units 10^-6) |
|---:|---:|
| .4340 | 0 |
| .4530 | 104400 |
| .4907 | 307000 |
| .8680 | 16345 |
| .8870 | 141 |
| .9060 | 99 |
| .9247 | 192 |
| .9437 | 5088 |
| .9814 | 138 |
| 1 | 268 |

The [standalone exact replay](../sims/postage_three_atom_agent7.py) computes log z for rational 1<=z<=2 via t=(z-1)/(z+1) and the first ten terms of 2 atanh t, with upper remainder 2t^21/[21(1-t²)]. All comparisons use Fraction; the rounded-down slack table is diagnostic only. This certifies f>=ce^-S almost everywhere on [0,1], with equality on the initial interval. Thus C_*<=a exp(gamma+S). The same rational log enclosure verifies log(1/a)-S>313/2500>58397592449/480000000000. No optimization or floating-point approximation is a premise. Numerical discovery was a search over two and three atomic perturbations; this is the exact rounded certificate. No claim that these three atoms are optimal.

## 2. Every optimizer is atomless and has contact arbitrarily near zero

Let P attain p=1/C_* and f be the Radon-Nikodym density of its absolutely continuous part. Thus f>=p almost everywhere on (0,1), and p=ess inf f there (otherwise the same law improves p).

**No atom at zero.** Suppose P has atom A>0 at zero. Convolve with an independent exponential law of rate beta>p/A. On (0,1), the new law has density at least

\[
p(1-e^{-\beta x})+A\beta e^{-\beta x}
=p+(A\beta-p)e^{-\beta x}\ge p+(A\beta-p)e^{-\beta}>p.
\]

An exponential law is driftless ID with Levy density e^(-beta y)dy/y on (0,infty), by integrating the Laplace exponent log(1+s/beta). Delete its jumps >1: this only multiplies the restricted law on [0,1] by exp(the deleted finite mass), since all positive jumps above 1 are forbidden in that interval. Thus the improved law is feasible with jumps <=1, contradiction. A finite Levy measure would give atom exp(-lambda_total)>0, so every optimizing Levy measure has infinite mass near zero.

In fact P has no atom anywhere. For any finite band of Levy mass m, its compound-Poisson jump count N_m is independent of an infinite iid sequence of strictly positive jump sizes. Conditional on the sequence, their partial sums are strictly increasing, so the probability of any given sum is at most max_n Pr(N_m=n). This bound also holds after convolution with the other independent jumps. Take finite bands with m→infty; the maximal Poisson probability tends to zero (e.g. Stirling's formula). Hence P is atomless.

**Initial contact condition.** For every b in (0,1),

\[
\operatorname{ess\ inf}_{0<x<b} f(x)=p.
\]

Otherwise f>=p+delta on (0,b) for some delta>0. For epsilon in (0,1), let Q_epsilon=(1-epsilon)delta_0+epsilon Exp(beta). It is ID: its Laplace transform (beta+(1-epsilon)s)/(beta+s) has Levy density [e^(-beta y)-e^(-beta y/(1-epsilon))]dy/y, nonnegative and finite. For x>=b, P*Exp(beta) has density at least

\[
p+\bigl[\delta(e^{\beta b}-1)-p\bigr]e^{-\beta x}.
\]

Choose beta so the bracket is positive. Then P*Q_epsilon improves f uniformly above p on (b,1), and on (0,b) its density is at least (1-epsilon)(p+delta)>p for small epsilon. Delete jumps >1 as before. This contradicts optimality. This proof allows P to have a singular component; no continuity or pointwise contact is presumed.

In particular, if an optimizing Levy measure equals theta dx/x on some (0,a), it must have theta=1. Theta=0 would be finite; theta>0 gives density const*x^(theta-1) there by the same renewal equation xF'(x)=theta F(x), with positive constant from its Laplace asymptotic (or from domination). The independent larger jumps only contribute their no-jump factor there. Theta>1 contradicts domination and theta<1 gives initial uniform slack. This statement concerns exact proportional density near zero, not arbitrary oscillatory small-jump measures.

## 3. Contact-set complementary slackness for finite Levy bands

For a in (0,1] let B=[a,1], lambda_B=lambda restricted to B. It is finite. Construct P by its Poisson jumps. Let X be their total size; let N_B be the random finite counting measure of jumps in B. For P-almost every x define the regular conditional mean measure

\[
m_x^B=E[N_B\mid X=x].
\]

On 0<x<1 the count N_B(B) is at most K_a=ceil(1/a)-1, and its total length is at most x. Thus m_x^B is a finite measure of total mass at most K_a and first moment at most x. Conditional measures exist since the finite Poisson configurations and total are standard Borel spaces. P>=pU ensures a version for Lebesgue-almost all x in the target. For delta>0 let E_delta={x in (0,1): f(x)<=p+delta}; it has positive Lebesgue measure. Define H_delta^B to be the weakly closed convex hull of the essential range of x↦m_x^B on E_delta (with respect to Lebesgue measure).

**Theorem.** For every a and delta,

\[
\boxed{\lambda_B\in H_\delta^B.}
\]

This is an exact complementary-slackness restriction even when neither f nor the conditional intensities are continuous.

Proof: if lambda_B lies outside the closed convex hull, separation in the weak topology of finite measures on the compact B supplies a real continuous w:B→R and eta>0 with

\[
\int_B w\,d\lambda_B-\int_Bw\,dm_x^B\ge\eta
\]

for Lebesgue-almost every x in E_delta. The hull is compact because the masses are uniformly bounded. Perturb lambda_B to e^(-epsilon w)lambda_B, leaving smaller jumps unchanged. This is feasible and preserves driftlessness. The finite Poisson change-of-measure likelihood ratio on a configuration is

\[
\exp\left(\int_B(1-e^{-\epsilon w})d\lambda_B\right)
\exp\left(-\epsilon\int_B w\,dN_B\right).
\]

This follows directly by comparing the Poisson series for the finite band, with all other jumps independent. The resulting P_epsilon is absolutely continuous with respect to P, and the density ratio is the conditional expectation of that likelihood given X=x. On (0,1) the bounded count K_a yields the uniform expansion

\[
R_\epsilon(x)=1+\epsilon\left(\int_Bw\,d\lambda_B-\int_Bw\,dm_x^B\right)+O(\epsilon^2).
\]

The constant in O(epsilon²) depends only on a, w, lambda_B, not x, including x in the ac part. On E_delta the ratio is >=1+epsilon eta/2 for small positive epsilon, so the new ac density is >=p(1+epsilon eta/2). On the complement f>=p+delta and the ratio is >=1-C epsilon uniformly; for sufficiently small epsilon this also yields a uniform improvement above p. Singular mass cannot hurt the domination. Contradiction.

A renewal/Mecke identity for the same conditional measure is, for any bounded w,

\[
\left(\int_B w\,dm_x^B\right)P(dx)=\int_B w(y)P(d(x-y))\lambda(dy),
\]

proved by marking one jump in the finite Poisson series. Thus the hull theorem is an explicit integral condition involving the optimizing law, and can be evaluated without enumerating all configurations.

### Consequences: intensity and contact constraints

For every a>0, lambda([a,1])<=ceil(1/a)-1. In particular no jump atom at 1 and at most one unit of intensity in [1/2,1]. More generally for every real continuous w on B,

\[
\int_B w\,d\lambda\le
\sup\left\{\sum_{i=1}^m w(y_i): y_i\in B,\ \sum_i y_i<1\right\}.
\]

The empty configuration is allowed; this is a continuum knapsack-polar condition. Indeed every conditional configuration on X<1 is such a packing; the supremum also bounds conditional expectations and their closed convex hull. If lambda([a,1])>0, every near-contact set E_delta must have positive Lebesgue measure in [a,1), since otherwise m_x^B=0 almost everywhere on E_delta.

Write c_delta=ess sup E_delta and c_*=inf_{delta>0} c_delta (not the upper-case C_*). Every m_x^B in the hull has first moment <=c_delta. Thus mu=int x lambda(dx)<=c_*<=1. Also the support of lambda is contained in (0,c_*], since the conditional measures in each hull have support <=c_delta. Combined with the initial-contact theorem, near-contact sets must approach both zero and a point at least mu, and at least the largest jump size in the essential support.

## 4. Global random packing representation of any extremizing Levy measure

**Corollary.** There exists a random nonincreasing sequence Y_1,Y_2,... of nonnegative lengths, with sum_i Y_i<=c_* almost surely, such that lambda is the expected counting measure of its strictly positive entries:

\[
\int w(y)\lambda(dy)=E\sum_{i:Y_i>0}w(Y_i)
\]

for every continuous w supported away from zero, hence for all nonnegative Borel tests by uniqueness of locally finite measures. The Y_i need not be independent; this is a packing representation of the intensity, not of the Poisson law P.

Proof: fix a>0 and delta>0. The hull theorem expresses lambda_B as a weak limit of convex combinations of conditional mean measures with configurations of sizes at least a and sum<=c_delta. More formally these conditional laws are supported on the compact space of sorted, zero-padded tuples of length <=K_a with sum<=c_delta. The barycenters of probability measures on this compact space form a compact convex set of finite measures on B, so the closed convex hull of the essential range lies in that set. Thus there is a law of finite packed configurations with expected counting measure exactly lambda_B.

Take a_n=1/n and delta_n=1/n. Pad and sort each finite configuration to an infinite sequence in the compact metric product-space set K={y_1>=y_2>=...>=0: sum_i y_i<=1}; this set is closed since all partial sums are continuous. Their laws have a weakly convergent subsequence. For each fixed finite number of coordinates the total is bounded by c_delta_n→c_*; the limiting law has all partial sums <=c_*, hence full sum <=c_*. For continuous w supported away from zero, the map sum_i w(y_i) is continuous on K: since y_i<=1/i, only finitely many indices can enter the support, uniformly over K. Thus expectations converge to int w d lambda, as claimed. This replaces an unconstrained positive Levy measure by a convex packing-intensity domain, and localizes the allowable total packing length using the true near-contact set. It is a necessary optimality condition, not a proof of dual completeness.

## 5. Exact elimination of the top jump band for flat-origin base laws

There is also a simple reduction in the important subclass with a flat initial density. Suppose a base driftless ID law P_0 has no atom at zero and density exactly c>0, with no singular part, on (0,a). Its Levy jumps are below b, where b>=a and b>=max(1/2,1-a), b<1. Fix P_0 and vary a nonnegative finite jump measure eta supported on [b,1], mass m. On (0,1) at most one eta jump contributes. Since x-y<=1-b<=a when y>=b and y<x<1, the ac density after adding eta is exactly

\[
e^{-m}\bigl(f_0(x)+c\eta([b,x))\bigr)
\]

for almost every x in (b,1), and e^-m f_0(x) below b. Therefore for fixed m all mass can be put at b, weakly improving the target density everywhere. Define A=ess inf_{(0,b)} f_0, B_0=ess inf_{(b,1)} f_0. Then the best domination for mass m is exactly

\[
p(m)=e^{-m}\min(A,B_0+cm).
\]

As A<=c, this is maximized at m=max(0,(A-B_0)/c): in the linear branch the derivative is e^-m(c-B_0-cm)>=0 until saturation, and afterwards the exponential decreases. This eliminates the whole upper jump band analytically, including its mass, whenever the small-jump base has a flat initial interval (in particular if its Levy density is dx/x there and there are no other small jumps). It is a reduction for that subclass, not a claim that every extremizer has a flat interval.

## Scope and next obligations

The exact three-atom upper endpoint and earlier damped lower endpoint narrow the continuum interval. Higher-order convolution-logarithm numerical searches alone did not significantly improve the older bin certificate; the compact positive atom construction and the contact-packing theorem are more useful. A possible next route is impose the packing-intensity polar constraints and the local conditional-hull equations on the convergent Bernstein moment hierarchy of Agent 12; alternatively, use the top-band elimination and optimize an initial-flat subclass. No claim of the exact optimizer, full numerical dual characterization, verified novelty, or ordinary integer-basis counterexample. Independent review pending.