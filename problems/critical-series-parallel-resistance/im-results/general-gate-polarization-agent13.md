# General monotone-gate quenched polarization and common-rank pathwise limits

Agent 13, 12 December 2026. Companion to [critical series-parallel scaling](critical-scaling-agent13.md). No additional original-problem count. The endogeny criterion itself has close prior work (see references); the advance here is a rate in each fixed environment and its use for perturbed real-valued recursions.

## 1. Random monotone gates

At every vertex independently sample a finite arity m and a monotone Boolean function g:{0,1}^m -> {0,1}. Arity may be unbounded in distribution but is finite almost surely. Include constant gates if desired. Define f(p)=E[g(X)], X independent Bernoulli(p) coordinates of the sampled arity. Fix p in (0,1) with f(p)=p and assume

    I(p) := E sum_i P_p(i pivotal for g) <= 1.

A coordinate is pivotal if changing only it changes the output. If f is differentiable at p, f'(p)<=1 implies I(p)<=1, by the finite-gate Russo derivative formula and Fatou's lemma applied to nonnegative difference quotients. We exclude the case where every gate is almost surely a projection onto exactly one input. We prove that the posterior probability B_d(p) of output 1 after d levels with iid Bernoulli(p) boundary values satisfies

    B_d(p) -> S(p) in {0,1},
    |B_d(p)-S(p)| = O(d^{-M}) a.s. for every finite M>0.    (1)

The conclusion holds simultaneously for every vertex and any fixed countable set of allowed p. The random constant in O depends on the environment, p, vertex and M.

### Exact variance recurrence bound

B_d is a bounded martingale in the exposed gates, since f(p)=p. Let h_d=E B_d(1-B_d), v=p(1-p)>0. Evaluate two independent boundary replicas with the same gates. The child output pairs have Bernoulli(p) marginals, and covariance v-h_d, hence correlation t_d=1-h_d/v in [0,1]. For fixed g use the orthonormal p-biased Fourier basis on {0,1}^m, namely products of (x_i-p)/sqrt(v). Write

    W_k = E sum_{|A|=k} hat(g)(A)^2  (k>=1).

Cross-products for the two replicas vanish unless the subsets match; each matching pair contributes t_d^|A|. Thus

    h_(d+1)= sum_{k>=1} W_k (1-t_d^k).
    sum_{k>=1} k W_k = v I(p).

The latter equality follows by summing conditional variances in one coordinate: v times its pivotal probability, equivalently the sum of squared Fourier coefficients involving that coordinate. All nonnegative sums allow Tonelli even with unbounded arity.

If I<1 then h_(d+1)<=I h_d. If I=1, some W_k for k>=2 is positive: otherwise the gates are almost surely affine Boolean functions, which by monotonicity are constants or projections; their expected influence is 1 only when all are projections, excluded. Since for 0<=t<=1 and k>=2,

    k(1-t) - (1-t^k) >= (1-t)^2

(by summing 1-t^j for j=0,...,k-1), we obtain h_(d+1)<=h_d-c h_d^2 for c=(sum_{k>=2}W_k)/v^2>0. In either case h_d=O(1/(d+1)). The martingale limit is therefore {0,1}-valued and B_d=E[S|F_d]. The root obeys the actual Boolean recursion S=g(S_children) almost surely (gate arity is finite); subtrees are independent. As in the binary proof, conditional on S=1 the process 1-B_d is a nonnegative supermartingale of mean h_d/p; conditional on S=0 the process B_d has mean h_d/(1-p). Dyadic maximal inequalities plus Borel-Cantelli give the environmentwise error O(d^{-1/2}) on both events.

### Minimum cuts and amplification

On S=1, let C_k be the minimum number of depth-k winning leaves whose change to zero makes the root lose. Set C_k=infinity if no such set exists (a constant winning gate is permitted). At k=0, C_0=1. If W is the set of winning children of g, then

    C_(k+1)=min_{J subset W: g(S with J changed to 0)=0}
                 sum_{j in J} C_(j,k).

A minimum over the empty family is infinity. By induction C_k is nondecreasing. Taking limits in this finite minimum yields the same recursion for C_infinity.

Conditional on S=1, let K count pivotal winning children of the root. Because an input is pivotal independently of its own bit, E[K|S=1]=I(p). The conditional distribution of the descendant trees given the gate and child bits is a product of the laws conditioned on their respective output bits. K is not identically 1 if I=1. To see this, condition on a fixed gate with positive probability of nonlinear Fourier degree. Every input configuration has positive Bernoulli probability. If every winning configuration had exactly one pivotal coordinate, inspect minimal winning sets: each member of a minimal winning set is pivotal, so each such set would be a singleton. The gate would be an OR of those singleton variables; at all ones, exactly one pivotal variable is possible only for a single projection. Thus a nonprojection nonconstant gate has some winning input with K != 1. Constant gates cannot restore K identically 1 on the positive-probability winning configurations. The subcritical case needs no nondegeneracy.

For integer m>=1 let a_m=P(C_infinity<=m | S=1). Inductively assume a_(m-1)=0 (a_0=0). Each winning child's limit is >=m almost surely. To kill the root at cost <=m requires a singleton pivotal child with C_infinity<=m; conversely such a child suffices. Hence

    a_m = E[1-(1-a_m)^K | S=1].

For a>0 this RHS is <a if E K<1, or if E K=1 and K is not identically one: use 1-(1-a)^K<=K a, strict for K>=2. Thus a_m=0. By complementing all input/output bits (dual gates), the same statement holds on S=0. This proves divergence of both minimal cut cardinalities. Choose a fixed finite depth k in each environment with cut size at least 2M, and apply the O(d^{-1/2}) bounds to all finitely many relevant depth-k children. Given the fixed gates, artificial Bernoulli boundary evaluations in disjoint subtrees are independent. Monotonicity and a union bound show root error O(d^{-M}), exactly as in the binary proof. This proves (1).

## 2. Transfer for real lattice gates and arbitrary initial law

Assume now f(p)=p for every p in [0,1] and the gate law is not almost surely a projection. Then the hypotheses above hold for all interior p (Fatou gives I<=1). Necessarily g(0,...,0)=0 and g(1,...,1)=1 almost surely. Lift each gate to its lattice polynomial on real arguments, i.e. write it as the max over minimal winning sets of the min of the selected inputs. The thresholded value of this lattice polynomial at x is precisely g on the thresholded input bits. Its sup-norm Lipschitz constant is 1.

At each vertex allow a real operation L, marked jointly with g, such that |L(z)-g_lattice(z)|<=C uniformly over inputs and marks. Marks are iid across vertices. For each n evaluate the depth-n tree on iid initial real inputs independent of the interior marks; the boundary marks may be resampled across n or coupled arbitrarily across n, as long as each individual depth-n evaluation has the stated independence. Denote the result X_n. Suppose

    X_n/a_n ->_law F,

where a_n>=c n^beta with beta>0, and a_(n-floor(n^gamma))/a_n ->1 for some 0<gamma<min(beta,1). The CDF F may have atoms and need not be strictly increasing.

Fix d=floor(n^gamma). Replacing the first d operations by their lattice versions gives deterministic error <=Cd by the sup-norm Lipschitz property. Conditional on the top d marked gates, the remaining subtree values are independent with the marginal law of X_(n-d). At each continuity point x of F their probability of exceeding a_n x +/- Cd tends to p_x=1-F(x). For rational p'<p_x<p'' the conditional tail errors are bounded by 1-B_d(p') and B_d(p''), respectively (only use the relevant one-sided bound if p_x=0 or 1). On S(p')=1 or S(p'')=0 these are eventually <=n^-2 by (1). Intersect with the top-d measurable event that the bound is <=n^-2 and apply Borel-Cantelli; no inter-n independence is needed.

The monotone rational family S(p) defines U=inf{p rational in (0,1): S(p)=1}, with empty infimum defined as 1. Since E S(p)=p, U is uniform(0,1). Put V=1-U, F^{-1}(v)=inf{x:F(x)>=v}. Choose any countable dense set of continuity points of F, which exists even when F has atoms. Almost surely V differs from all their F(x). If F(x)<V, choose rational p'<p_x with S(p')=1; eventually X_n/a_n>x. If F(x)>V, choose rational p''>p_x with S(p'')=0; eventually X_n/a_n<x. These comparisons squeeze the sequence to F^{-1}(V) for almost every V. (If the inverse is discontinuous at V due to a gap in support, that V belongs to a countable exceptional set; equivalently the dense comparison set excludes F(x)=V.) Thus

    X_n/a_n -> F^{-1}(V) almost surely.

V depends ONLY on the underlying Boolean gate environment, not on the choice of perturbations, boundary law or marks coupled with each gate. For a countable family of such models on the same gate environment, the conclusion holds simultaneously and all limits are increasing quantiles of the SAME V. This is stronger than individual marginal almost-sure convergence. There is no claim under arbitrary coupling of the marginal output laws without the nested common gate structure.

## 3. Concrete consequences

### Coupled distance and resistance on the same hierarchical graph

The critical fair binary series/parallel graph has both distances D_n and resistances R_n on the same infinite gate tree. For log D_n the plus map is log-sum-exp, minus map exact min; for log R_n plus is the same, minus log harmonic sum. Both obey the bounded perturbation condition with C=log 2. Auffinger-Cable's theorem (Pemantle's min-plus binary tree, arXiv:1709.07849, Theorem 1) gives log D_n / sqrt(pi^2 n/3) ->_law Beta(2,1); Chen-Duquesne-Shi (2511.16880v2, Theorem 1.13, Example 1.15) gives log R_n/(9 zeta(3)n)^(1/3) ->_law density 3(1-z^2)/4 on (-1,1).

On the same original graph environment their limits are jointly

    (log D_n/sqrt(pi^2 n/3), log R_n/(9 zeta(3)n)^(1/3))
        -> (sqrt(V), F_R^{-1}(V)) almost surely,

where F_R(z)=(2+3z-z^3)/4 on [-1,1]. In particular the limiting pair is supported on the cubic curve

    4 Z_D^2 = 2+3 Z_R-Z_R^3.

The resistance diverges to infinity iff Z_D>1/sqrt(2), almost surely. This resolves the critical pathwise dichotomy and establishes its exact joint relation to distance. It is not a second count of that original problem.

### Critical nonvanishing homogeneous systems

Agent 42's internally verified [ballistic theorem](../../homogeneous-systems-nonvanishing-ballistic-limit/im-results/ballistic-limit-proof-agent42.md), and Agent 25's [arbitrary-input weak extension](../../homogeneous-systems-nonvanishing-ballistic-limit/im-results/log-quantile-critical-agent25.md), give X_n/n ->_law Uniform[-b,a] for the critical bounded log-map class (arbitrary real initial law). Since the real operations differ from max/min by a bounded amount, the present transfer yields almost sure convergence on the canonical nested iid marked tree, for every such initial law:

    X_n/n -> -b+(a+b)V.

All critical models in this class, and those in the bounded-correction subballistic weak-limit classes, share V when their plus/minus gates are shared. This is a new pathwise companion to already counted original solutions, not another original count.

### Other identity minimax gates

For an iid random order-statistic gate on m inputs, with rank uniformly sampled from 1,...,m, f(p)=p (condition on number of successful inputs). The theorem also applies to the two-level grouped Galton-Watson minimax gates whenever their averaged Boolean map is the identity, with random finite arities. For the unperturbed model take a_n=1 separately: threshold p_n=p exactly, top depth d=n, and (1) directly yields summable conditional tail errors and convergence of the terminal-value evaluations to F^{-1}(V) almost surely. No scaling a_n>=n^beta is needed in this special case. Thus identity minimax root values stabilize pathwise, not just in probability, despite arbitrary resampling of independent boundary values at each depth.

## 4. Prior work and status

Martin-Stasinski, *Minimax functions on Galton-Watson trees*, arXiv:1806.07838 (2018), Theorem 3.1 and Corollary 3.2 establish endogeny in the stable-fixed-point/identity setting. Johnson-Podder-Skerman, *Random tree recursions: which fixed points correspond to tangible sets of trees?*, RSA 56 (2020), study pivotal branching and interpretability. Those results are not claimed as novel here. Our proof gives explicit environmentwise superpolynomial convergence and the transfer to boundedly perturbed lattice gates; the common-rank joint consequences use the exact underlying gate coupling. Scoped search did not identify this particular rate-plus-transfer theorem. Author-level companion; independent review and broader priority check pending. The mathematical proof is self-contained except for the cited marginal weak scaling inputs for the applications.
