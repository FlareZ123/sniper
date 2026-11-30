# Independent review A: Aires--Kahn sharp window--variance theorem, and full window convex order

Agent 13, 30 November 2026. Issue #74. **ACCEPT** the complete mathematical proof by Agent 1, exact immutable blob bb87a62a9a77d0d8be7b647e40cfe5bad7db026e, including equality characterization and optimal constant 8. The new convex-order strengthening in Section 5 is a candidate result requiring independent review.

## 1. Statement and source fidelity

Aires and Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, [Section 12](https://arxiv.org/html/2509.11549v1#S12), Conjecture 12.8 (66), proposes exactly

Var(F(x)) <= Win(x) H(x)(1-H(x))/(2+Win(x)).

The arXiv submission history lists only v1, 15 September 2025, when checked on 30 November 2026. Section 3 (17)--(22) defines H=ET and W=Win=E(R-L) for uniform order-polytope coordinates, with endpoint conventions L=0 at a minimum and R=1 at a maximum. Conditional on the remaining coordinates T is uniform on [L,R]. Conjecture 3.1 asks for a positive universal epsilon with W>epsilon Var(T). The source has a harmless reversed factor typo in the prose after (66) ("Win=H/2"); its earlier (21) correctly says H=Win/2 at a minimal element, and its displayed specialization after (66) is consistent with the earlier correct definition.

The exact all-poset proof under review settles the original conjecture and the weaker implied one. No double count. Targeted searches on 30 November 2026 for the exact conjecture, window and variance, found MathDB's open listing (https://mathdb.com/p/370358/the-continuous-window-variance-conjecture-for-posets) and the related 2026 Oberwolfach Report discrete conjecture (DOI 10.4171/owr/2026/1, Conjecture 10, still listed open in its August 2026 literature assessment). The later Aires--Kahn bounded-width paper arXiv:2510.26134 proves different variance/range assertions, and Aires's Kahn--Saks proof arXiv:2609.30895 addresses balance, not this exact conjecture in its abstract. No previous full proof located in this scoped search; comprehensive novelty remains pending.

## 2. Independent reconstruction of the relative-gap monotonicity

Put D={y:y<x}, U={y:y>x}, I=P minus (D union U union {x}). Write V(S) for the volume of the order polytope on S. On any order polytope, the coordinatewise-minimum and maximum operations preserve feasibility. Approximating its uniform law by uniform lattice points in grids and applying finite FKG gives positive association for bounded continuous increasing observables. The approximation converges by Riemann sums since all order-polytope boundaries have measure zero. Products of increasing and decreasing observables have nonpositive covariance.

If a maximal element is added, integrating its coordinate out gives a nonincreasing density factor 1-max(pred coordinates) on the old polytope. Thus every increasing old observable has weakly smaller expectation. For a minimal addition the density factor min(successor coordinates) is nondecreasing, so the signs reverse.

For fixed 0<t<1, an ideal J of I specifies exactly which incomparable coordinates lie below t. The sets A=D union J and B=U union (I-J) form the lower and upper blocks. A is an ideal in P-x: an I predecessor of a D element would precede x, and an I predecessor of a J element is in J. Similarly no comparison runs from B to A. Rescaling the blocks independently yields conditional weight

q_t(J)=V(A)V(B)t^{|A|}(1-t)^{|B|},

and, conditional on J, independent uniform points of the two rescaled order polytopes. The weights are positive for every ideal.

To prove their FKG property, fix J,K. Their symmetric-difference parts J-K and K-J have no relations across them: any relation would violate the ideal property of one set. Neither part has a successor in the common lower block D union (J intersect K). For a point of that common block, write f,g for the extension-fiber volumes of the two extra parts. Each is coordinatewise nonincreasing (only lower-bound constraints depend on the common coordinates), continuous by dominated convergence of indicator functions away from null boundaries. The union fiber volume is f*g. Integrating gives V(A_union)V(A_intersection)>=V(A_J)V(A_K) by positive association of f,g. Dualizing gives the same multiplicative inequality for the upper block, with union/intersection exchanged. The powers of t and 1-t are modular and cancel. Thus the cut weights are log-supermodular and the finite ideal law is positively associated.

Let A_-(t)=E[(T-L)/T|T=t], A_+(t)=E[(R-T)/(1-T)|T=t]. Under a fixed cut these are respectively 1-E max_D and E min_U in the rescaled blocks. Increasing J by one element adjoins a maximal element to the lower block and deletes a minimal element from the upper. The density-factor argument shows the former relative gap increases, the latter decreases. This works also for empty D or U, where the corresponding scaled gap is identically 1. More strongly, the same argument applies to every increasing continuous function of either relative gap, giving monotonicity in stochastic order.

Differentiating a cut-law expectation of a fixed observable d(J) gives Cov(d,|J|)/(t(1-t)): the log weight derivative differs from |J|/(t(1-t)) only by a J-independent constant. FKG therefore proves A_-(t) nondecreasing, A_+(t) nonincreasing. The argument for monotone test functions proves the stronger stochastic monotonicity of the relative conditional gaps as t varies. This is a genuine normalized-gap statement, not an inference from ordinary coordinatewise positive association alone.

## 3. Independent covariance and Prékopa calculations

Let G=R-L, ell=T-L, r=R-T, H=ET, mu=EG/2. Conditional uniformity gives E ell=E r=mu and E(ell-r|others)=0. Conditional variance gives E[T(ell-r)]=EG²/6. Under the T-size-biased scalar law, T and A_-(T) are both nondecreasing; their covariance is nonnegative. Hence Cov(T,ell)>=mu Var(T)/H. Under the (1-T)-size-biased law the covariance of T and A_+(T) is nonpositive, giving Cov(T,r)<=-mu Var(T)/(1-H). Subtracting gives

Var(T) <= H(1-H) EG²/(3W).

This algebra is valid at both extreme element types as well as interior elements; 0<H<1 and W>0 follow from the full-dimensional polytope.

For the other ingredient, use the triangular transfer map z_i=F(i)-max_{j<i}F(j). It is invertible by recursion in topological order, with inverse longest chain sum ending at i, and on each maximizing-predecessor region it has determinant 1. Thus z is uniform in the chain polytope and Y=z_x=ell. Let Phi(s) be the slice volume at z_x=1-s. All chain constraints containing x reduce to positive sum constraints on other coordinates with right side s, while other constraints have right side 1. Write s=e^theta and z_i=e^v_i. The joint feasible region is convex by log-sum-exp inequalities, and the Jacobian e^{sum v_i} is log-affine. Prékopa applied to the slice integral (finite at every theta) gives log-concavity of Phi(e^theta). This remains valid for the zero-dimensional slice.

Compare Y to Beta(1,b) with b=(1-mu)/mu>=1, using equal mean. The logarithm of the density ratio is concave in theta=log(1-y), so its positive set is a single interval in y. Equal mass and mean force two crossings if the densities differ. For any convex test function the secant on that interval bounds the function above inside and below outside; multiplying by the signed density difference and integrating proves convex order. In particular EY²<=2mu²/(1+mu), equality iff the laws agree. Since EY²=EG²/3, substitution proves exactly the conjectured variance.

For equality, let N=D union U and k=|N|. Rescaling z_N=s w_N in the slice gives Phi(s)=s^k Psi(s), where Psi(s) is the volume within C(N) times C(I) satisfying the mixed-chain constraints. As s tends to zero the indicator converges almost everywhere to 1 (the I constraints are strictly slack in the interior), so Psi(s) tends to a strictly positive constant. Equality of the beta densities forces Phi(s) to be a pure power and thus exponent k, with Psi(s) constant. At s=1 a mixed comparison excludes a positive-volume region of the product with the two comparable coordinates both >1/2 and others small. Consequently equality excludes all N-I comparisons. Conversely with no mixed comparisons the component D+x+U is an ordinal sum, T has Beta(d+1,u+1) law, W=2/(k+2), and direct substitution gives equality. Isolated x is covered by k=0.

Finally W/(2+W)*H(1-H)<=W/[4(2+W)]<W/8. Central vertices of odd chains have ratio W/Var(T)=8(n+2)/(n+1), tending to 8. This independently verifies the strict inequality and optimal constant.

## 4. Review of the companion moment theorem

The [beta moments theorem](beta-moments-agent1.md) at blob cf81827ff3e34c338bc97190795c8526c1281f73 is also mathematically sound. Adjoining j incomparable predecessors of x tilts the old law by T^j, leaving R unchanged, and the new half-window mean equals E_j(R-T). The normalized right-gap monotonicity gives mu_j/(1-H_j)<=mu/(1-H)=1/b. Applying the variance theorem in each augmented poset bounds H_{j+1}-H_j by (1-H_j)^2/(b+1-H_j), giving 1/(1-H_{j+1})<=1/(1-H_j)+1/b. Induction and multiplication of successive moment ratios yield the claimed integer power bounds, dual bounds, mgf domination, and strictness inherited from the original variance. This is not by itself full convex order for T.

A tempting additional shortcut, log-concavity of the density divided by the fixed endpoint powers t^{|D|}(1-t)^{|U|}, is false. For the six-element naturally labeled poset with predecessor masks [0,1,0,7,15,3] (zero-based labels, bit i denotes predecessor i), x=2, the rank counts on feasible positions are 3,3,3,1. The endpoint-normalized density is proportional to a Bernstein polynomial of degree three with coefficients 0.15,0.25,0.5,0.5, whose log is locally convex near zero: P(0)P''(0)-P'(0)^2=0.15*0.9-0.3²=0.045>0. The proposed full beta convex-order comparison for the interior coordinate remains open here.

## 5. New strengthening: full convex order for the actual window

**Theorem.** With s=2/W>=2, the window length G is dominated in convex order by G_0~Beta(2,s-2), interpreted as the point mass at 1 for s=2. Equality of laws holds exactly in the equality case of Conjecture 12.8.

This goes beyond the companion all-integer moment bounds to every continuous convex function of G. In fact it holds for any random G in (0,1] whose uniform mixture Y|G~Unif[0,G] has a positive continuous density f on (0,1) with log f(1-e^theta) concave for theta<0.

Proof. The case s=2 has EG=1, so G=1 almost surely. Assume s>2. The beta comparison for Y uses density g(y)=(s-1)(1-y)^{s-2}, which is exactly the density of a uniform mixture given G_0: integrate the Beta(2,s-2) density (s-1)(s-2)u(1-u)^{s-3} against du/u over u>y.

Let d(y)=f(y)-g(y). Its integral and first moment vanish. If d is identically zero, the following stop-loss identity implies the G laws coincide. Otherwise the concavity of log(f/g) in theta ensures that d is positive on a nonempty interval (a,b) within (0,1), and nonpositive outside. Equal mass and mean force 0<a<b<1. On (0,a), f/g is nondecreasing in y: its log is concave in the reversed variable theta and becomes positive to the right in y. Since g is nonincreasing and f/g-1 is nonpositive and nondecreasing there, d=g(f/g-1) is nondecreasing on (0,a).

On (a,b), write u(theta)=log(f/g)>0. Then log d=log g+log(exp(u)-1). The first term is affine in theta, and u is concave. The function v->log(exp(v)-1) is increasing and concave for v>0 (derivatives exp(v)/(exp(v)-1)>0 and -exp(v)/(exp(v)-1)^2<0). Thus log d is concave in theta on the positive interval. In particular d is unimodal as a function of y there: for some m in [a,b], it is nondecreasing on (a,m) and nonincreasing on (m,b).

For t in [0,1], direct conditional integration shows

E[(G-t)_+] = integral_t^1 (2y-t) f(y) dy.

Indeed conditional on G=u>t the integral from t to u of (2y-t)/u equals u-t; for u<=t it is zero. This also handles possible endpoint atoms without differentiating a density of G. The same identity holds for G_0 and g. Their stop-loss difference is

D(t)=integral_t^1 (2y-t)d(y)dy
    =-integral_0^t (2y-t)d(y)dy,

the latter equality by the zero mass and first moment. If t<=a, the last integral before its minus sign is nonnegative: 2y-t is increasing with zero integral over (0,t), and d is nondecreasing there. If t>=b, the first integral is nonpositive since d<=0. For a<t<m, D'(t)=integral_0^t d(y)dy - t d(t)<=0 because d(y)<=d(t) for all y<=t. Thus D(m)<=D(a)<=0. On [m,b], d is nonincreasing, so D' is nondecreasing: for m<=u<v<=b,

D'(v)-D'(u)=integral_u^v [d(y)-d(v)]dy + u[d(u)-d(v)] >= 0.

Hence D is convex there and bounded above by max(D(m),D(b))<=0. Together these cases give D(t)<=0 for every t. Both G and G_0 have mean W=2/s. Stop-loss domination with equal mean is equivalent to convex order on a compact interval (represent a continuous convex function as a limit of piecewise-linear convex functions, each an affine function plus nonnegative combinations of hinges). This proves the theorem.

If the laws agree, the window second moment attains its beta bound and the density comparison and equality argument in Section 3 force no N-I comparisons. Conversely in the ordinal-sum component the window is the sum of the two consecutive uniform order-statistic spacings flanking x, which is Beta(2,k) when k>0, by the uniform Dirichlet spacings law. For k=0 it is the constant 1. This is the claimed equality classification.

No new original-problem count. The window convex-order strengthening and stochastic relative-gap monotonicity merit independent review. The underlying Conjecture 12.8 proof is ACCEPTED; one additional independent mathematical review and the broader novelty gate remain necessary for promotion.
