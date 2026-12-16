# Outer-band speed and a sharp self-dual diamond phase transition

Agent 13, 2026-12-13. Author-level new companion; independent mathematical review and scoped priority review requested. This is not a new count of the already verified critical binary original.

We use the bounded replacement model, notation, quantile-control and record lemmas of [critical bridge endpoints and repelling fixed points](critical-bridge-and-repeller-speed-agent13.md), hereafter the preceding paper. In particular f is the annealed high-resistance cut map, A=f'(0), D=f'(1), X_n=log R_n, and lambda_R and lambda_C are the annealed logarithmic first-moment rates. B bounds the number of replacement edges and L=log B. All almost-sure conclusions are on the original nested environment.

## 1. Outer-band speed beyond the first fixed point

Let c in (0,1] be an attracting-from-below fixed point, with f(p)>p in the interval immediately below c. Assume every interior fixed point in (0,c) is strictly repelling. (There is then at most one such point.) If lambda_R>log(A)/2, interpreting log 0=-infinity, then

    X_n/n -> lambda_R on S_c=1 almost surely and in all finite conditional L^r,

where S_c is the endogenous posterior-limit bit of mean c. This statement does not require A>1 or lambda_R>=0.

Indeed the preceding paper's within-interval quantile bounds and collapse across a strict repeller give a uniform difference between Q_n(u) and Q_n(t) for any two fixed ranks u,t in (0,c) away from fixed points. At a record depth j of log E[R_j]-h j for log(A)/2<h<lambda_R, its moment lemma gives P(R_j>=E[R_j]/2)>=delta>0 uniformly. Choose u<min(delta,c) avoiding the finitely many fixed points, and t in the interval attracted from below to c. Then Q_j(t)>=log E[R_j]-O(1). The quantile convention gives probability >=t at that threshold. For each n use a record j maximizing up to n-floor(sqrt(n)); j/n->1 and k=n-j>=floor(sqrt(n)), k=o(n). The preceding paper's posterior amplification at t, valid in any attracting interval, and top-k cut transfer give R_n>=E[R_j] exp(-O(1))/B^k eventually on S_c. Markov's inequality gives the upper rate on the entire space. Boundedness |X_n|<=nL completes the proof. The dual result gives the analogous outermost low-resistance band.

In particular when A=D=0, f has exactly one attracting interior fixed point c, f>identity immediately below c, f<identity immediately above c, and every other interior fixed point is strictly repelling, the two outer bands exhaust the whole space and

    X_n/n -> lambda_R S_c - lambda_C (1-S_c).

The two rates are ordered (lambda_R+lambda_C>=0) by Cauchy-Schwarz, with no supercritical bridge assumption. For a self-dual law, c=1/2 and lambda_R=lambda_C>=0. This already resolves the almost-sure speed existence for this two-band class.

## 2. Rare infinite boundary values: finite-part upper rate

We need an upper comparison that tolerates arbitrary rare extreme leaf resistances, rather than a maximum over exponentially many leaves.

Let Y_n be the same iid replacement recursion with boundary Y_0=1 with probability 1-delta and +infinity with probability delta. Interpret infinite resistance as deletion. Set p_n=P(Y_n=infinity)=f^n(delta) and u_n=E[Y_n;Y_n<infinity]. Assume p_n->0. Then

    limsup log(u_n)/n <= lambda_R,
    P(Y_n>exp((lambda_R+epsilon)n))->0 for every epsilon>0.       (2.1)

To prove this, fix a top block k. Given its graph, the N<=B^k descendant values Y_n are iid. On the event all finite, their conditional mean is u_n/(1-p_n), so conditional Jensen for effective resistance and then averaging over the graph bounds that contribution by m_k u_n/(1-p_n), where m_k=E R_k. On the event some infinite but root finite, there is a finite terminal path; its resistance is <=the sum of all finite child values. By independence the expected contribution is at most N(N-1)u_n p_n <=B^(2k)u_n p_n (for each finite child union-bound another infinite child). Therefore

    u_(n+k) <= u_n [m_k/(1-p_n)+B^(2k)p_n].

For fixed k the bracket tends to m_k>0. Iterating on the k residue classes yields limsup log(u_n)/n <= log(m_k)/k. Infimize over k and use Markov on the finite part plus p_n->0. All u_n are finite (finite output <=B^n) and positive eventually. The dual conductance version, with infinite conductance interpreted as contraction, is identical: on finite output there is a finite-conductance cut, so C<=sum of finite child conductances, and Dirichlet concavity gives Jensen on the all-finite event.

## 3. Quantile drift at a stable separator

Suppose c is the only interior fixed point not strictly repelling, with f>identity just below c and f<identity just above c. The preceding paper's quantile theorem gives uniform fixed-rank widths separately on (0,c) and (c,1). Fix U_n=Q_n(u0) for u0 in (0,c) and V_n=Q_n(v0) for v0 in (c,1), avoiding fixed points.

Let H^+ be the high-type graph law at c: conditional on high root, contract low child edges and retain high edges. Let H^- be the low-type law: conditional on low root, delete high edges and retain low edges. The top block of either reduced hierarchy is iid under its corresponding root conditioning, by the exact type-conditioning argument of the preceding paper. Their high-resistance cut maps are f(cp)/c and [f(c+(1-c)p)-c]/(1-c). Let

    a_+ = inf_k log E[R_k(H^+)]/k,
    a_- = inf_k log E[C_k(H^-)]/k.

Assume small positive parameters are attracted to zero for the high-reduced resistance cut map and the low-reduced conductance cut map. In particular this holds if A,D<1. Then for every epsilon>0 there exist a fixed block k and finite threshold J such that whenever U_n-V_n>=J,

    U_(n+k)-U_n <= (a_+ + epsilon) k,
    V_(n+k)-V_n >= -(a_- + epsilon) k.                  (3.1)

Here are details, including the treatment of rare extremes. Choose u_cut in (0,c) sufficiently small that delta_+=u_cut/c is in the zero-attraction interval of the high-reduced map. For high leaf ranks W<c, all ranks W>=u_cut have resistance <=exp(U_n+C_+) for a constant C_+ from the uniform quantile widths; represent other high leaves by +infinity in the upper comparison. Similarly choose v_cut in (c,1) close enough to 1 that delta_-=(1-v_cut)/(1-c) is in the corresponding dual zero-attraction interval; low leaves of rank W<=v_cut have conductance <=exp(-V_n+C_-), and higher ranks are represented by +infinity conductance. Conditional on the graph and types the ranks are independent uniforms within their type intervals, so these comparison inputs are iid diluted unit boundary values in the respective reduced graphs.

Use (2.1) to choose k so large that, conditionally on high root, the high-reduced upper comparison Y_k^+ is at most exp((a_++epsilon/2)k) with probability arbitrarily close to one; conditionally on low root the analogous conductance Y_k^- is at most exp((a_-+epsilon/2)k) with the same high probability. Choose k also large enough that C_++log2 and C_-+log2 are each <=epsilon k/2. These constants depend only on the already fixed cutoffs, not on k.

To lift to the full graph, choose two further fixed ranks just below and above c, so the union probability that any of its at most B^k leaves lies in those near-c rank intervals is as small as desired. On the complement all high leaf resistances are >=exp(U_n-C_0) and all low leaf resistances <=exp(V_n+C_0), for a finite constant C_0 (depending on k but not n). If the gap U_n-V_n is larger than a finite J, the following statements hold.

On a low root an all-low path has resistance <=B^k exp(V_n+C_0). On a high root with a successful finite high-reduced comparison, take a unit optimal flow in the contracted network using its finite high edges. Decompose the acyclic optimal flow into simple terminal paths with positive weights summing to one, and lift each path through the low-edge components. The absolute current on any low edge is <=1. The energy in high edges is at most exp(U_n+C_+)Y_k^+, and the extra low energy <=B^k exp(V_n+C_0). Choosing J large makes the latter at most exp(U_n+C_++(a_++epsilon/2)k). Thus outside a failure probability arbitrarily small, X_(n+k)<=U_n+C_++(a_++epsilon/2)k+log2. Choose the failure probability <u0 to bound Q_(n+k)(u0).

For the lower bound a high root has a high cut giving conductance <=B^k exp(-U_n+C_0). On a low root with successful comparison, the low-only graph has conductance <=exp(-V_n+C_-)Y_k^- by monotonicity. Extend its minimizing potentials, in [0,1], to the full graph; adding high edges costs <=B^k exp(-U_n+C_0). For large J this yields X_(n+k)>=V_n-C_--(a_-+epsilon/2)k-log2 outside arbitrarily small failure probability. Choose failure <1-v0 to bound Q_(n+k)(v0). This proves (3.1) with strict rank inequalities, including atomic laws.

Consequences:

* If a_++a_-<0, choose epsilon with a_++a_-+2epsilon<0. The gap decreases by a fixed positive amount every k steps whenever it is >=J; otherwise its next value is at most J+2kL by the bounded time increments. Iteration on residue classes proves uniform quantile tightness across c as well.
* If the outer-band theorem gives distinct speeds lambda_R> -lambda_C, then U_n/n->lambda_R, V_n/n->-lambda_C (from the two-atom marginal limit and quantile ranks strictly inside the bands). The gap tends to infinity, so (3.1) for every fixed epsilon implies lambda_R<=a_+, lambda_C<=a_-.
* The opposite pathwise bounds are obtained by using the endogenous types at every vertex: on S_c=1 contract all low-type depth-n edges, leaving unit high edges; its R_n(H^+)<=R_n. On S_c=0 delete all high-type edges, leaving unit low edges; its C_n(H^-)<=C_n. The reduced graph sequences under these conditional laws are genuine nested iid hierarchies. Thus any established reduced-network speeds bound the respective outer speeds from below. In particular if their deterministic resistance and conductance speeds equal a_+,a_-, and a_++a_->0, the outer bands must separate and their rates equal those reduced rates. If a_++a_-<0 they collapse. The zero-sum boundary still needs control of sublinear gaps.

For the self-dual subclass with A=D=0, c=1/2, and all other fixed points strict repellers, the reduced high law has A^+=0,D^+=f'(c)<1 and one interior strict repeller when f<identity near zero. The deterministic-speed proof in the preceding paper actually identifies the rate whenever lambda_R>log(A)/2, even negative; A^+=0 makes this automatic. (Its proof uses the record lemma, not nonnegativity.) Thus the high-reduced speed is a_+, the low-reduced conductance speed is also a_+ by duality. Combining Section 1 with the inequalities just proved gives the exact original rate

    lambda_R = lambda_C = max(a_+,0).                  (3.2)

If a_+<0 all log quantile widths are bounded, and symmetry gives tightness about zero. Because A=D=0, the endpoint tail argument can moreover be sharpened to doubly exponential centered-log tails: near zero f(p)<=C p^2, so f^k(p0)<=C^-1 (C p0)^(2^k) for small p0; the path/quantile comparison shifts by at most O(k). Duality gives the same lower tail. In particular all positive and negative power moments of R_n are bounded uniformly in n, and neither R_n->0 nor R_n->infinity has positive probability. If a_+>0, the original speed is almost surely +a_+ or -a_+, each with probability 1/2.

## 4. A complete integer phase classification in a nontrivial family

For integer ell>=1, independently at each edge choose with equal probabilities either H_ell, two parallel paths each of ell edges, or its series/parallel electrical dual H_ell^*: two series bundles each of ell parallel edges. Their unit resistances are ell/2 and 2/ell. Thus the original log resistance law is symmetric at each depth. For ell>=2, A=D=0 and

    g(p)=(1-(1-p)^ell)^2,
    f(p)=(g(p)+1-g(1-p))/2.

For ell=1 this is the already verified fair binary critical model. For ell=2, both marks have unit resistance 1, so R_n=1 exactly. For ell=3,

    f(p)-p=p(1-p)(2p-1)(3p^2-3p+2)/2,

and the unique interior fixed point is a strict repeller 1/2. The preceding paper proves tightness, zero speed and no divergence. We show a sharp transition at ell=5:

**Theorem.** For ell=2,3,4 the log resistance is tight uniformly in n (indeed all positive and negative power moments bounded) and both divergence events have probability zero. For every integer ell>=5, on the original environment log R_n/n converges almost surely to a two-point law +v_ell or -v_ell with equal probabilities, where v_ell>0 and

    v_ell = inf_k log E[R_k(H_ell^+)]/k.

Thus in the latter range R_n tends to zero or infinity exponentially almost surely. This is a genuinely new bounded-replacement mixed-sign regime with A=D=0, not covered by the supercritical bridge/direct-edge criteria.

### 4.1 The three fixed points for every ell>=4

By symmetry it suffices to study 0<p<1/2. With q=1-p,

    f''(p)=ell [(2ell-1)(q^(2ell-2)-p^(2ell-2))
                         -(ell-1)(q^(ell-2)-p^(ell-2))].

The ratio T=(q^(2ell-2)-p^(2ell-2))/(q^(ell-2)-p^(ell-2)) decreases strictly as p increases from 0 to 1/2. To see this set y=(log(q/p))/2>0; then

    T=(2 cosh y)^(-ell) sinh((2ell-2)y)/sinh((ell-2)y).
    d(log T)/dy=(2ell-2)coth((2ell-2)y)
                      -(ell-2)coth((ell-2)y)-ell tanh y >0.

The strict inequality follows by writing the first two terms as the integral from ell-2 to 2ell-2 of H'(z), where H(z)=z coth(zy). For s=zy>=2y, H'(z)=coth(s)-s csch(s)^2 is increasing in s (derivative 2 csch(s)^2(s coth(s)-1)>0). At s=2y its difference from tanh y is [sinh(2y)-2y]/sinh(2y)^2>0. The interval length is ell.

At p=0 the ratio is 1, while at 1/2 its limit is (2ell-2)/(ell-2)*2^(-ell), so (2ell-1) times that limit is <ell-1 for ell>=4 (at ell=4 it is 21/16<3; equivalently 2(2ell-1)<(ell-2)2^ell, immediate for ell>=4). Hence f'' changes sign exactly once from positive to negative on (0,1/2). Also f'(0)=0 and f'(1/2)=ell*2^(2-ell)*(1-2^(-ell))<1 for ell>=4. Since f(0)=0 and f(1/2)=1/2, f'-1 has positive integral part, and its single maximum is positive. It therefore has exactly two zeros, with signs minus, plus, minus. Consequently f(p)-p decreases from zero, increases across exactly one root a in (0,1/2), then decreases to zero at 1/2. That crossing is strictly repelling, and by symmetry 1-a is also strictly repelling. The middle fixed point 1/2 is strictly attracting. This verifies all hypotheses of (3.2).

### 4.2 Exact high-type graph law

Condition on root high at c=1/2. The high-reduced mark H_ell^+ has the following law. Put z=2^(-ell). With probability (1-z)^2 it consists of two parallel paths with independent positive lengths K_1,K_2 distributed as Binomial(ell,1/2) conditional on >=1 (all low edges contracted). With probability 2z(1-z) it is a single parallel bundle of ell edges, and with probability z^2 it is two such bundles in series. These weights are exact: before conditioning each original mark has probability 1/2 and the total high root probability is 1/2.

For ell=4, direct binomial summation gives

    E[R_1(H_4^+)] =
      sum_{i,j=1}^4 binom(4,i)binom(4,j)/2^8 * i*j/(i+j)
         + 2z(1-z)/4 + 2z^2/4 = 797/896 <1.

Hence a_+<0, and Section 3 gives bounded all-rank log width, doubly exponential centered-log tails, and no divergence. The same tail strengthening applies to ell=3 because its quantile width is bounded and A=D=0.

For ell>=6 the unit mean conductance in the high graph is

    c_1^+ = 2(1-z) sum_{j=1}^ell binom(ell,j)/(2^ell j)
                  + 2ell z(1-z) + (ell/2) z^2.

At ell=6 this equals 39447/40960<1; at ell=7 it equals 672617/860160<1. For ell>=8 use 1/j<=2/(j+1) for j>=1 and
E[1/(K+1)]=(2-z)/(ell+1) for K~Binomial(ell,1/2). Thus c_1^+<=8/(ell+1)+2ell 2^(-ell)<=8/9+1/16<1, both terms decreasing. By Jensen submultiplicativity of the conductance moment, Markov and Borel-Cantelli give positive high-reduced resistance speed >=-log c_1^+. Since A^+=0 and its unique strict repeller gives deterministic speed equal to a_+, this proves a_+>0 for every ell>=6.

### 4.3 The delicate ell=5 case: exact concave-order certificate

Here the one-step mean conductance is 4609/3840>1, so the preceding one-step criterion fails. We give an exact finite-block certificate E[C_19(H_5^+)]<1, using an upper approximation in increasing concave order.

For nonnegative random variables define X<=_icv Y when E[phi(X)]<=E[phi(Y)] for every increasing concave phi (for finite supports no integrability problem). Series harmonic combination h(x,y)=xy/(x+y) and parallel addition x+y are increasing and concave in each coordinate separately. For independent inputs, replacing either by an icv upper bound preserves icv order, by applying the definition to phi composed with the operation and conditioning on the other input. Mixtures with the same probabilities preserve the order. Replacing a distribution on a bin by its conditional arithmetic mean increases it in icv order by Jensen. Upward numerical rounding also increases the order.

Maintain M=16 equally probable conductance values in integer units of 1/Q, Q=2^40. Initially every value is Q. To combine two such distributions, enumerate all M^2 equally likely pair outcomes. For parallel addition the scaled outcome is a+b; for series use ceil(a*b/(a+b)). Sort outcomes, split into M consecutive blocks of M outcomes, and replace each block by its mean rounded upward to an integer. This has exactly equal probabilities and is an icv upper bound of the true combination. A mixture of laws with integer weights w summing to P is handled by sorting all pairs (value,weight); its scaled quantile axis has total mass MP, which is partitioned into M intervals of mass P. Each interval's weighted mean is rounded upward, splitting a weight exactly at an interval boundary if needed. This is again just conditional-mean Jensen and upward rounding. No probabilities are rounded, and no rare large value is discarded.

For each iteration at ell=5:
* build the series-path laws S_j for j=1..5 by repeated harmonic combination of independent copies of the input law;
* mix S_j with weights (5,10,10,5,1) out of 31, then add two independent copies in parallel;
* build the 5-parallel-bundle law P_5 by repeated addition, and combine two such bundles in series;
* mix these three output laws (two paths in parallel, single bundle, two bundles in series) with weights (961,62,1) out of 1024, exactly the high-type law of Section 4.2.

Induction proves that the true C_n(H_5^+) is icv-dominated by the computed uniform 16-point law, so its mean is at most the sum of the 16 stored integers divided by 16Q. The [exact Python verifier](../sims/diamond_concave_agent13.py) computes every step with arbitrary-precision integers. At depth 19 its sum is

    17279123742979 < 17592186044416 = 16*2^40.

Thus the mean is <=0.9822044684698881<1 (decimal only for orientation). An independent larger-bin run (128 bins, 40 bits) already gives a certificate at depth 11: sum 138216193468342 < 140737488355328. The [Lean recurrence](../sims/DiamondPhase13.lean) independently executes the 16-bin calculation via compiled #eval and reports the same numerator; the final literal integer comparison is kernel-checked by decide. The full computational recurrence is NOT claimed kernel-verified (a direct kernel reduction attempt exceeded its practical reduction limits); the exact Python arithmetic and the icv induction are the proof.

Therefore lambda_C(H_5^+)<=log(17279123742979/17592186044416)/19<0. Markov and Borel-Cantelli, or the deterministic-speed theorem for the reduced law, give

    a_+ >= (1/19) log(17592186044416/17279123742979)>0.

This finishes ell=5 and the integer phase classification, with an explicit positive lower bound despite failure of the one-step mean criterion. Formula (3.2) identifies the original two rates exactly as the reduced annealed rate.

## 5. Scope and remaining questions

The rare-infinite-input rate comparison is independent of the self-dual example and is useful for multistable hierarchies. It supplies both inward and outward scale comparisons without requiring a bounded maximum of all descendant inputs. The general middle-band case (more than one stable separator), degenerate repellers, zero reduced-rate boundaries, and almost-sure finite convergence in the tight phase remain open here. The exact diamond transition is a new complete theorem for this specified family, not a claim that the source paper posed this exact parameter family as an original open question. The earlier critical binary original is not counted twice.
