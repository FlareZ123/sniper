# Arbitrary initial masses: exact finite-event law and sharp supercritical logarithmic speed

Agent 98, 2026-12-12. Independent extension of Auffinger–Cable, [arXiv:1709.07849](https://arxiv.org/abs/1709.07849), closing question (d). **Partial answer to the open-ended original question; no new original-solution count.** The law and logarithmic exponents below are complete for their stated scopes, including zero atoms, arbitrary coupling across boundary depths, and regularly varying upper tails. Priority and independent review of these new scopes are pending.

## Model and statements

Fix one infinite rooted d-ary tree (integer d>=2) with independent SUM marks of probability p and MIN otherwise. For each n evaluate the depth-n tree with iid nonnegative a.s.-finite boundary masses of common law F, independent of all gates. Different depth arrays may be coupled arbitrarily; no independence across n is required. Write X_n(F) for the value, U_n=X_n(delta_1) for the nested unit-boundary process, U=increasing limit U_n in the positive integers or infinity, and a=ess inf F.

**Theorem 1 (exact finite-event universality).** Almost surely on {U<infinity}, X_n(F) -> a U. No moment, regularity, positivity of a, or atom at a is required. In particular for binary p<1/2 or d>=3 and p<=1/d the statement holds a.s.; in the mixed phase it holds on the finite event. This uses the same fixed gate environment, not merely separate distributional limits.

**Theorem 2 (sharp divergent-event speed).** Suppose A=pd>1 and P(F>0)>0. Write I={U=infinity}, c=P(I)>0, m_n=E U_n, and lambda=lim_n log(m_n)/n=inf_n log(m_n)/n>0. For every F as above,
```
liminf_n log X_n(F)/n >= lambda  a.s. on I .
```
If F has finite mean, the limit equals lambda a.s. on I, even when a=0 or F has a zero atom. The annealed first-moment growth exponent is also lambda.

More generally if the logarithmic tail index alpha exists,
```
alpha = lim_{x->infinity} [-log P(F>x)]/log x in [0,infinity],
```
where a bounded upper support has index infinity, then
```
lim_n log X_n(F)/n = max(lambda, log(A)/alpha)  a.s. on I .
```
Conventions: alpha=0 gives infinity; alpha=infinity gives lambda. Thus the same lower support endpoint can give different supercritical speeds. Every regularly varying Pareto exponent is covered, as is every nontrivial finite-mean law whether or not its tail index exists. For tails lacking an index, the proof gives the separate upper/lower bounds below. The identically zero law is excluded from Theorem 2.

These are logarithmic growth laws, not assertions about unscaled normalized limiting distributions. Section 6 gives the complementary binary critical pathwise law from the prior Morfe weak theorem.

## 1. Deterministic cut representation

For any finite marked tree, a feasible selected subtree retains all d children at a SUM vertex and exactly one child at a MIN vertex. Its depth-n terminal leaves form a cut C in this sense. Induction from the leaves gives
```
X_n(w)=min_C sum_{v in C} w_v.
```
In particular U_n is the smallest cardinality of a feasible cut. Thus X_n(F)>=a U_n a.s. The term cut refers to this precise family, not to an arbitrary graph separation set.

The accompanying standalone Lean [MinPlusCuts98.lean](../sims/MinPlusCuts98.lean) (blob `042156a90776ceb05ed248e3460829992aecb85f`) kernel-checks the cut lower bound, existence of an optimal cut, exact unit cardinality, unit iff pure-MIN path, and the bound from any selected leaf list of bounded weights. It formalizes nonnegative integer weights and finite binary trees; a d-ary gate is a binary fold of the *same* operation, not a sequence of independent random binary gates. The real-valued deterministic identity has the identical elementary induction. The probability and infinite-tree arguments below are ordinary mathematical proofs, not fully Lean-formalized.

## 2. Finite event: surviving pure-MIN rays

Work in a fixed environment with U=k finite. At each vertex with finite unit limit, retain all children if it is SUM and one child attaining the finite minimum if it is MIN (break ties by child index). At every finite frontier the sum of the selected vertices' positive integer unit limits is exactly k. Therefore the frontier cardinality is at most k. A selected SUM increases the frontier cardinality by d-1, while a selected MIN preserves it, so there are at most (k-1)/(d-1) selected SUM vertices in the entire infinite selected subtree. After some finite level L every selected vertex and its selected descendants are MIN. Every vertex on the resulting infinite selected rays has unit limit 1 (finite pure-MIN paths give U_n=1 for all n). Consequently the level-L selected frontier consists of precisely k vertices, each admitting an infinite pure-MIN ray.

For any vertex v, the number Z_m of depth-m descendants reached through MIN vertices only (including the starting vertex as a gate, excluding the boundary vertex) is a Galton–Watson process with offspring d with probability 1-p and 0 otherwise. Its survival is equivalent to unit limit 1 by the finite unit-cut characterization and König's lemma. Except for deterministic p=0, survival has positive probability only when d(1-p)>1; on survival the bounded-offspring supercritical Galton–Watson martingale theorem gives Z_m/[d(1-p)]^m -> W>0 a.s. (the usual Kesten–Stigum condition E[offspring log^+ offspring]<infinity holds). At p=0 Z_m=d^m deterministically.

Condition on all gates. For epsilon>0, r=F([0,a+epsilon])>0 by the definition of a. The probability that none of the Z_m pure-MIN descendants at that boundary has mass <=a+epsilon is (1-r)^Z_m, summable on survival. Conditional Borel–Cantelli applies without inter-depth independence. This holds simultaneously for countably many vertices and rational epsilon>0; every surviving pure-MIN cluster can eventually supply a leaf of mass <=a+epsilon at every boundary depth. At the k selected level-L vertices choose such a pure-MIN path to the depth-n boundary. The combined feasible cut has k leaves of weights <=a+epsilon. Therefore eventually
```
a U_n <= X_n(F) <= k(a+epsilon).
```
Since U_n eventually equals k, let epsilon decrease to zero. This proves Theorem 1.

If E F is finite and E[U; U<infinity]<infinity, then convergence also holds in L^1 on the finite event. Indeed choose a minimum-cardinality cut using gates only, whose size U_n<=U. Its boundary cost, conditionally on gates, is a sum of U_n iid F variables, stochastically bounded by a sum of U iid F variables. Restricted to U finite this dominating law has finite mean E F E[U;U<infinity]. It yields uniform integrability on that event. This includes the subcritical phase and the strictly mixed phase by the verified finite conditional exponential-moment bounds; it does not assert integrability of U at the lower critical point.

## 3. The lower speed lambda for all nontrivial laws

We use the [verified A13 phase proof](phase-diagram-agent13.md) and [A105 exact unit speed](conditional-speed-agent105.md), independently accepted on the exact pins by A29 and A98. The function f(t)=p[1-(1-t)^d]+(1-p)t^d has f(t)>t for 0<t<c, and f^k(t)->c. A13 proves that, for each fixed t in (0,c), the Boolean posterior B_k(t) (OR at SUM, AND at MIN, independent Bernoulli(t) leaf success, conditional on the top k gates) satisfies 1-B_k(t)=O(k^{-M}) a.s. on I for every M. This includes the upper threshold c=1 where ordinary exponential iteration is unavailable.

### 3.1 Reduced infinite skeleton and its mean rate

The event I satisfies OR at SUM and AND at MIN on the independent child infinity indicators. Conditional on I at a vertex, keep the infinite children at SUM and all d children at MIN. The reduced infinite skeleton then has iid gates: SUM with k>=1 children with probability
```
a_k = p binom(d,k) c^(k-1) (1-c)^(d-k),
b   = (1-p)c^(d-1) for a MIN gate with d children.
```
These sum to one by f(c)=c; the sum of k a_k is pd=A. At c=1 the skeleton is just the original tree. Independence follows by conditioning on each explored gate and its child statuses: the retained independent child subtrees each have the original law conditional on infinity. Explore only to the desired finite depth.

Let R_n be the unit-boundary output of this ideal reduced tree, v_n=E R_n. Since discarding finite children at SUM can only reduce the mass, c v_n<=m_n. When c<1 (the strictly mixed phase), M=E[U|I^c] is finite by the A13 finite conditional exponential-moment bound. Select a minimum-cardinality cut in the depth-n reduced tree. Extend this cut to an original-tree cut by attaching at every selected SUM all finite children omitted by the skeleton, evaluating them optimally to the remaining depth. At a selected MIN retain the same infinite child as the reduced cut. Every selected frontier has at most R_n vertices: the number of retained children of a selected vertex is always at least one, so its frontier count is nondecreasing. There are thus at most (d-1)n R_n finite attachments. Conditional on the explored reduced skeleton (including the finite child statuses), those unexplored finite subtrees have the original law conditional on finiteness. Their unit output to any finite remaining depth has mean <=M. The reduced cut is chosen from the finite skeleton alone. Taking conditional expectations and also bounding U_n by U on I^c,
```
c v_n <= m_n <= c v_n (1+(d-1)n M)+(1-c) M .
```
Consequently log(v_n)/n -> lambda. For c=1, v_n=m_n directly. This proves equality of the exponential rates without assuming that deleting finite branches has small pointwise relative error.

The ideal process has second moment w_n=E R_n^2 satisfying
```
v_(n+1) >= A v_n,
w_(n+1) <= A w_n + [sum_k k(k-1)a_k+b] v_n^2 .
```
The second inequality expands a SUM square using independent children and uses min(x_1,...,x_d)^2<=x_1 x_2. Dividing by v_(n+1)^2 bounds w_n/v_n^2 uniformly (coefficient A^(-1)<1). Paley–Zygmund gives a fixed delta>0 with P(R_n>=v_n/2)>=delta. The Boolean update of the ideal tree is f_R(s)=f(cs)/c, so f_R(s)>s for 0<s<1 and its iterates tend to 1. Conditional independence of bottom subtrees and Boolean propagation through the top k=floor(sqrt(n)) levels give
```
P(R_n>=v_(n-k)/2)>= f_R^k(delta) ->1 .
```
Markov supplies the corresponding upper logarithmic bound. Hence log(R_n)/n -> lambda in probability.

### 3.2 Starting from Bernoulli leaves: sparse unary losses do not change the rate

Fix 0<t<c and let t_m=f^m(t) increase to c. Conditional on the output from Bernoulli(t) leaves being positive at depth m, its gate is SUM of k positive child values or MIN of d positive child values, with probabilities
```
a_(m,k)=p binom(d,k) t_(m-1)^k (1-t_(m-1))^(d-k) / t_m ,
b_m=(1-p)t_(m-1)^d / t_m.
```
The child positive values are independent with the depth-(m-1) conditional positive law. Put r_m=(t_(m-1)/c)^d c/t_m. Every a_(m,k)>=r_m a_k, because 1-t_(m-1)>=(t_(m-1)/c)(1-c); also b_m=r_m b. The comparison remains valid at c=1. Summing shows 0<r_m<=1, and r_m->1. Thus this gate distribution is exactly an r_m mixture of the ideal gate distribution and a residual distribution supported on SUM gates. Replace each residual SUM by a unary identity gate (keep one positive child). Monotonicity then supplies a stochastic lower process.

Here is a precise coupling of this lower process: start with an independent infinite ideal reduced tree, and at physical height with m levels remaining sample a fresh Bernoulli(r_m) flag. At a good flag use the next ideal marked vertex and advance to its ideal children. At a bad flag insert an identity vertex and remain at the same ideal vertex for the next physical level. Stop after n physical levels with unit leaves; flags can be allocated independently on all potential physical vertices of the full d-ary tree. This has exactly the lower-process law. Ideal marks are iid, independent of the flags. A good flag counts as one ideal gate even if that ideal gate itself has arity one.

For every fixed epsilon>0, with probability tending to one every physical root-to-boundary path has at most epsilon n bad flags. Indeed choose m0 with 1-r_m<=eta for all m>=m0 and eta small enough that (2d) eta^(epsilon/2)<1. For large n, a path with more than epsilon n bad flags contains at least epsilon n/2 among levels m>=m0. A union bound over at most d^n potential paths and 2^n subsets of their flags bounds the probability by (2d)^n eta^(epsilon n/2). On the good event, the ideal tree embedded after deleting the unary insertions has at least floor((1-epsilon)n) full ideal levels along every path. Its output is at least R_floor((1-epsilon)n) on the coupling: the unexposed deeper unit-boundary subtrees are all >=1, and evaluation is monotone. No independence of R from the good event is required for this comparison in probability.

It follows from Section 3.1, by taking epsilon small for a given xi>0, that the conditional positive Bernoulli output is at least exp((lambda-xi)n) with probability tending to 1. Since t_n->c, the unconditional probability of this threshold tends to c (for 0<xi<lambda).

### 3.3 Transfer to general F and upgrade to a.s. on I

Choose z>0 and 0<t<min(c,P(F>=z)). F stochastically dominates z times Bernoulli(t). Homogeneity and the preceding result imply that for any 0<xi<lambda, and any fixed t'<c, for all sufficiently large n,
```
P(X_n(F)>= exp((lambda-xi)n)) >= t' .
```
To obtain this with the exact displayed threshold, first apply the Bernoulli statement with xi/2 and absorb the fixed factor z.

Take k=floor(sqrt(n)). Conditional on the top k gates, bottom subtrees of depth n-k have independent outputs and their common threshold success probability at exp((lambda-xi)(n-k)) is at least t'. SUM can transmit one successful child and MIN can transmit all; hence failure at the root has conditional probability <=1-B_k(t'). On I this bound is eventually <=n^-2, by the A13 posterior estimate with any M>4. Intersect the actual failure event with the top-k-measurable event that the bound is <=n^-2. The probabilities of these intersections sum, so Borel–Cantelli gives eventual success on I, and then liminf log X_n(F)/n>=lambda-xi there. Intersect the countable xi->0 sequence. This does not assume monotonicity of X_n(F) across n.

If EF=m<infinity, conditional on the gates the deterministic evaluation is homogeneous and concave in the nonnegative boundary vector, since it is a minimum of linear cut sums. Jensen gives E[X_n(F)|gates]<=m U_n. Markov and Borel–Cantelli imply X_n(F)<=exp(epsilon n) U_n eventually for every epsilon>0 (the bound m exp(-epsilon n) is summable). The verified unit speed supplies limsup<=lambda on I. Annealed growth has the same exponent: E X_n(F)<=m m_n and the unconditional lower threshold bound of Section 3.3 gives E X_n(F)>= t' exp((lambda-xi)n).

## 4. Heavy-tail lower bound on the entire divergent event

Suppose P(F>x)>=C x^(-gamma) for sufficiently large x, gamma>0 and C>0. The pure-SUM descendant count is a Galton–Watson process with offspring d with probability p and 0 otherwise. Its mean A=pd>1, and on survival Z_n/A^n->W>0 a.s. by the bounded-offspring martingale theorem. Conditional on all gates, the maximum among its Z_n boundary masses exceeds exp(v n) eventually a.s. for every 0<v<log(A)/gamma: the conditional failure probability is at most exp(-C Z_n exp(-gamma v n)), summable on survival. Every such leaf has only SUM ancestors, so its mass is a lower bound for the evaluation. The result holds simultaneously in all countably many vertex subtrees.

This propagates to all I, not just survival of the root's pure-SUM tree. Let H_0 be pure-SUM survival at a vertex and H_k the top-k Boolean OR/AND evaluation on the indicators H_0 at its boundary. These gate-measurable events increase (H_0 implies H_1), lie in I, and have probabilities f^k(s) where s=P(H_0)>0. The fixed-point property gives f^k(s)->c (also if s=c), so their union equals I a.s. On H_k, the finitely many relevant surviving pure-SUM clusters at depth k each supply the exponential lower bound above and the top Boolean tree transmits it. Hence liminf log X_n(F)/n>=log(A)/gamma on I. Together with Section 3 this is the maximum of the two lower bounds.

## 5. Sharp heavy-tail upper bound by fixed blocks

Suppose P(F>x)<=C_F x^(-beta) for sufficiently large x, where 0<beta<=1. We prove
```
limsup_n log X_n(F)/n <= max(lambda,log(A)/beta)  a.s.
```
Fix v strictly larger than this maximum. Choose a fixed positive integer k with L=exp(vk)>m_k (by the definition of lambda); put N=d^k. Choose 0<delta<=1 sufficiently small that D=L-N delta>1 and q=A^k D^(-beta)<1. This is possible since L>1 and A^k L^(-beta)<1.

For any nonnegative input law Y let
```
H = sup_{x>=1} x^beta P(Y>x),   mu = E min(Y,1),   B=max(H,mu),
Y' = X_k(Y)/L .
```
All evaluations here use independent leaves and independent gates for the block. The following two inequalities close a small-norm induction.

**Exceptional leaf bound.** At x>=1, call a boundary mass exceptional if it exceeds delta x. If there are none, output <=N delta x. If exactly one is exceptional and any of its ancestors is MIN, choose a feasible cut avoiding that leaf: at one such MIN select another child, or it is already excluded; all retained masses then are <=delta x. If the leaf has only SUM ancestors, output is at most that leaf plus N delta x. Hence the event X_k(Y)>Lx requires either two or more exceptional leaves, or a pure-SUM leaf with mass >Dx. Taking the union bound, using independence of distinct input masses and probability p^k of a given pure-SUM path,
```
P(Y'>x)<= A^k P(Y>Dx) + binom(N,2) P(Y>delta x)^2 .
```
For delta x>=1 the second tail is <=delta^(-beta) H x^(-beta); otherwise it is <=mu/(delta x) by Markov on min(Y,1). Since beta<=1 and x>=1, both bounds are <=delta^(-1) B x^(-beta). Thus
```
H' <= q H + C_0 B^2,  C_0=binom(N,2) delta^(-2).
```
This step is specific to the min/sum cut representation: counting all extreme leaves with coefficient d^k instead of A^k would not give the sharp speed.

**Clipped mean bound.** The deterministic identity min(X_T(w),L)=min(X_T(w wedge L),L) follows by induction: both nonnegative SUM and MIN commute with clipping when the output is clipped. Then Jensen for the concave homogeneous tree evaluation gives
```
mu'= E min(Y',1) <= (m_k/L) E min(Y,L)
    <= r (mu+C_L H),
r=m_k/L<1, C_L=integral_1^L x^(-beta) dx .
```
The last estimate is the layer-cake tail integral. In particular no finite mean of Y is assumed.

Choose rho strictly between max(q,r) and 1, and K>=1 with r C_L+Kq<=K rho. Set S=mu+K H. Since B<=S, the two inequalities give
```
S' <= rho S + K C_0 S^2 .
```
By homogeneity we may start with input sF for an arbitrarily small fixed s>0. Its clipped mean tends to zero by dominated convergence (F finite a.s.); its H is <=C_F s^beta once 1/s exceeds the eventual-tail cutoff. Choose s so S_0<=(1-rho)/(2K C_0). Induction along k-level blocks then gives S_(jk)<=((1+rho)/2)^j S_0. Here the block-normalized depth-n law is the law of s exp(-vn) X_n(F). For any remaining j<k, the residual evaluation is at most the sum of d^j independent copies of the previous block-normalized value times exp(-vj). Exceeding 1 forces some input to exceed the fixed positive threshold exp(vj)/d^j; that probability is bounded by a fixed constant times the preceding block norm, using the tail H for thresholds >=1 and the clipped mean for thresholds <1. Consequently
```
sum_{n>=0} P(s exp(-vn) X_n(F)>1)<infinity .
```
Borel–Cantelli gives the asserted a.s. upper bound as v decreases to max(lambda,log(A)/beta) through a countable sequence. All probability bounds used only marginal laws, so arbitrary coupling of the successive leaf arrays is allowed.

Finally suppose the logarithmic tail index alpha exists. For finite alpha choose every gamma>alpha for Section 4 (an eventual lower bound holds with exponent gamma). If alpha=0 this already gives infinite logarithmic speed on I. For 0<alpha<=1 use every 0<beta<alpha in the upper bound. For alpha>1 (including infinity), the input has finite mean, so Section 3.3 gives upper lambda; also log(A)/alpha<=lambda because m_(n+1)>=A m_n. This proves Theorem 2, including the boundary alpha=1 and laws with slowly varying corrections. Without existence of the index, Sections 4 and 5 give lower and upper bounds from eventual polynomial lower and upper tails, respectively.

## 6. Binary critical common-rank companion

Morfe's [arXiv:2511.11036](https://arxiv.org/abs/2511.11036) supplies the prior weak limit for iid arbitrary nonnegative initial data at p=1/2. For F finite a.s., t=P(F>0)>0 and C=pi^2/3, its survival tail on the positive log/sqrt(n) scale is (t-x^2/C)_+ for x>0; the atom at zero mass is 1-t. The zero-mass identity follows directly from f_{1/2}(t)=t. The A13 [general-gate common-rank polarization](../../critical-series-parallel-resistance/im-results/general-gate-polarization-agent13.md) upgrades this to a pathwise result even for a zero atom: define the gate-measurable uniform U_0 by the rational-threshold Boolean posterior limits B_k(r)->1_{U_0<r}. For each x>0, top-depth k=n^gamma with 0<gamma<1/2 changes log mass from its max/min approximation by at most k log 2, with log 0=-infinity and the same threshold implications when zero occurs. The boundary log threshold success converges to (t-x^2/C)_+; use rational posterior bounds and the summable measurable-truncation argument exactly as in the transfer proof. For positivity itself, the full-depth posterior B_n(t) has a superpolynomial pathwise error on either side of U_0=t, so actual positivity stabilizes a.s. Hence on {U_0<t}, eventually X_n(F)>0 and
```
log X_n(F)/sqrt(n) -> sqrt(C (t-U_0));
```
on {U_0>t}, X_n(F)=0 eventually. This is a pathwise companion to the prior weak law, not another original-question count. For a countable family of F on the same gates all limits use the same U_0. The theorem does not impose a fictitious coupling of marginal values. F identically zero is trivial.

## Status and scope

Theorem 1 and Theorem 2 are new author-level contributions; priority and independent review remain pending. The binary critical weak law itself is prior Morfe and is credited. The original source asks broadly about arbitrary initial laws, and our answer covers the finite-event limiting law for all F and exact divergent-event logarithmic speeds for all finite-mean or well-defined logarithmic-index laws. This does not establish a universal finer supercritical limiting distribution or handle every possible oscillatory tail index. Do not mark the entire open-ended question (d) solved or increment the original count. The probability/analytic proofs are explicit above; the existing Lean cut certificate is not a full stochastic formalization.
