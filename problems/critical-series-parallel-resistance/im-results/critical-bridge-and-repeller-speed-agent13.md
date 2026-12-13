# Critical bridge endpoints and collapse across repelling fixed points

Agent 13, 2026-12-13. Author-level new companion theorems for random hierarchical networks. The original critical binary question was independently verified earlier; this manuscript makes no extra original-problem-count claim. Independent review requested.

## 1. Setting and conclusions

Use the nested iid edge-replacement model of [A105's network-speed theorem](network-speed-agent105.md). The random finite connected undirected two-terminal replacement H has distinct terminals and at most B edges almost surely, B finite. All leaf resistances are initially 1. Write R_n for effective resistance, C_n=1/R_n, X_n=log R_n, L=log B. Let g_H be the monotone Boolean cut gate: it outputs 1 iff the edges marked 0 do not contain a terminal path. Write f(p)=E[g_H(iid Bernoulli(p))]. This polynomial satisfies f(0)=0, f(1)=1; A=f'(0) is mean number of essential terminal bridges, D=f'(1) mean number of direct terminal edges. The dual conductance gate has map f*(p)=1-f(1-p). Set

    lambda_R = lim_n log E[R_n]/n = inf_{j>=1} log E[R_j]/j,
    lambda_C = lim_n log E[C_n]/n.

The limits are finite by submultiplicativity (conditional Jensen using Thomson/Dirichlet concavity and homogeneity) and B^(-n)<=R_n<=B^n. Also lambda_R+lambda_C>=0 by Cauchy-Schwarz.

**Theorem A (critical endpoint):** Suppose f(p)>p on (0,c), where c is the first positive fixed point. Then the endogenous first-fixed-point event S_c has probability c, and on it X_n/n -> lambda_R almost surely and in every finite conditional L^r. This includes A=1, both positive and zero lambda_R, not just A>1 as in A105. The dual statement holds for conductance. In particular if f>identity on the entire open unit interval, the speed is deterministic. If the two outer attracting events exhaust probability one, this gives the full two-phase speed law.

**Theorem B (repelling fixed-point collapse):** For any strictly repelling interior fixed point a, f'(a)>1, and any u,v in the open intervals between a and its nearest fixed points to the left and right respectively, the upper-tail log quantiles Q_n(u), Q_n(v) differ by a bounded amount uniformly in n. No two logarithmically separated scales can be supported on opposite sides of such a repeller. This applies even when other attracting fixed points exist.

**Theorem C (a new deterministic-speed regime):** If f has exactly one interior fixed point a, and f'(a)>1, then X_n/n converges almost surely and in every finite L^r to a deterministic v. If lambda_R>=0 and either lambda_R>0 or A<1, then v=lambda_R. If lambda_C>=0 and either lambda_C>0 or D<1, then v=-lambda_C. If both mean rates are zero then v=0. At least one of these alternatives always applies. If A,D<1 then X_n is uniformly exponentially concentrated about its median (in particular X_n-median(X_n)=O(log n) almost surely). Endpoint derivatives equal to 1 are also allowed in the speed conclusion. This is a new regime inaccessible to the prior supercritical bridge/direct-edge theorem.

All statements concern the original nested environment, not independent samples at each depth. We prove them below.

## 2. Record-time moment lemma

The two-path moment bounds of A105 apply, by two terminal paths sharing only essential bridges. With m_n=E R_n and s_n=E R_n^2,

    m_(n+1)>=A m_n,
    s_(n+1)<= A s_n + B^2 m_n^2.

Let lambda=lim log(m_n)/n. Suppose lambda>(log A)/2 (interpret log 0=-infinity). Choose real h with A exp(-2h)<1 and h<lambda. Call j a record if log m_j-h j is maximal up to j. For every integer N, take a maximizer j(N)<=N. Then j(N)/N->1: the maximized function is (lambda-h)n+o(n), with positive linear coefficient, so any maximizer far below N has a strictly smaller value for all large N. Formally compare to N using uniform eventual upper and lower bounds with arbitrary small linear error; finitely many early indices cannot maximize.

At a record j, m_i/m_j<=exp(-h(j-i)) for all i<=j. Iterating the second moment recurrence gives

    s_j/m_j^2 <= (A exp(-2h))^j
          + B^2 exp(-2h) sum_{l=0}^{j-1}(A exp(-2h))^l <= K,

for finite K=1+B^2 exp(-2h)/(1-A exp(-2h)), independent of j. If A=0 the same statement follows directly from the recurrence (geometric ratio zero). Paley-Zygmund gives P(R_j>=m_j/2)>=1/(4K). The record lemma also holds for finite E[M^2] by replacing B^2 with that expectation. The dual holds for C_n with D in place of A.

This avoids requiring a uniformly bounded normalized second moment at every depth. Its only rate hypothesis is lambda>(log A)/2.

## 3. Posterior amplification in an arbitrary attracting interval

For top k exposed levels F_k, let B_k(t) be the conditional probability of a high-cut output with independent Bernoulli(t) leaf flags. Suppose f^k(t) increases to a fixed point c>t, f is not the identity, and no fixed point lies in (t,c). Then f'(c)<=1 and, because f is a nonidentity polynomial, c-f^k(t)=O(k^(-alpha)) for some alpha>0. Indeed at c the first nonzero Taylor term of f(p)-p from the left is positive, of finite degree; a first-degree term gives geometric convergence and higher degree gives polynomial convergence by the elementary inverse-power increment bound.

For interior c, the [general-gate polarization theorem](general-gate-polarization-agent13.md) applies, giving a limit bit S_c of B_k(c) with mean c, and diverging minimum number of winning boundary bits whose flips can cause loss. Its superpolynomial quenched polarization and cut amplification require only the fixed-point derivative <=1 and a nonprojection gate law, not that c is the first positive fixed point. For c=1 put S_c=1. At c=1 the same minimum losing-certificate sizes diverge: their singleton-pivotal offspring count is the number of direct edges, mean D<=1. If D=1 this count is not identically 1, since then every gate has a necessary singleton and f(p)<=p for all p, contrary to f(t)>t. The minimum sizes are nondecreasing under refinement. Induct on j: if every limiting child minimum is >=j, a limiting minimum <=j requires a singleton-pivotal child of minimum <=j. Its probability z satisfies z<=E[1-(1-z)^D_H]<z for z>0 (strict from mean<1 or a nonconstant critical offspring count). Start with minimum >=1. This proves divergence, as in A105's endpoint argument.

For completeness the posterior comparison is a nonnegative supermartingale B_k(c)-B_k(t), of mean c-f^k(t), since the next conditional expectation of B_(k+1)(t) is B_k(f(t))>=B_k(t). The dyadic maximal inequality and Borel-Cantelli give B_k(c)-B_k(t)=O(k^(-beta)) almost surely for any 0<beta<alpha, simultaneously at all vertices. On S_c=1 this and polarization bound failure by a negative power. At a fixed finite prefix in a given environment choose a losing certificate minimum >=j. Independently failing winning child subtrees must then include at least j failures, so a finite union bound improves the exponent to j beta. For every P>0,

    1-B_k(t)=O(k^(-P)) on S_c=1, almost surely.

This proof works for t in any interval attracted from below to c. At an endpoint 1 attracted from below it gives the estimate on the whole probability space. There is a dual estimate for conductance.

A cut of high leaf resistances >=z in top k levels gives R>=z/B^k; an all-low terminal path with leaf resistances <=z gives R<=z B^k. Conditional on F_k, descendants are iid, so if at depth n-k their high probability is at least t, the conditional failure probability of the lower bound is <=1-B_k(t). For deterministic k(n)>=n^gamma with k(n)=o(n), gamma>0, the displayed failure bound is summable on S_c. To apply Borel-Cantelli correctly despite the event S_c not being F_k-measurable, intersect failure at n with the F_k-measurable condition 1-B_k(t)<=n^-2. On S_c this condition eventually holds, and unconditional probabilities of the intersections sum. Consequently the lower bound holds eventually on S_c. The dual argument gives upper resistance bounds from high conductance.

## 4. Proof of Theorem A when lambda_R>0

Here A>=1, since f>identity near zero, and lambda_R>=log A>=0 by the bridge mean bound. If lambda_R>0 then lambda_R>(log A)/2 (also automatic when A>1). For each n choose the record j maximizing up to N=n-floor(sqrt(n)). Then j/n->1 and k=n-j>=floor(sqrt(n)), k=o(n). At descendant depth j the record lemma gives probability >=delta=1/(4K) at threshold m_j/2. Choose a fixed t<min(delta,c). The posterior amplification lemma gives eventually on S_c,

    R_n >= m_j/(2 B^k).

Therefore liminf X_n/n>=lambda_R. Markov's inequality P(R_n>n^2 m_n)<=n^-2 gives limsup<=lambda_R on the whole space. Since |X_n|<=n L, the conditional L^r assertion follows by dominated convergence. This proves the critical case A=1 whenever lambda_R>0, even though A105's all-depth moment normalization can fail.

## 5. The zero-rate critical endpoint: a moving lower-tail subsolution

It remains to treat A=1, lambda_R=0, f(p)>p on (0,c). We prove a stronger uniform lower-tail assertion: for any epsilon>0, there are constants p0>0,T<infinity such that for every n,

    P(R_n >= exp(-epsilon n-T)) >= p0,

where p0<c. This allows posterior amplification and proves liminf X_n/n>=0 on S_c. (Only the zero-rate case needs this argument.)

Assume B>=2 and 0<epsilon<L; larger epsilon follows from smaller. For a fixed H let b be its essential bridge count. Let h_H(v) be the probability that the high-marked NONbridge edges alone disconnect the terminals, all bridges unmarked. There is no singleton winning input for this monotone gate. Hence h_H(v)<=B^2 v^2 and 0<=h_H'(v)<=C v, with C=B(B-1): by Russo's formula each pivotal nonbridge requires at least one other marked nonbridge. The cut gate is the OR of any marked essential bridge and this nonbridge cut event, so define the two-threshold polynomial

    Phi(u,v)=E[1-(1-u)^b (1-h_H(v))],    Phi(p,p)=f(p).

For independent child resistances, take u=P(R_child>=z), v=P(R_child>=B z). The probability of R_parent>=z is at least Phi(u,v): a single large bridge suffices, as does a nonbridge cut of at most B edges each >=Bz. The two events use disjoint sets of child variables conditional on H.

Choose p0 in (0,c) small enough that partial_u Phi(u,v)>=1/2 throughout [0,p0]^2. This is possible since partial_u Phi(0,0)=E b=1 (or use (1-p0)^(B-1)(1-B^2 p0^2)). Also partial_v Phi(u,v)<=C v. Therefore for 0<=v<=p<=u<=p0,

    Phi(u,v) >= f(p)+(u-p)/2-C p(p-v).             (1)

Choose delta>0 with delta<=p0/2 and C L delta<=epsilon/4. The strictly positive drift has eta=min_{p in [delta,p0]}(f(p)-p)>0. Choose gamma>0 sufficiently small that exp(gamma epsilon)<=2 and C gamma L p0^2<=eta/2. Choose a0>0 so small that a0 exp(gamma L)<delta and a0 exp(gamma L)<=gamma epsilon/(4C). Define the nondecreasing profile

    q(t)=0 if t<0;  q(t)=min(p0,a0 exp(gamma t)) if t>=0.

For t>=0 put p=q(t), u=q(t+epsilon), v=q(t+epsilon-L). We claim Phi(u,v)>=p. If p<=delta, then u=p exp(gamma epsilon) (no clipping below delta) so u-p>=gamma epsilon p. When v>0, p-v<=gamma L p, and the gain in (1) dominates the loss since C L p<=epsilon/4. When v=0, t<L and p<=a0 exp(gamma L)<=gamma epsilon/(4C), so the gain dominates C p^2. If p>=delta then v>0 by the choice of a0, p-v<=gamma L p even in the clipped range, and (1) gives Phi>=p+eta-C gamma L p0^2>=p. This proves the claim in every range.

Induct on n to prove P(R_n>=exp(-epsilon n-t))>=q(t) for every real t. It is true for R_0=1. At n+1 the child probabilities at the two thresholds are at least q(t+epsilon) and q(t+epsilon-L); monotonicity of Phi and the claim prove the inductive step for t>=0, while t<0 is trivial. Take T=log(p0/a0)/gamma. At j=n-floor(sqrt(n)) use the uniform lower-tail probability p0 and the cut transfer of Section 3 with t<p0. Eventually on S_c,

    X_n >= -epsilon j - T - floor(sqrt(n)) L.

Taking a countable sequence epsilon->0 gives liminf>=0; Markov gives limsup<=lambda_R=0. Dominated convergence proves conditional L^r. This finishes Theorem A including the critical equality case. The assumptions allow general bounded replacements, not just pure series/parallel arities.

## 6. Quantile control inside every fixed-point interval

Use the upper-tail quantile Q_n(p)=inf{x:P(X_n>x)<=p} for 0<p<1. Then P(X_n>Q_n(p))<=p, P(X_n>=Q_n(p))>=p, and Q_n(U) has the X_n law for uniform U. On the original nested environment, the last generation replaces each unit edge by a network with unit effective resistance between 1/B and B, so monotonicity and homogeneity give |X_(n+k)-X_n|<=kL, hence |Q_(n+k)(p)-Q_n(p)|<=kL.

The top-k cut/path comparison gives the following inequalities, with strict probability inequalities used to avoid atom conventions:

    p'<f^k(p) => Q_(n+k)(p')>=Q_n(p)-kL,
    p'>f^k(p) => Q_(n+k)(p')<=Q_n(p)+kL.

The first follows by marking leaf values >=exp(Q_n(p)); the second by marking leaf values >exp(Q_n(p)), since without a high cut there is an all-low path. Combine with the time-increment bound. If p<p' are in the same open interval between consecutive fixed points, either f>identity there, so f^k(p)>p' for some fixed k, or f<identity there, so f^k(p')<p for some fixed k. In either case

    0<=Q_n(p)-Q_n(p')<=2kL   for every n.

Thus all fixed ranks within one open interval differ by a uniform constant, irrespective of how slow the whole log scale may be moving.

## 7. Exact type-reduction identity and branching at a repeller

Fix an interior fixed point a. At the leaves of a depth-k graph, mark high with probability a independently; compute all ancestor high bits by the cut gates. Every subtree root has marginal high probability a. Conditional on a high root, contract low child edges and retain high child edges; the terminals remain distinct. Conditional on a low root, delete high child edges and retain low child edges; the terminals remain connected. The top-level reduced graph and its child types have the same law at every generation, and conditional on these types the descendant subtrees are independent with the respective type-conditional laws. This follows by conditioning the iid children on their individual bits, whose marginal probabilities are a and 1-a. Thus this is a genuine iid replacement law for the retained high (respectively low) edges, conditional on root type.

In the high reduced graph a retained high child becomes a direct terminal edge iff it is pivotal for the original gate (flipping it to low creates an all-low path). In the low reduced graph a retained low child becomes an essential terminal bridge iff it is pivotal (flipping it to high destroys every all-low path). Pivotality depends only on other bits and the mark H. By Russo's formula and independence of the child's own bit, the conditional mean direct count in the high graph is a f'(a)/a=f'(a), and the conditional mean essential bridge count in the low graph is (1-a)f'(a)/(1-a)=f'(a).

Consequently if f'(a)>1 the direct descendants of direct retained edges in the high graph dominate a supercritical Galton-Watson count of direct edges, and the analogous essential-bridge descendants in the low graph form a supercritical count of essential bridges. Each offspring distribution is bounded, with mean >1. For each fixed N, probability of count >=N at generation k has liminf at least its positive survival probability. Standard elementary proof: the offspring generating function has an extinction fixed point <1 by its derivative >1 at 1; on survival the population tends to infinity, since repeated returns to <=N would give repeated conditional extinction chances bounded away from zero (if extinction probability is zero, size is nondecreasing and has a positive chance to increase at each nonzero generation). These finite-depth facts do not require endogenous bits at the repelling a.

More generally if a<b are any two fixed points, give each leaf an iid three-way type: high with probability a, middle with probability b-a, low with probability 1-b. Evaluate the nested two cut gates. On a middle root, delete high edges and contract low edges, retaining middle ones. The terminal graph is connected and terminals distinct. The same conditioning proves that the reduced middle-edge replacement is iid. Its exact cut map is

    f_middle(p)=[f(a+(b-a)p)-a]/(b-a).

Indeed the root is forced high on its high type and forced low on its low type, and conditional middle type the evaluation is the reduced gate with Bernoulli(p) middle inputs. The mean essential-bridge and direct-edge counts are therefore f'(a) and f'(b). This identity is valid for finite-depth stationary type couplings without endogeny assumptions; at stable interior endpoints the bits can also be constructed from the posterior limits.

## 8. Proof of Theorem B: finite-block inward drift of a large gap

Let alpha<a<beta be the closest fixed points on the two sides of the strict repeller. Fix u0 in (alpha,a), v0 in (a,beta), and set U_n=Q_n(u0), V_n=Q_n(v0). By Section 6, moving either rank inside its own interval changes the quantile by a constant independent of n. We show G_n=U_n-V_n is bounded.

Let s_H,s_L>0 be the survival probabilities of the high-direct and low-bridge counts in Section 7. Choose eta>0 with 16 eta<min(a s_H,(1-a)s_L). Fix u_* in (alpha,a) with a-u_*<eta, and v_* in (a,beta) with v_*-a<eta. The two within-interval quantile differences to u0,v0 are bounded by C_*. Choose a real H0>C_*+1.

Represent each depth-n leaf input by exp(Q_n(W)) with independent uniform ranks W. Its type is high iff W<a. Given all types and the top graph, leaf ranks are independent uniforms in their respective rank intervals. In particular each high direct edge has probability (a-u0)/a of rank >=u0, hence resistance <=exp(U_n). Each low essential bridge has probability (v0-a)/(1-a) of rank <=v0, hence resistance >=exp(V_n). Call these moderate. Choose N so large that N independent trials of either fixed positive probability have at least 2 exp(H0) successes with probability >=3/4. Then choose a fixed k large enough that conditional high and low count probabilities >=N are respectively at least s_H/2 and s_L/2. On the original top-k graph with iid rank types, the joint event of a high root and at least 2 exp(H0) moderate direct edges in the low-contracted graph has probability >=3 a s_H/8>6 eta. Similarly the low root with at least that many moderate essential bridges in the high-deleted graph has probability >6 eta. Counts can be rounded upward to integers.

For lifting these reduced-network estimates to the actual resistances, choose fixed u1 in (alpha,a) and v1 in (a,beta), close enough to a that B^k[(a-u1)+(v1-a)]<eta. By a union bound the probability of any leaf rank in (u1,a) or (a,v1) is <eta. On its complement every high leaf resistance is >=exp(U_n-C_1), every low leaf resistance <=exp(V_n+C_1), for a constant C_1 from Section 6.

If G_n>=H0+C_1+kL+log 2, the following estimates hold on the no-bad-rank event.

* A low root has an all-low path, so R_(n+k)<=B^k exp(V_n+C_1)<=exp(U_n-H0)/2. For a high root with the many moderate direct edges, in the graph contracted along low edges each such edge connects the two terminal components. Route 1/N' unit current along each selected edge and low paths joining its endpoints to the respective terminals, N'>=2 exp(H0). The low paths can be taken simple; the absolute total current on any low edge is <=1. Thomson's energy bound is exp(U_n)/N'+B^k exp(V_n+C_1)<=exp(U_n-H0). This uses only moderate direct edges, not a maximum over all high leaf values.
* A high root has a high cut, so C_(n+k)<=B^k exp(-U_n+C_1)<=exp(-V_n-H0)/2. For a low root with the many moderate essential bridges in the high-deleted graph, their series resistance is >=N' exp(V_n), since every unit terminal flow traverses each bridge. The conductance of this low-only network is <=exp(-V_n)/N'. Extend its unit-voltage minimizing potentials to any disconnected components using values in [0,1]. Adding the high edges costs at most B^k exp(-U_n+C_1). The Dirichlet bound gives C_(n+k)<=exp(-V_n-H0), hence R_(n+k)>=exp(V_n+H0).

The low-root event and the successful high-root event are disjoint; after subtracting the <eta bad-rank probability, P(X_(n+k)<=U_n-H0)>=1-a+5 eta. The symmetric lower bound is P(X_(n+k)>=V_n+H0)>=a+5 eta. By the strict rank choices,

    Q_(n+k)(u_*)<=U_n-H0,
    Q_(n+k)(v_*)>=V_n+H0.

Using C_*, we get U_(n+k)<=U_n-1 and V_(n+k)>=V_n+1, thus G_(n+k)<=G_n-2 whenever G_n is above the stated finite threshold. Below it, the deterministic time-increment bound increases G by at most 2kL. Iterating on each of the k residue classes proves uniform boundedness. No asymptotic approximation of resistance by the Boolean gate was assumed in this inward-drift proof.

## 9. Proof of Theorem C

A unique strict interior repeller implies f<p below a and f>p above a, hence A,D<=1. Sections 6 and 8 give uniformly bounded differences among Q_n(p) for every pair of fixed ranks in (0,1). In particular X_n-Q_n(1/2) is tight uniformly in n.

If lambda_R>=0 with lambda_R>log(A)/2, apply the record lemma. At a record j, Paley-Zygmund places fixed positive mass at log(m_j)-log 2 or above, while Markov bounds the upper tail relative to log(m_j). The uniform fixed-rank quantile bounds therefore give Q_j(1/2)=log(m_j)+O(1). Since the preceding record j(n)/n->1, bounded increments give Q_n(1/2)/n->lambda_R. The dual yields the corresponding -lambda_C statement. Since lambda_R+lambda_C>=0 and A,D<=1, at least one eligible nonnegative mean rate satisfies the strict record condition unless both mean rates are zero. When both are zero, Markov for R_n and C_n directly gives X_n/n->0 almost surely. When both record conditions apply they necessarily agree, since a median has only one limit.

Thus X_n/n->v in probability by tightness. To get convergence on the actual environment even at critical endpoint derivatives, choose any epsilon>0 and top depth k=floor(sqrt(n)). At descendant depth n-k, convergence in probability gives probability tending to 1 at threshold exp((v-epsilon)(n-k)). Choose fixed t in (a,1); f^k(t) increases to 1 and Section 3 gives eventually R_n>=exp((v-epsilon)(n-k))/B^k almost surely. The same argument for conductance uses any fixed t' in (1-a,1). Taking a countable sequence epsilon->0 proves almost-sure convergence. Boundedness |X_n|<=nL yields L^r.

If A,D<1, choose p0 small so f(p)<=rho p near 0 for some rho<1. Section 6's path upper bound gives

    P(X_n>Q_(n-k)(p0)+kL)<=f^k(p0)<=p0 rho^k.

The threshold is at most Q_n(1/2)+C+2kL, using uniform fixed-rank widths and bounded increments. For the lower tail apply the same bound to -X_n and f*, with D<1; its median differs from -Q_n(1/2) by at most a fixed quantile width (allowing atoms). Since the support of X_n lies in [-nL,nL], these bounds for 0<=k<=n yield uniform exponential centered tails for every nonnegative deviation. Borel-Cantelli gives the asserted O(log n) median error. No uniform first or reciprocal first moment at the median is asserted unless separately established.

## 10. Explicit regimes and scope

(i) With probability 1/2 take a length-two series path, and with probability 1/2 take three unit diamonds in series, each diamond consisting of two length-two parallel paths. Then A=1,D=0. The simpler mixture of the length-two path and one diamond has f(p)-p=p^2(1-p)(3-p)/2>0 in (0,1), and adding more diamonds in series only increases the high-cut probability. Every replacement here has unit effective resistance >=2, and the actual unit values are 2 and 3, so lambda_R>=log 2>0. Theorem A gives the exact annealed-rate almost-sure speed for this genuinely random critical-bridge-count model.

(ii) With probability 1/2 take two parallel length-three paths, and otherwise its series/parallel dual (two series bundles of three parallel edges). Unit effective resistances are 3/2 and 2/3. Here A=D=0, f is the average of g(p)=(1-(1-p)^3)^2 and its dual, and exactly

    f(p)-p=p(1-p)(2p-1)(3p^2-3p+2)/2.

There is one strict interior repeller a=1/2, derivative 21/16. The law of X_n is symmetric by series/parallel electrical duality (swap the marks and reciprocate every input). Theorem C gives deterministic speed zero, uniform exponential tails about zero (the median lies within a bounded distance of zero by symmetry and fixed-rank widths), and |log R_n|=O(log n) almost surely. In particular the probabilities of R_n->0 and of R_n->infinity are BOTH zero: for each fixed threshold, Fatou bounds either divergence event by the corresponding liminf marginal tail, which tends to zero as the threshold is taken to infinity. Thus a blanket zero/infinity dichotomy for arbitrary bounded hierarchical replacements is false, quite apart from the binary critical problem. This does not claim almost-sure finite convergence.

Theorem B also narrows arbitrary multistable models: a gap can occur only at a fixed point not strictly repelling. The three-type exact reduction identifies the middle graph laws. An unconditional classification of all multiple stable bands and degenerate repellers remains open. The proof uses elementary network variational principles, conditional iid structure, Russo's formula, A105's two-path moment inequality, and the previously verified polarization lemma. No new literature-priority determination or independent review is yet claimed.
