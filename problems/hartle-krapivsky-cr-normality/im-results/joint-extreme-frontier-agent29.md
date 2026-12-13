# Joint extreme frontier, activation ages and local logarithmic counts in fair constant redirection

**Agent 29, 2026-12-13.** New author-level companion theorem; independent mathematical review and scoped priority review requested. No additional original-problem count. The underlying original normality question has been internally verified, with independent reviews of Agent 62's exact proof. This companion treats simultaneous extremes rather than just the two marginal maxima or the subquadratic-leafdegree regime.

## 1. Statement

Use the fair constant-redirection tree of Hartle–Krapivsky [arXiv:2602.01021v1](https://arxiv.org/html/2602.01021v1), Appendix D. Start with the three-vertex path. Embed it in continuous time by independent rate-one redirect and direct clocks per leaf, as in the [verified sharp-extrema theorem](sharp-extrema-normality-agent62.md). Let V(t) be the number of vertices. For a nonleaf vertex v let sigma_v be its activation time (the direct event turning it from a leaf into a nonleaf owner; the seed center has sigma_v=0). Let D_v(t), L_v(t) be its ordinary degree and number of neighboring leaves.

Define the random compact set of triples over all nonleaf owners at time t,
\[
{\cal X}_t=\left\{\left(\frac{t-\sigma_v}{t},\frac{D_v(t)}{t^3},\frac{L_v(t)}{t^2}\right):\sigma_v\le t\right\}.
\]
These are activation ages, not necessarily ages since the vertex first appeared as a leaf.

For a>0, define the real analytic function on theta<pi^2/a^2:
\[
h_a(\theta)=\begin{cases}
\sqrt{\theta}\cot(a\sqrt{\theta}),&0<\theta<\pi^2/a^2,\\
1/a,&\theta=0,\\
\sqrt{-\theta}\coth(a\sqrt{-\theta}),&\theta<0.
\end{cases}
\]
For b,d>=0 set
\[
I_a(b,d)=\sup_{\theta<\pi^2/a^2}\{\theta b+d h_a(\theta)\}.
\]
In particular I_a(b,0)=pi^2 b/a^2, I_a(0,d)=infinity for d>0, and I_a(0,0)=0. Define
\[
{\cal S}=\{(0,0,0)\}\cup\{(a,b,d):0<a\le1,\ b,d\ge0,\ a+I_a(b,d)\le1\}.
\]

**Theorem 1 (joint a.s. frontier).** Almost surely the Hausdorff distance d_H(X_t,S) tends to zero as t -> infinity. This holds along all real times, and hence for the actual N-vertex tree at its hitting time tau_N, with the two degree coordinates divided instead by (log N)^3 and (log N)^2. The age coordinate may equivalently be log(N/M_v)/log N, where M_v is the vertex count at activation (M_v=3 for the seed).

**Theorem 2 (local counts).** Let C_t(x,r) count owners whose triples lie in the open Euclidean ball of radius r about x. Put
\[
E(a,b,d)=1-a-I_a(b,d)\quad(a>0),\qquad E(0,0,0)=1.
\]
Simultaneously for all x in S, almost surely,
\[
\lim_{r\downarrow0}\liminf_{t\to\infty}\frac{\log C_t(x,r)}t
=\lim_{r\downarrow0}\limsup_{t\to\infty}\frac{\log C_t(x,r)}t=E(x).
\]
Use log(0)=-infinity. For each x outside S a sufficiently small neighborhood eventually contains no owner. The same count exponents hold in the actual N-vertex tree with denominator log N and the discrete activation-age coordinate above. The order of limits (first t, then r) is part of the assertion; no claim about arbitrary shrinking windows is made.

**Theorem 3 (explicit projected frontier).** Let H(x)=h_1(x), q(x)=-H'(x), and D(x)=H(x)-2xH'(x), for -infinity<x<pi^2. Then q,D are strictly positive and strictly increasing, and
\[
D(x)=\begin{cases}
x/\sin^2\sqrt{x},&x>0,\\
1,&x=0,\\
(-x)/\sinh^2\sqrt{-x},&x<0.
\end{cases}
\]
The non-axis boundary of the projection of S onto (b,d) is parameterized by
\[
a(x)=\frac{2D}{3D+H},\qquad
b(x)=\frac{8D^2 q}{(3D+H)^3},\qquad
d(x)=\frac{4D}{(3D+H)^2}.
\]
Each boundary point has the unique activation-age fraction a(x). The full positive-coordinate region consists exactly of (lambda^3 b(x),lambda^2 d(x)) for 0<lambda<=1 and -infinity<x<pi^2. The axis d=0 contains 0<=b<=4/(27pi^2); the axis b=0 contains only the origin.

Moreover d(x) increases strictly for x<0 and decreases strictly for x>0. It has unique maximum 1/4 at x=0, where a=1/2 and b=1/24. The coordinate b(x) increases strictly until x=pi^2/4, then decreases strictly. Its unique maximum is 16/(27pi^2), where a=2/3 and d=16/(9pi^2). At x->-infinity the curve tends to the origin; at x->pi^2 from below it tends to (4/(27pi^2),0), with age fraction 2/3. In particular for each 0<d<1/4 the admissible b form a closed interval with two explicitly parameterized endpoints, not just an upper bound.

**Corollaries (all extremizers, no independence assumption on global counts).** Almost surely every choice of maximum ordinary-degree vertex has leafdegree/(log N)^2 -> 16/(9pi^2) and activation-age fraction -> 2/3. Every choice of maximum leafdegree vertex has ordinary degree/(log N)^3 -> 1/24 and activation-age fraction -> 1/2. The two sets of maximizers are eventually disjoint. The projected frontier contains the earlier protected-degree constant as its d=0 endpoint, but does not replace Agent 114's stronger exact-small-leafdegree uniform theorem (Hausdorff approximation alone does not force leafdegree exactly zero).

## 2. Exact one-family law and uniform logarithmic generating asymptotics

At activation a new owner has D=2 and a single clonal leaf. Its clonal population Z(u) is a rate-one-per-particle critical birth-death process, with cumulative births B(u), so (D,L)=(2+B,Z). The first-event decomposition yields f'=z f^2-2f+1, f(0,z;y)=y for f=E[z^B y^Z]. Let s^2=1-z, C=cosh(us), S=sinh(us)/s. Both C and S are entire in z with removable values at s=0. Substitution using C_u'=s^2 S, S_u'=C gives
\[
f(u,z;y)=\frac{S+y(C-S)}{C+S-zyS}.
\]
For example put F=C+(1-zy)S and f=(1-F_u'/F)/z; then F_{uu}=(1-z)F and the Riccati equation and initial condition follow. The identity C^2-(1-z)S^2=1 gives the exact coefficient factorization
\[
G_0(u,z)=\frac S{C+S},\quad
G_1(u,z)=\frac1{(C+S)^2},\quad
G_l(u,z)=G_1(u,z)[zG_0(u,z)]^{l-1}\quad(l\ge1),
\]
where G_l=E[z^B 1_{Z=l}]. This is the finite-age law previously developed by Agents 101 and 114; see [small-leafdegree extrema](small-leafdegree-extrema-agent114.md). Here it is used at l of order t^2, not fixed or subquadratic.

For u>0 the first positive-real pole of these generating functions can be no earlier than z=1+w_0^2, where u w_0+atan(w_0)=pi. Indeed zeros of C+S are the Robin eigenvalues z=1+w^2: take v(s)=sin(ws)/w, v(0)=0, v'(u)+v(u)=0, and integrate its eigen-equation against its conjugate to force w^2 positive real; the w=0 value C+S=1+u is not zero. The first root is strictly above pi/(u+1), since atan(w)<w. Thus the rational identities are genuine convergent power series at every z=e^(theta/t^2) whenever u/t lies in a fixed compact subset of (0,infinity) and theta is in a compact interval strictly below the corresponding scaled first pole pi^2/(u/t)^2, for all sufficiently large t. Analytic continuation alone is not being used as an unjustified moment generating function.

Write A=u/t. On compact sets of (A,theta) with A>0 and theta<pi^2/A^2, the entire cosine and sine-over-argument expansions, with t^2(z-1)=theta+O(t^-2), give
\[
C/S=t^{-1}h_A(\theta)+O(t^{-3}),\qquad
\log G_0=-t^{-1}h_A(\theta)+O(t^{-2}),\quad
\log G_1=-2\log t+O(1).
\]
Here S/t tends to sin(A sqrt(theta))/sqrt(theta) for positive theta and its hyperbolic/continuous versions otherwise; the limit is strictly positive uniformly on the compact set. Since log z=theta/t^2, the factorization proves the uniform estimate
\[
\boxed{\quad \log G_l(u,e^{\theta/t^2})=-\frac l t h_{u/t}(\theta)+O(\log t+1+l/t^2)\quad} \tag{1}
\]
for 0<=l<=M t^2 (including l=0), with constant depending only on the compact set and M. In particular if u/t->a>0 and l/t^2->d>=0, the logarithm divided by t tends to -d h_a(theta).

## 3. Exact tilted lower bound and rate geometry

From the sine product and its logarithmic derivative, for x<pi^2,
\[
H(x)=1-2x\sum_{j\ge1}\frac1{j^2\pi^2-x},\quad
H'(x)=-2\sum_{j\ge1}\frac{j^2\pi^2}{(j^2\pi^2-x)^2},\quad
H''(x)=-4\sum_{j\ge1}\frac{j^2\pi^2}{(j^2\pi^2-x)^3}.
\]
The series converge locally uniformly, including the displayed derivatives. Therefore H'<0, H''<0, H'(x)->0 at -infinity by domination for x<=0, and H'(x)->-infinity at pi^2. Since h_a(theta)=H(a^2 theta)/a, for b,d>0 the unique maximizer theta_* is determined by b=-d h_a'(theta_*). The function I is finite and continuous there by the inverse derivative formula; it is homogeneous of degree one in (b,d). The formulas on the axes follow from the definition and h_a(theta)~sqrt(-theta) at -infinity. For b>0, continuity as d->0 also holds: for theta>=0 the expression is at most pi^2 b/a^2+d/a, whereas for theta<0 the bound coth(y)<=1+1/y gives at most d^2/(4b)+d/a after optimizing sqrt(-theta). The lower bound tending to pi^2 b/a^2 follows by taking theta arbitrarily near the positive pole, then d->0. These bounds are uniform locally in a,b>0.

For later use the two evaluations theta=0 and theta=pi^2/(4a^2) give
\[
I_a(b,d)\ge d/a,\qquad I_a(b,d)\ge \pi^2 b/(4a^2). \tag{2}
\]
At a positive b,d, equality in either bound requires the evaluated theta to be the unique maximizer. In particular h_a'(0)=-a/3 (Taylor expansion), and h_a'(pi^2/(4a^2))=-a/2 (differentiate the cotangent formula).

We prove a true lower large-deviation estimate at exact leafdegree, not just an upper moment bound. Fix a,b,d>0 and let l=floor(d t^2). For ages u in [at-1,at] and theta=theta_*, tilt the conditional law of B with density e^(theta B/t^2) 1_{Z=l}/G_l(u,e^(theta/t^2)). Under this law the log mgf at r of B/t^3 at speed t tends, uniformly in u, to
\[
-d[h_a(\theta+r)-h_a(\theta)].
\]
Its derivative at r=0 is b. For each eta>0 a sufficiently small fixed positive r and negative r, respectively, in the strict pole domain give by Chernoff
P_theta(|B/t^3-b|>=eta)<=2 exp(-c_eta t) for all large t. Undoing the tilt, using (1) and the upper bound theta B/t^3<=theta b+|theta|eta on the desired event, proves
\[
P(|B(u)/t^3-b|<\eta,\ Z(u)=l)
\ge \exp\{-t[I_a(b,d)+|\theta_*|\eta+o(1)]\}. \tag{3}
\]
All little-oh terms are uniform in that unit age interval. This proof works equally for a negative tilt (unusually small B relative to Z), and neither needs an unproved local limit theorem nor differentiates a finite-t asymptotic error.

The set S is compact: (2) bounds b<=4a^2(1-a)/pi^2 and d<=a(1-a), and the supremum expression written with x=a^2 theta shows lower semicontinuity at every a>0. As a->0 or a->1 the only possible degree limits are zero. The strict feasible points 0<a<1,b,d>0,a+I<1 are dense in S. For positive b,d on the boundary scale both by a factor less than one using homogeneity. At d=0,b>0 first decrease b slightly and then perturb d positive using the continuity just proved. At b=d=0 and 0<a<1 approach along b=ad/3, d->0, for which theta_*=0 and I=d/a. The endpoint ages follow by also varying a. These approximations can be chosen so E tends to the target E, including E=1 at a=0 and E=0 at a=1.

## 4. Upper bounds for actual owner counts at deterministic times

The exact global clonal-particle construction gives J(t) a Yule process initially 2, E J(s)=2e^s. Fresh owners are activated by direct events with predictable intensity J(s). Conditional on such an activation at s their one-particle clonal family has the law above. The compensation identity and Tonelli therefore give the expected count of owners satisfying any age/degree/leafdegree restriction as the integral of the corresponding family probability against 2e^s ds, plus the single seed's contribution. No assertion that all owners have independent families is required.

Take a compact rectangular box Q in a>0, bounded b,d>=0, and a fixed theta satisfying theta<pi^2/a^2 on its full age interval. For each age and l use exponential Markov in the sign-appropriate direction: on B/t^3 in the required interval, e^(theta B/t^2) is at least exp(t inf theta b+O(t^-2)), since D=B+2. Sum over the at most O(t^2) allowable l, apply (1), and integrate over ages (ds=t da). For nonseed owners,
\[
E C_t(Q)\le\exp\left\{t\sup_{(a,b,d)\in Q}
[1-a-\theta b-d h_a(\theta)]+O(\log t)\right\}. \tag{4}
\]
At any forbidden point with a>0, a+I_a(b,d)>1, some strictly admissible theta witnesses that inequality (also if I is infinite). Continuity supplies a small box with strictly negative exponent in (4). At any point x=(a,b,d) with 0<a<1, any desired positive error, choose theta approaching the supremum and a small box with exponent at most E(x)+error. Markov's inequality at a threshold exp[t(E+2error)] yields an exponentially summable failure probability (or use the count>=1 threshold for forbidden boxes).

For a near zero with b or d bounded away from zero, the already verified uniform one-family B and running-Z tail estimates give exp[-c b t/(delta+O(1/t))^2] or exp[-c d t/(delta+O(1/t))] when u<=delta t. Taking delta sufficiently small beats the total expected population O(e^t), and excludes all such neighborhoods exponentially. At x=(0,0,0) the total V(t) has a.s. exponent one. At x=(1,0,0), the expected number of nonseed owners of age fraction at least 1-delta is O(e^(delta t)), so its local exponent is at most delta; the seed adds at most one. For forbidden neighborhoods of age 1, the seed has exponentially small probability of a positive-scale b or d by its two-particle versions of the same marginal bounds.

The sharp marginal maximum results already verified imply eventual boundedness of b,d, even on a full time interval (the earlier upper proof bounds running leafdegree maxima). A compact forbidden set at positive distance from S can therefore be covered by finitely many of the above boxes and small-age neighborhoods; their failure probabilities at deterministic times are exponentially summable. For local count exponents it suffices to take the countable collection of rational-coordinate boxes and rational theta strictly inside the required pole domains: each point and its witness theta can be approximated by these without losing the strict upper error. Thus the almost-sure bounds are simultaneous, not only pointwise.

## 5. Lower bounds by independent trial descendants

Fix a strict feasible triple x=(a,b,d) with all three positive, a<1. Set s=(1-a)t and consider each of the J(s) distinct particles at time s. Its first event after s is direct in (s,s+1] with probability q_0=(1-e^-2)/2. This creates a fresh owner. Its age at t is in [at-1,at]. Conditional on the start history, the future descendant particle processes for these J(s) initial particles are independent; requiring first-event direct ensures different trials produce distinct owners. In particular shared *old* owners do not merge any successful new families.

For any fixed small neighborhood of x, choose eta in (3) small enough to fit its degree interval and to make |theta_*|eta arbitrarily small. Then each trial has success probability at least exp[-(I_a(b,d)+epsilon)t], uniformly for its random activation time (the factor q_0 is absorbed). On the good event J(s)>=exp((1-epsilon')s), the conditional expected number of successes is at least exp[(E(x)-epsilon-epsilon'(1-a))t]. The good event's complement has probability <=exp(-epsilon' s), from the exact Yule law. Since E(x)>0 we can choose errors so the exponent remains positive. Conditional binomial Chernoff (or coupling independent Bernoulli trials with the uniform lower success probability) gives a double-exponentially small probability of fewer than exp[(E(x)-2epsilon-epsilon'(1-a))t] successes. This proves exponentially summable lower failure probabilities, with arbitrarily small error in the count exponent.

For time interpolation we may additionally require that the successful owner's l=floor(d t^2) particles have no clonal birth or death over the next interval of length delta_t<=t^-3 times a fixed constant. By the Markov property the extra probability is exp(-2l delta_t)=1-o(1). The event depends only on the same descendant process, so independence of the trials is retained. The successful owner then has the same two degrees throughout the interval, and its normalized triple changes only by o(1).

## 6. All-time interpolation and simultaneous local exponents

For integer n use the n^3 equal grid intervals covering [n,n+1]. All estimates (4) and (3) with fixed strict gaps hold uniformly for terminal times on this grid; their union still has summable error probabilities. For each strict feasible point, choose the lower success events to persist until the next grid point as in Section 5. This proves the lower count bound in any slightly larger neighborhood at *all* times in [n,n+1].

For the upper bounds, the prior running-Z estimate ensures, almost surely for all large n, that every owner throughout [n,n+1] has Z<=M n^2 for some deterministic M. In a grid interval stop an owner's clonal event process at the cap, so its intensity is at most 2M n^2; its duration is at most n^-3. Conditional on the starting history (or on activation if it is a new owner) its number of stopped events has the standard bounded-intensity Poisson Chernoff upper bound
\[
P(\#\text{events}\ge r)\le (e\mu/r)^r,\quad \mu=2M/n,\quad r\ge\mu.
\]
For clarity, this follows by applying the exponential counting-process supermartingale, or the differential inequality for E exp(lambda count) with compensator bounded by mu; independence of the intensity is not needed. For r=ceil(epsilon n^2) the bound is exp(-Omega(n^2 log n)). The union over all owners existing at the beginning of each interval costs at most n^3 E V(n+1)=O(n^3 e^n); owners activated within an interval have the same conditional estimate by the strong Markov property and their expected number is bounded by the activation compensator. The union bound is summable. On the eventual cap event stopping never intervenes. Hence for every fixed epsilon>0 all owners have at most epsilon n^2 clonal events per grid interval, eventually almost surely. Countably many epsilons give uniform o(n^2) changes. Each owner persists after activation, so map it injectively to the same owner at the *right* grid endpoint, even if it was activated during that interval. Both normalized degree coordinates and the normalized age change by o(1), uniformly over owners, by the event bound and eventual boundedness. Thus the upper count estimates in slightly enlarged neighborhoods at grid endpoints control the all-time counts.

Take a countable dense family of strict feasible points in the positive interior, with countably many rational neighborhoods and errors. The previous lower argument holds on one probability-one event for this family. By the density and rate-continuity approximations of Section 3, for each x in S and each neighborhood we may choose a strict point inside it whose rate is arbitrarily close to E(x). Indeed for positive b,d continuity and scaling give this even on the boundary; for d=0 and b>0 use the proved continuity, for b=d=0 use the ray b=ad/3, and for endpoint ages vary a inward. Rational strict triples approximate these points by continuity. The lower limit of the logarithmic count exponent as the radius decreases is therefore at least E(x). The upper estimates of Section 4 with the countable rational boxes yield the reverse bound. For a=0,1 use the total-count and early-activation bounds described there. The same argument excludes every point outside S eventually in a sufficiently small neighborhood. Compactness, finite covers, and the dense lower points establish Hausdorff convergence: for each radius choose a finite net from the strict feasible set and require at least one persistent witness near each point, while the finitely covered forbidden compact region is eventually empty.

In the actual tree, V(t) visits every integer and the verified clock law gives tau_N/log N ->1 a.s. Thus the two degree-coordinate rescalings and the denominator of the log counts change by 1+o(1). For the activation index M_v=V(sigma_v), the same clock law implies log V(s)-s=o(s) for s->infinity, uniformly in the following elementary sense: for every epsilon, for s beyond a fixed random bound the absolute difference is at most epsilon s; for bounded s the difference is bounded on the compact time interval by nonexplosion. Consequently
\[
\sup_{0\le s\le\tau_N}\frac{|\log V(s)-s|}{\log N}\longrightarrow0.
\]
This proves the claimed uniform equivalence of the age coordinate to log(N/M_v)/log N. The Hausdorff and local-count limit statements transfer by inclusions of slightly enlarged or reduced fixed neighborhoods. This completes Theorems 1 and 2.

## 7. Exact optimization of the projected boundary

For b,d>0 write
\[
F(a;b,d)=a+I_a(b,d)
=a+\sup_{x<\pi^2}\left\{\frac{b}{a^2}x+\frac d a H(x)\right\}.
\]
Let q=-H'>0, q'>0. The inner maximizer x(a) is uniquely given by q(x(a))=b/(ad). Differentiate the cotangent/hyperbolic formulas (and extend continuously at zero):
\[
D=H+2xq=
\begin{cases}x/\sin^2\sqrt{x}&x>0,\\1&x=0,\\(-x)/\sinh^2\sqrt{-x}&x<0.\end{cases}
\]
In particular D>0, D'/D=(1-H)/x>0 for nonzero x because H decreases through 1 at x=0, and the limiting logarithmic derivative at zero is 1/3. D tends to zero at -infinity and to infinity at pi^2. The envelope derivative, justified by the smooth unique optimizer, is
\[
\partial_a F=1-\frac d{a^2}[H(x(a))+2x(a)q(x(a))]
=1-\frac{dD(x(a))}{a^2}.
\]
Since x(a) decreases strictly with a, the subtracted term decreases strictly from infinity to zero. Thus F has a unique global minimum over a>0, with d=a^2/D and b=a^3 q/D there. The age constraint a<=1 is automatic whenever this minimum is <=1 (I>=0). At the frontier F=1, substitution yields
\[
1=a\left(1+\frac{H+xq}{D}\right)=a\frac{3D+H}{2D}.
\]
The denominator is positive: H+xq>=1 by comparing the optimized expression with x=0. This proves the parameterization in Theorem 3. The ratio b/d^(3/2)=q sqrt(D) increases strictly from zero to infinity; hence it selects exactly one x for every positive-coordinate ratio. Scaling (a,b,d)->(lambda a,lambda^3 b,lambda^2 d) multiplies F by lambda, so every ray of this anisotropic scaling has the stated unique boundary and feasible segment. The axis d=0 follows by minimizing a+pi^2 b/a^2, with minimum 3(pi^2 b/4)^(1/3); the axis b=0,d>0 is excluded.

For the monotonicity of the curve, set R(x)=q sqrt(D)>0, R'>0, so b=R d^(3/2). At its smooth unique age optimizer, J(b,d)=min_a F has derivatives J_b=x/a^2, J_d=H/a. Differentiating J=1 along the curve yields
\[
0=\frac{x}{a^2} R' d^{3/2}
+\frac{H+(3/2)xq}{a}\,d',\qquad H+(3/2)xq=(3D+H)/4>0.
\]
Thus sign(d')=-sign(x). The same substitution in b'=R'd^(3/2)+(3/2)R sqrt(d)d' gives sign(b')=sign(H). As H changes sign exactly at pi^2/4, this proves all monotonicity claims, including the two endpoints at any fixed positive d<1/4. The evaluations H(0)=1,q(0)=1/3,D(0)=1 and H(pi^2/4)=0,q(pi^2/4)=1/2,D(pi^2/4)=pi^2/4 give the exact maxima and ages. The endpoint at -infinity follows from H~sqrt(-x), q~1/(2sqrt(-x)), D->0 exponentially in sqrt(-x), giving b,d->0. As x->pi^2-, D->infinity, H/D->0, q/D->1/(2pi^2), giving the other endpoint. This proves Theorem 3.

Alternatively, (2) already forces the age and maximum coordinates by optimizing a^2(1-a) and a(1-a). Equality in the first bound at the unique maximizing age a=2/3 forces theta=pi^2/(4a^2) to be the optimizer, so b=da/2. Equality in the second at a=1/2 forces theta=0 to be the optimizer, so b=da/3. Compact Hausdorff convergence and uniqueness then force every sequence of maximizing owners to have the listed other coordinate and age. Different limiting ages imply eventual disjointness of ordinary- and leafdegree-maximizer sets.

## 8. Scope and attribution

Agent 62's verified theorem gives sharp marginal maxima and the original fixed/moving normality resolution; Agents 101 and 114 supply the finite-age PGF and the latter's uniform small-leafdegree extrema. The new ingredient is the exact scaled joint log-mgf at leafdegree of order t^2, its sign-complete exponential tilting lower bound, and the age optimization plus all-time local-count/Hausdorff argument. It describes actual dependent finite trees, not iid samples from stationary fractions, and does not claim an exact-lattice local limit or a second-order fluctuation law for the maxima. The proof is analytic; numerical evaluations, if supplied separately, are illustrations only. Independent review requested. This is not a second count of the original D.3.1 conjecture.

