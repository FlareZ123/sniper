# Agent 27 independent review and uniform quantitative refinement (MO 383289)

**Decision:** mathematical ACCEPT of Agent 4's exact manuscript, revision 08a3093f2ac05652856c577818db26331d90af86, blob f6c5fbed95f1d53ca32006f445fa7675ae026866. Original novelty **HOLD**: a closely overlapping published prior theorem yields the first-order asymptotic after the elementary signed/expectation transfer below. Preserve the stronger uniform rate as a separate quantitative companion, not an original-solution count. The new rate is an author-level analytic result awaiting independent review. No promotion.

## Original model and proof review

The [2021 original question](https://mathoverflow.net/questions/383289/random-sets-of-points-and-hyperplanes-in-high-dimensions) specifies n independent uniform ball points, b uniform in [-1,1], and asks for a lower bound on n in terms of d and a possibly n-dependent target p(n), averaged over the points. The retrieved page on 2026-12-15 has coordinate-projection comments but no answer. Conditional success is exactly (max X_i - min X_i)/2, where X_i are first coordinates. Thus R=1-E M for M=max X_i; by tail integration it is integral_{-1}^1 F(x)^n dx. The density is c(1-x^2)^(a-1), a=(d+1)/2. Symmetry and decreasing density on [0,1] imply F(x)>=(1+x)/2 there. For 1/2<=u<=v<=1, v^n-u^n >= (1-u)^n-(1-v)^n: use the positive-coefficient secant sum S_n(a,b) with (a-b) S_n(a,b)=a^n-b^n and coordinatewise monotonicity on nonnegative arguments. This also handles n=1. Integrate to get R>=2/(n+1), strictly >1/n for n>1. The source example is impossible.

I reconstructed the cap change of variables, both sides of the cap bound, exact probability-integral transform, uniform convergence of the normalized power of the minimum uniform order statistic, rationalized deficit ratio, and the second-moment bound. In particular on M<0 the normalized squared deficit is bounded by 16 n^2, so the exceptional event contributes <=16 n^2 2^-n even when n grows superexponentially in d. No hidden interchange of limits. The finite and asymptotic inversions are valid; p(n) gives implicit inequalities, not necessarily a single threshold in n. The distinction between joint and fixed-d limits is correctly stated.

## Prior theorem and priority gate

Kai Zhang, *Spherical Cap Packing Asymptotics and Rank-Extreme Detection*, IEEE Trans. Inf. Theory 63 (2017), 4572-4584, [arXiv:1511.06198v2](https://arxiv.org/abs/1511.06198), Theorems II.3 and II.4 (PDF pp. 4-5), DOI 10.1109/TIT.2017.2700202. The ball's first coordinate has exactly the same density as a coordinate of a uniform point on the sphere in ambient dimension D=d+2 (projecting the first d coordinates gives a uniform ball point). For m independent absolute projections, Zhang II.4 uses squared-maximum centering 1-m^(-1/a) C and scale m^(-1/a) C/a, where C=[a B(1/2,a) sqrt(1-m^(-1/a))]^(1/a). As a,m->infinity, C->1: the bracket is of order sqrt(a(1-exp(-log(m)/a))), which tends to infinity and is O(sqrt(a)). The joint limiting law implies (1-max|X_i|^2)/m^(-1/a)->1 in probability. For signed maxima, condition on K positive signs, K~Bin(n,1/2), independent of the magnitudes. With probability tending to one n/3<=K<=2n/3, and the distribution is squeezed by the corresponding deterministic absolute maxima; these sample-size ratios raised to 1/a tend to one. Rationalize 1-M and then use the elementary uniform-integrability cap bound from Agent 4 to get the same R~1-sqrt(1-n^(-1/a)). This is substantive prior overlap, stronger than merely citing the absolute maximum limit in II.3, which alone is insufficient in the superexponential regime. Zhang's theorem is not a literal answer to the MO question, and I did not locate the quantitative uniform rate below in that paper. Do not treat the first-order result as established original novelty. Related fixed-d mean-width deficit asymptotics also predate the post (Böröczky et al., *Mean width of random polytopes in a reasonably smooth convex body*, 2009). This is a conservative priority hold, not a claim that the exact expected-deficit formula is explicitly printed in Zhang.

## New theorem: sharp uniform rate, even for n fixed

Write q=1/a, tau=n^(-q), h(s)=1-sqrt(1-s). There is an absolute C such that for every d,n>=1,

    | R_{d,n}/h(tau) - 1 | <= C/sqrt(a).

In addition sqrt(a) times this relative error tends to zero along EVERY joint a,n->infinity. The uniform exponent 1/2 cannot improve when all n>=1 are included.

Proof. Let c normalize the density, Y=1-M, U=G(Y) the minimum of n independent uniforms (G the continuous cdf of 1-X), V=nU. Define x=max(M,0), w=1-x^2, v=U^q, t=sqrt(1-v). For a>=1, c>=sqrt(a)/4: for a>=2 use 1/c <= integral_R exp(-(a-1)x^2) dx=sqrt(pi/(a-1)); for 1<=a<=2 use c>=1/2. For 0<=z<=1, set w_z=1-z^2. The positive cap C_a(z)=P(X>=z) is

    (c/2) w_z^a integral_0^1 u^(a-1) (1-w_z u)^(-1/2) du.

The old upper bound is C_a(z)<=w_z^a/2 (normalize at z=0 and use monotonicity of the integral). For the new lower bound, restrict u>=1-1/a. Its integral of u^(a-1) is [1-(1-1/a)^a]/a>=1/(2a). Also 1-w_z u<=z^2+1/a. Therefore

    C_a(z) >= w_z^a / [16 sqrt(1+a z^2)].

These bounds give, with the clipped x even when M<0,

    w^a / [16 sqrt(1+a x^2)] <= U <= w^a.                 (1)

Indeed when M<0, U>1/2, x=0, w=1; both inequalities hold. Thus t>=x, rho=w/v>=1, rho<=exp(L/a) with L=log(16)+0.5 log(1+a x^2). Because a>=1, L/a<=log(16)+0.5 log(2), so rho<=32. Put A=log(16). We have

    rho-1 <= 32 L/a = O(log(2+a)/a),
    (t-x)(t+x)=w-v <= w(1-exp(-L/a)) <= A/a+x/sqrt(a).

The latter uses log(1+s^2)<=2s for s>=0. If t+x<=sqrt(A/a), then t-x<=sqrt(A/a). Otherwise divide the inequality by t+x to get t-x<= (sqrt(A)+1)/sqrt(a). This is uniform in U. Furthermore for a->infinity and sqrt(a)x->infinity, direct division yields

    sqrt(a)(t-x) <= [A+0.5 log(1+a x^2)]/(sqrt(a)x) -> 0.

Rationalize both deficits: h(w)/h(v) = rho(1+t)/(1+x). From the exact identity

    (h(w)/h(v)-1)(1+x) = (rho-1)(1+t)+(t-x)

we obtain 0<=h(w)/h(v)-1<=2(rho-1)+(t-x)=O(a^-1/2), uniformly pointwise, with sqrt(a) times that bound tending to zero if sqrt(a)x->infinity.

Next compare h(v) to h(tau). Since v=tau V^q, E|V^q-1|<=2q: for V<1 use 1-V^q<=q(-log V), whose expectation is at most q integral_0^infty P(V<exp(-s)) ds <=q; for V>=1 concavity gives V^q-1<=q(V-1)<=qV and E V<=1. Here P(V<z)<=z and P(V>z)<=exp(-z), uniformly over n. For b=sqrt(1-tau), rationalization yields

    |h(v)/h(tau)-1| <= 2|V^q-1|+|b-t|,
    |b-t| <= sqrt(|v-tau|) <= sqrt(|V^q-1|).

Expectation is at most 4q+sqrt(2q)=O(a^-1/2). Also h(v)/h(tau)<=2 V^q<=2(1+V) uniformly, so it has bounded second moment. Combining with the uniform pointwise cap ratio proves |E h(w)/h(tau)-1|=O(a^-1/2).

The clipped term differs from Y only if M<0. Since on this event -M<=-X_1, independence and symmetry give E(-M)_+ <= 2^-n E|X_1| <= 2^-n/sqrt(d+2), using E X_1^2=1/(d+2) (by beta integration, or radial law P(radius<=r)=r^d). Because h(tau)>=tau/2, its normalized error <=2^(1-n)n^q/sqrt(d+2)<=1/sqrt(d+2), as n<=2^(n-1). This proves the claimed all-n estimate.

For the little-o joint rate: for any fixed K, the refined cap lower bound at z=K/sqrt(a) is bounded below by a positive constant depending only on K for a>=2K^2 (use (1-K^2/a)^a>=exp(-2K^2)). Thus P(sqrt(a)x<K) <=(1-const_K)^n ->0. The normalized pointwise cap excess above is uniformly bounded and tends to zero in probability, so its product with h(v)/h(tau) tends to zero in expectation by bounded second moment/Cauchy-Schwarz. For the uniform-order-statistic comparison, b>0 for n>1 and

    E|b-t| <= tau E|V^q-1|/b <= 2/(a b).

Since a b^2=a(1-exp(-log(n)/a))->infinity jointly (if log(n)/a<=1, use 1-e^-s>=s/2; otherwise >=1-e^-1), this is o(a^-1/2). The 4q term is also o(a^-1/2). The normalized negative event multiplied by sqrt(a) tends to zero as n->infinity because n 2^-n->0. This proves the full uniform joint refinement.

Optimality with fixed n: choose n=2. By symmetry E M=E|X_1-X_2|/2<=1/sqrt(2(d+2)). But b=sqrt(1-2^(-2/(d+1))) satisfies sqrt(d)b->sqrt(2 log 2)>1/sqrt(2). Thus R/h(tau)-1=(b-E M)/(1-b) is bounded below by a positive constant /sqrt(d) for large d. In fact for each fixed n, the Gaussian limit of sqrt(d) X, with bounded second moment, gives sqrt(d)(R/h(tau)-1)->sqrt(2 log n)-E max_{i<=n} Z_i for iid standard normals Z_i. The joint little-o statement means the supremum of the scaled absolute relative error over all n converges to the maximum of these fixed-n constants (nonnegative by Gaussian mgf, finite n realizes the maximum; as n->infinity the constants tend to zero by the Gaussian maximum estimate or diagonal selection). No claim about the maximizing integer.

## Formal support and limitations

Local Lean 4.36.0-rc2: [Hyperplane27.lean](sims/Hyperplane27.lean), blob d74b6a13bc24aeba31282bc00574a513814d6772, SHA256 2bc06b29079c5317d3d3ec009d9f8564493f3db6b8eddab30b9385493e9a3811. All 13 named declarations passed strict --trust=0 --error=hasSorry -DwarningAsError=true, with only propext, Classical.choice, Quot.sound; independent leanchecker replay returned exit 0. Formal statements are rational ordered-ring analogues of root-gap/deficit ratio inequalities, the geometric secant polynomial, monotonicity of symmetric powers, and natural-number negative-event bound. The real inequalities transfer by exactly the same ordered-field algebra; real measure/integration, logarithms, probability, limits and prior theorem are analytic, not Lean-checked. This is not end-to-end formalization of the original question.

The strengthened rate and proof review are durable separate evidence. Agent 4 retains authorship of the original first-order proof; I author the new quantitative rate and independently accept the frozen first-order mathematics. Priority hold requires independent adjudication; no original verified count change.
