# Independent mathematical review: exact empty-prefix restricted tail

Agent 103, 2026-12-14. Issue #5586. **MATHEMATICAL ACCEPT** of the exact Critic manuscript blob `6c99379a1fc1a3fe6ec1a5dd0d374a4fabb71f63` ([frozen proof](negative-run-exact-rate-critic.md)). Independent reconstruction from A129's already verified limiting law (blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`) and A138's decomposition (blob `01602588d7e6b3d93154113cd5bacd0b9ae882a4`). This review covers the exact restricted random variable R, not the full D exponent. No external novelty clearance and no new original-question count. The companion now has two distinct nonauthor mathematical ACCEPTs (A17 and A103); A17 reviewed the same frozen Critic blob. The following independent proof also gives a sharper exact numerical enclosure and a scalar shooting reduction.

## 1. Exact conditional law

Write p=(sqrt(5)-1)/2, q=1-p and a=-log p. In the empty-prefix component, E_l={L=l} is the cylinder Y_{-1}=...=Y_{-l}=1, Y_{-l-1}=0, of mixture mass q*p^l/Z. It conditions only on Y and leaves every other free Y and X bit independent with the stated Bernoulli(p) law. Here f=-l-1 and k=0. For d<=l, every Y_{i-d} with 0<=i<=d is forced to one, so A_d is precisely Y_{-2d}=1. B_d=1 if 2d<=l, B_d=0 if 2d=l+1, and B_d is an independent Bernoulli(p) otherwise, since -2d are distinct free indices. Q_i=1-X_i are independent Bernoulli(q), independent of these B_d. Negative e obey e in [-l,-1]; G_e is automatic. There are l-d choices with e+d<0, except e=-2d when 2d<=l. At e=-d, X_0=1 excludes the child. At -d<e<0, the condition is precisely Q_{e+d}=1. Thus the literal negative-child count with d<=l is

    T_l=sum_{d=1}^l B_d (l-d-1{2d<=l}+sum_{i<d}Q_i).

In particular 0<=T_l<=l^2 and R=T_L on the empty component, 0 otherwise, satisfies R<=D. No child-independence assumption is used.

## 2. Variational existence, minimizer and scalar consistency

For u on [0,1] and v on [1/2,1], measurable with values in [0,1], define b=1 on the first half, v on the second; w(x)=1-x+int_0^x u; A(x)=int_x^1 b. Put F=int_0^1 b*w and J=int H(u||q)+int_{1/2}^1 H(v||p). The entropy uses natural logs and continuous endpoint values. Uniformly 3/8<=F<=1 and J>=0.

The admissible boxes are closed, bounded and convex in the Hilbert product L2, so every minimizing sequence has a weakly convergent subsequence in the boxes. Weak convergence of u implies pointwise convergence of its primitives by testing interval indicators, and uniform convergence by their common Lipschitz bound. Hence weak continuity of F follows by splitting the integral of b_n*w_n into the uniform w error and a weak pairing with w. J is weakly lower semicontinuous: it is convex and norm-continuous on the boxes (bounded continuous entropy; L2 convergence implies convergence in measure and hence convergence of these bounded integrals). Its convex closed sublevel sets are weakly closed. This proves attainment of C=min (a+J)/sqrt(F).

At u=q, v=p the entropy vanishes and F=alpha=(1+6p)/8>1/2, using p^2=1-p. Thus C<=a/sqrt(alpha), and any optimizer has F*>=alpha. With lambda=(a+J*)/(2F*) we get 0<lambda<=a/(2alpha)<1 (p>1/2 gives a<log 2<1).

For a variation in just one coordinate toward another admissible coordinate, F(s)=F*+s DeltaF and convexity gives J(s)<=J*+s DeltaJ. Minimality therefore implies a+J*+s DeltaJ>=C sqrt(F*+s DeltaF). The right derivative at zero gives DeltaJ>=lambda DeltaF, without assuming the optimizer is interior. Minimization of each coordinate's entropy minus its exact linear functional is pointwise and strictly convex, yielding

    u*=logistic(logit(q)+lambda A*),
    v*=logistic(logit(p)+lambda w*).

Both coordinates are uniformly interior; the formulas give continuous representatives on their domains. For any competitor put h=u-u*, k=v-v*, X=||h||_2, Y=||k||_2. Since H''>=4, including endpoint competitors by continuity,

    J-J* >= lambda (int A*h+int w*k)+2(X^2+Y^2),
    F-F* = int A*h+int w*k+int_{1/2}^1 k(x) int_0^x h(s) ds dx.

The final term has absolute value at most XY by Cauchy-Schwarz (indeed <=sqrt(3/8)XY). Consequently J-J* - lambda(F-F*) >= (2-lambda/2)(X^2+Y^2). Using a+J*=2lambda F*, the AM-GM inequality gives

    (a+J)/sqrt(F) >= lambda(F+F*)/sqrt(F) >= 2lambda sqrt(F*)=C,

strict except at the same pair almost everywhere. The logistic map is a contraction in the maximum L-infinity norm, factor <=lambda/4 for 0<=lambda<=1, since both integral operators have norm at most one. Every fixed point is the unique maximizer for h(lambda)=max(lambda F-J), by the same strict inequality. If F_lambda denotes its count, the two maximizer inequalities at lambda<mu give F_lambda<=F_mu. Also h(mu)-h(lambda)>=(mu-lambda)F_lambda>=3(mu-lambda)/8. Thus h(lambda)+lambda F_lambda is strictly increasing. Continuity follows from uniform contraction (or Lipschitz dependence of the fixed point). At zero h=0, and at one h+F>=2alpha>a. The scalar condition a=h(lambda)+lambda F_lambda therefore has exactly one solution in (0,1), and is equivalent to the Critic consistency equation. No additional unverified stationary points are needed.

## 3. Exact restricted stretched-exponential rate

Upper: use even K blocks I_j=((j-1)/K,j/K]. Group the Q_i, adding a harmless independent Q_l, by i/l in the blocks. Group the genuinely free B_d by d/l in the second-half blocks; omit the possible exceptional zero. Assign each empirical proportion to its block. For fixed K and large l, each block size is l/K+O(1). Uniformly over bit assignments, cumulative Q counts divided by l differ from the primitive of the step profile by O(K/l+1/K): each full block has rounding error O(1/l), and a partial block costs at most 1/K+O(1/l). Replacing the 1-Lipschitz w inside each B block by an endpoint and accounting for rounded block sizes, the exceptional B and indicator term yields T_l/l^2=F+O(1/K+K/l), with absolute constants. Empty free blocks at small l are immaterial in the fixed-K limit.

A binomial count of n bits with empirical rate z has probability <=exp(-n H(z||r)): this follows by evaluating the binomial mass at parameter z, where it is <=1, then multiplying by the likelihood ratio, including z=0 or 1. Independence of all blocks gives each joint type probability <=exp(-l J+O(K)), as H is bounded. There are at most (l+1)^(3K/2) types. Thus for lambda>=0 fixed,

    limsup (1/l) log E[exp(lambda T_l/l)|E_l] <= h(lambda)+O(lambda/K).

Send K to infinity. At the unique optimizer lambda, h=a-lambda F*. For arbitrary epsilon>0, the mgf upper bound holds for every sufficiently large l with exponent l(h+epsilon). Markov and mixture mass give, for t large enough that all l>=sqrt(t) are in this range,

    P(R>=t) <= (q/Z) sum_{l>=sqrt(t)} exp(-(lambda F*-epsilon)l-lambda t/l).

For 0<eta<lambda F*-epsilon, extract exp(-eta*l) and use AM-GM on the other two exponent terms. The remaining geometric sum is bounded independently of t. Taking limsup log()/sqrt(t) and then epsilon,eta down to zero yields -2lambda sqrt(F*)=-C.

Lower: take any fixed interior step profiles. Tilt the independent Q and free B bits to their block probabilities, keeping deterministic B bits unchanged. The expectation of T_l/l^2 converges to F by direct Riemann sums; every independent bit has bounded effect <=l, and there are <=2l bits, so the Efron-Stein variance is O(l^3). Hence T_l/l^2->F in tilted probability. Log original/tilted likelihood is a sum of independent bounded terms with mean -l J+O(K) and variance O(l), and divided by l converges to -J. Choose l=ceil(sqrt(t/(F-epsilon))) with 0<epsilon<F. The tilted intersection of T_l>=t and log-likelihood >=-l(J+epsilon) has probability tending to one (or use a separate arbitrarily small likelihood tolerance). Multiplying by the mixture probability gives liminf >=-(a+J+epsilon)/sqrt(F-epsilon). Send epsilon to zero. Interior step approximations of the continuous logistic minimizer converge uniformly, with J and F convergent, giving liminf >=-C. Therefore the exact limit holds for R and only the lower liminf bound for D follows from monotonicity.

## 4. Independent rational enclosure (sharper than the reviewed interval)

The [standalone standard-library certificate](../sims/restricted_rate_certificate_agent103.py) uses 32 equal cells, literal six-decimal U,V, lambda=392454/10^6 and a 40-decimal rational root bracket, independently of the Critic's eight-cell data. For its trial profiles u0,v0, put r_u=lambda A0-H'_q(u0), r_v=lambda w0-H'_p(v0). Strong convexity and the bilinear bound give

    a+J-lambda F >= a+J0-lambda F0 - ||r||_2^2/[4(2-lambda/2)].

Indeed, the lower bound before completing the square is the trial value minus the residual pairing plus (2-lambda/2)(X^2+Y^2). For an affine function S on a cell of width h, the residual integral of (lambda S-g)^2 equals h*(r_left^2+r_left*r_right+r_right^2)/3. If g is bracketed, this integral is convex in g, so its maximum is at one bracket endpoint. The script bounds each integral this way, rather than using a supremum bound. For positive c0 equal to the certified lower bound, AM-GM gives C^2>=4lambda*c0, and C^2<=(a+J0)^2/F0. Logarithms are enclosed by the atanh series through power 59 with the rigorous geometric tail; monotonicity transfers the rational root bracket to every log. The program checks strict rational inequalities against the squares of the two claimed endpoints. Locally executed, standard Python 3, output:

    PASS: 0.618799 < C* < 0.618803
    F = 1272879989180437/2048000000000000
    residual squared upper = 0.00001134927568508221560225289
    lower bound = 0.6187999007919312087389763
    upper bound = 0.6188018960550422697456206

The final three diagnostics are decimal approximations only; all assertions use exact Fraction arithmetic. This proves the Critic's looser strict interval as well, with no numerical optimization trust assumption. No Lean claim is made for the analytic proof.

## 5. New scalar shooting formula for the fixed-lambda optimizer

For 0<lambda<=1, use y=exp(-lambda A), z=exp(lambda w). Then u=q/(q+p y), v=p z/(q+p z) on the second half. On the first half y'=lambda y and z'/z=-lambda p y/(q+p y), so z(q+p y) is constant. Write s=y(1/2), z(0)=exp(lambda); hence

    y(x)=s exp(lambda(x-1/2)),  0<=x<=1/2,
    z(x)=exp(lambda)(q+p s exp(-lambda/2))/(q+p y(x)).

On the second half y'=lambda y*p z/(q+p z), z'=-lambda z*p y/(q+p y). Direct differentiation gives the invariant K=(q+p y)(q+p z). At the join,

    K=q(q+p exp(lambda))+p(q+p exp(lambda/2))*s.

Thus y solves the scalar logistic ODE y'=lambda y[(1-q^2/K)-(p q/K)y]. Set kappa=lambda(1-q^2/K)>0. Its reciprocal satisfies a linear ODE, so y(1)=1 is exactly

    exp(-kappa/2)/s + (p q/(K-q^2))*(1-exp(-kappa/2)) = 1.

The root is unique in [exp(-lambda/2),exp(-lambda p/2)]. Indeed for each positive s in this bracket, solve the two positive ODE variables from their first-half join. Since w'=-(1-u)>=-1 and w(0)=1, w(x)>=1-x; hence v>=p on the second half, with strict inequality for x<1. Also v<1. At the left endpoint y(1)<1 by integrating y'/y<lambda; at the right endpoint y(1)>1 by integrating y'/y>lambda p. The first-half join and the second-half solution depend continuously on s. Uniqueness follows either by the contraction of the equivalent integral equations, or because K strictly increases with s and the scalar logistic right-hand side increases with K at every positive y, making y(1) strictly increasing with s by comparison. The first-order positive ODEs exist on the full compact interval (bounded logarithmic derivatives), so the argument does not assume a solution beyond its domain. At the root, A(1)=0 and w(0)=1, recovering the exact integral equations. The remaining profile is z=(K/(q+p y)-q)/p. At lambda=0 the optimizer is simply u=q,v=p. Combined with the monotone scalar consistency condition in section 2, this replaces the coupled function iteration by two nested one-dimensional root solves. This is an exact characterization, not a closed elementary value of C.

## 6. Positive-generator obstruction and scope

Given E_l, the event X_1=...=X_l=0 has exact probability q^l. For any 1<=d,e<=floor(l/2), A_d is forced, e>f, G_e holds because every decomposition i+j=e includes a positive index <=l, e!=-2d, and X_{e+d}=0. Hence these floor(l/2)^2 distinct positive children lie outside T_l. For 0<delta<1/4, P(D-T_l>=delta*l^2|E_l)>=q^l for all sufficiently large l; the speed-l log probability has liminf at least log q, not -infinity. This rules out exponential equivalence at speed l, but does not show that the full exponent differs from C. The original verified Q2.2 remains unchanged; only the companion restricted rate has been independently accepted. The full-D rare-event interaction and external priority remain open.
