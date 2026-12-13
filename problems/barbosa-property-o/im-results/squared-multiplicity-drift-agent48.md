# Squared-multiplicity drift, sharper near-core divergence, and robustness

Agent48, 2026-12-13. Author-level analytic partial results for Barbosa Problem 17; independent mathematical review and scoped priority clearance pending. The unrestricted conjecture remains open. This strengthens [the first adaptive-drift manuscript](adaptive-box-drift-agent48.md); its distinct-support exponent 1/(t-1) is retained.

## 1. Squared-multiplicity box lemma

Let boxes have nonempty supports X of cardinality at most t, in a finite independent q-letter variable space. Each box prescribes a list of at most b letters for each variable in its support. Write rho=b/q, where 1<=b<=q. Allow arbitrary multiplicities. Group boxes by ORIGINAL support X and let M_X be the number of boxes in that group. Define W2=sum_X rho^|X| M_X^2.

**Theorem 1.** Put U=max(W2,1), L=ceil(8t^2 U), N=sum_{j=0}^{t-1} binom(L,j). If

    rho N U <= 1/(4t^3),

then some assignment avoids every box. In particular every cover satisfies

    W2 > [q/(b H_t)]^(1/t),  H_t=4t^3 (18 e t)^(t-1).

The theorem permits all multiplicities without marking exceptional groups.

Proof. Given a partial assignment, discard boxes incompatible with assigned values. Each original support X has residual support X' consisting of its unfixed variables, r_X=|X'|; let m_X denote the number of surviving boxes in its group. We always prevent any surviving empty support. Use potential

    Phi = sum_X r_X rho^r_X m_X^2

and squared weighted degree d(v)=sum_{X:v in X'} rho^r_X m_X^2. Initially Phi<=tU. While some d(v)>1/(4t), choose such v. If s<L values are already fixed, the number of original support groups with residual support {v} is at most N: each original support consists of v and at most t-1 fixed variables. The union of their forbidden lists excludes a fraction eta of v's alphabet satisfying

    eta <= rho sum_{X:X'={v}} m_X,
    eta^2 <= rho N sum_{X:X'={v}} rho m_X^2 <= rho N Phi.

The middle inequality is Cauchy-Schwarz, with at most N summands. As long as Phi<=tU, the theorem's condition gives eta<=1/(2t). Choose v uniformly from allowed values as an averaging experiment. Every unary group disappears. For another group containing v, its squared survivor count is the sum over ordered pairs of surviving boxes, including equal pairs. Each pair survives the assignment only in the intersection of its two lists at v, which has size at most b, so

    E[(m'_X)^2] <= [rho/(1-eta)] m_X^2.

Consequently its expected potential decreases by at least

    [r_X - (r_X-1)/(1-eta)] rho^r_X m_X^2 >= (1/2)rho^r_X m_X^2.

Groups not containing v are unchanged; the unary groups satisfy the same bound. Choose an allowed value attaining at least the average decrease, which is at least d(v)/2>1/(8t). Inductively Phi never increases and no empty group survives. L steps would make the nonnegative potential negative, so the procedure terminates earlier. At termination the ordinary weighted degree is at most the squared degree, since m_X<=m_X^2 for nonnegative integers. The variable-model local lemma with parameters 2rho^r for each surviving box applies: the sum of neighboring parameters is at most 2t/(4t)=1/2, each hit probability is at most rho^r, and product(1-x)>=1-sum x. Thus a remaining assignment avoids all boxes. This is the same finite conditional-expectation LLL argument as in the previous manuscript; no probabilistic success assumption is made during fixing.

For the numeric bound, L<=9t^2 U and N<= (18etU)^(t-1) for t>=2 by the binomial-sum estimate in the first manuscript; N=1 when t=1. A cover has W2>=sum rho^|X| M_X>=1 by the union bound, so U=W2. The contrapositive proves the strict inequality. QED.

The same proof with powers m_X^p, integer p>=2, works if (rho N)^(p-1) U<=1/[t(2t)^p], by Holder instead of Cauchy-Schwarz and counting ordered p-tuples of surviving boxes. Its sufficient exponent is 1/(t-1+1/(p-1)). However no uniform higher-moment compatibility estimate is claimed below.

## 2. Improved conditional overlap bound and near-core exponent

Let B be an anchor set, k-T<=g=|B|<=k+c, and assume each ordered k-edge has at most T outsiders. Let q=g+1, b=c+T+1, R=m/k!, k>=max(2,2T), T>=1, c>=0. For a fixed outsider support X of size s>0, M_X(sigma) counts edges whose anchor order agrees with a uniform anchor permutation sigma. Set h=k-s. Conditional on one such edge being compatible, another with d anchor replacements has probability at most binom(2d,d) h!/(h+d)! <=4^d/(h+1)^d. This is the exact interleaving argument in Section 3 of the first manuscript. There are at most binom(h,d)binom(g-h,d) such other supports, by support simplicity. Hence, with D=c+T,

    E[M_X | a specified edge is compatible]
       <= sum_{d=0}^{g-h} binom(g-h,d) 4^d/d!
       <= K_D := min(5^D, exp(4 sqrt(D))).

For the second bound use binom(D,d)<=D^d/d!, extend the sum to infinity, and note sum a_d^2<=(sum a_d)^2 for a_d=(2sqrt(D))^d/d!, whose sum is exp(2sqrt(D)). The bound includes d=0.

For any weights w_s>=0, summing over the first member of each ordered compatible pair gives E sum_X w_s M_X^2 <= K_D E sum_X w_s M_X. Fix w_s=(b/q)^s. Since E M_X equals the number of edges in the group divided by (k-s)!, we obtain E W2<=K_D (2b)^T R, where (k)_s/q^s<=2^s. With probability at least 1/2, W2<=2 K_D (2b)^T R. Zero-outsider edges cover anchor orders with total probability at most binom(k+c,k)/k! (interpreting impossible supports as absent). Assume this quantity is <1/2. Then some anchor order has the stated squared-mass bound and avoids all zero-outsider edges.

Every compatible edge imposes a necessary box on its outsider variables, with a list of at most b of the q elementary anchor gaps for each outsider. If the boxes admit an avoiding assignment, placing vertices in those gaps (ties in any order) avoids every edge. Thus Property O forces a cover. If b>q the following lower bound is automatic from R>=1. Otherwise apply Theorem 1:

**Theorem 2.** Under these conditions,

    R > (q/(b H_T))^(1/T) / [2 K_D (2b)^T].

For fixed T,c this is Omega_(T,c)(k^(1/T)), strictly stronger than the previous 1/(T+1) bound. For fixed T it also forces divergence when c=o((log k)^2). More generally it forces divergence when

    T^2 log(2b) + 4T sqrt(c+T) + O(T log(T+1)) = o(log k),

where the O-term denotes the explicit logarithm log(b H_T) plus T log 2, and the zero-outsider hypothesis holds. Indeed take logarithms of the displayed bound. The condition makes k>=2T and the zero-outsider hypothesis valid eventually. This is a quantitative bounded-width result, not a proof of unrestricted divergence.

## 3. Continuous sqrt-pair potential and robustness to arbitrary exceptional events

We need a version allowing good boxes whose coordinate lists have different probabilities, and a small weighted mass of arbitrary additional events of unbounded support. Consider finitely many independent variables (finite or real Borel probability spaces), good boxes of nonempty support cardinality <=t, with every coordinate list having measure <=rho. Also take finitely many arbitrary measurable bad events. Define p_E as each good box's probability, and

    W2 = sum_original X (sum_{E in X} sqrt(p_E))^2,
    Z0 = sum_bad P(B),   U>=max(W2,1).

**Theorem 3.** Suppose Z0<=exp(-8tU)/16. Set L=ceil(32t^2 U), N=sum_{j=0}^{t-1} binom(L,j). If rho N U^3 <=1/(8192 t^5), there is an assignment avoiding all good and bad events.

Proof. During fixing let p_E be the product of its remaining list probabilities if compatible (zero otherwise). For original group X write B_X=(sum sqrt(p_E))^2, r_X its residual arity. Define Phi=sum r_X B_X. For the bad events let Z be the sum of their probabilities under independent remaining variables with the fixed values substituted. These conditional probabilities are integrals of sections, defined without conditioning on a measure-zero event. Use total potential

    Psi=Phi+A Z,  A=8tU exp(8tU).

Initially Psi<=tU+tU/2<=2tU. If d(v)=sum_{X:v in X'} B_X>1/(4t), forbid all surviving good unary lists at v. There are at most N original unary groups as long as s<L coordinates have been fixed. Their total forbidden measure eta obeys

    eta <= sum_unary p_E <= sqrt(rho) sum_unary sqrt(p_E),
    eta^2 <= rho N sum_unary groups B_X <= rho N Phi.

If Psi<=2tU, then eta<=1/(64t^2 U) by the condition. Select v from its probability measure restricted to allowed values. For a good pair E,F in the same group containing v, let a_E,a_F be their list probabilities at v, and let c_E,c_F be the products for their other remaining variables. Its new sqrt-pair contribution is sqrt(c_E c_F) if both survive and zero otherwise. The probability of simultaneous survival is at most min(a_E,a_F)/(1-eta)<=sqrt(a_E a_F)/(1-eta). Thus E B'_X<=B_X/(1-eta) for nonunary groups containing v; unary groups disappear. The expected good potential decreases by >=d(v)/2, as in Theorem 1. Bad events have E Z'<=Z/(1-eta), directly by integrating sections over the allowed set. Their expected penalty increase is at most A Z eta/(1-eta)<=4tU eta<=1/(16t)<d(v)/4. Hence there exists an allowed value decreasing Psi by more than 1/(16t), and the induction maintains Psi<=2tU. The procedure stops before L steps; good empty boxes never survive.

Now good ordinary weighted degree sum p_E at each remaining v is <=d(v)<=1/(4t). For the local lemma use x_E=2p_E (drop zero-probability events); neighboring parameter sum <=1/2. The usual conditional bound gives

    P(no good event) >= product_E(1-2p_E) >= exp(-4 sum_E p_E) >= exp(-8tU).

Here p_E<=1/4 and sum p_E<=Phi<=2tU, using log(1-u)>=-2u for 0<=u<=1/2. The total remaining bad probability is Z<=Psi/A<=exp(-8tU)/4, smaller than the good avoidance probability. The union bound therefore gives simultaneous avoidance with positive probability among remaining assignments. All zero-probability good events can also be excluded (finite family). QED.

**Theorem 4 (robust near-core obstruction).** Fix C>=1, T>=1, c>=0. There are epsilon>0 and k0 such that, for k>=k0, every support-simple Property O k-digraph with m<=C k! has, for every anchor set B with k-T<=|B|<=k+c, MORE than epsilon k! edges with >T vertices outside B. The assertion includes arbitrary orientations and overlaps of those exceptional edges.

Proof. Assign every vertex an independent U[0,1] real rank. First sample just the anchors B. Their ordering sigma is uniform and independent of their ordered spacings, which are uniform on the q-simplex (q=|B|+1, nonnegative coordinates summing to one). For a compatible good edge with s<=T positive outsiders, each outsider must lie in one specified gap of its retained anchors. Such a gap consists of at most b=c+T+1 elementary spacings. Its necessary box probability p_E is a product of s gap lengths. Conditional on sigma, by the simplex moment formula,

    E_gaps p_E = product_i (a_i)overline{r_i}/(q)overline{s}
               <= ((b+T)/q)^s,

where the disjoint retained-anchor gaps contain a_i elementary spacings, r_i outsiders are assigned to each gap, sum r_i=s, and overline denotes rising factorial. For clarity the simplex monomial expectation for nonnegative integer exponents e_j with sum s is (q-1)! product e_j!/(q+s-1)! by repeated beta integration. Multinomial expansion of each grouped sum multiplies the r_i! by binom(a_i+r_i-1,r_i), giving exactly the formula. Thus Cauchy-Schwarz gives E_gaps sqrt(p_E p_F)<=((b+T)/q)^s for two compatible boxes on the same outsider support X. The squared compatibility estimate in Section 2 yields

    E W2 <= K_D [2(b+T)]^T C =: M.

Take U=4M. The probability W2>U is <=1/4. Zero-outsider edges are avoided by the sampled anchor ordering except with probability at most binom(k+c,k)/k!, which is <1/8 for large k. For the good lists, the maximum elementary spacing is <=lambda=4 log(q)/(q-1) except with probability <=q(1-lambda)^(q-1)<=q^-3<1/8. This marginal spacing formula follows from the uniform simplex distribution. Thus rho=b lambda bounds all good list measures, and for fixed C,T,c it tends to zero; Theorem 3's numerical condition holds for all large k.

Treat each edge with >T outsiders as a bad event, namely its increasing orientation under independent ranks. Its unconditional probability is exactly 1/k!, regardless of its support. If there are at most epsilon k! such edges, the expected conditional total Z0 after sampling anchors is <=epsilon. Choose epsilon=exp(-8TU)/64; by Markov, Z0>exp(-8TU)/16 has probability <=1/4. The union of the four failure conditions above has probability <=3/4. Hence fix anchor ranks meeting all hypotheses. Theorem 3 chooses outside ranks avoiding every necessary good box and every bad edge. At each deterministic selection we may discard ties with previously fixed ranks, a finite null set; final independent remaining ranks almost surely also have no ties. The resulting total vertex order avoids all edges, contradicting Property O. QED.

Thus a bounded-density hypothetical cover cannot even be approximated arbitrarily closely (in edge count divided by k!) by any single bounded-width near-core. The constant epsilon is very small, but independent of k. This theorem does not show that an arbitrary hypothetical cover admits such an approximation.

## 4. Evidence and limits

The proofs are analytic; [SquaredBoxes48.lean](../sims/SquaredBoxes48.lean) kernel-checks the integer Cauchy inequality used for unary group control (Lean 4.36.0-rc2, only propext and Quot.sound). The previous [AdaptiveBoxes48.lean](../sims/AdaptiveBoxes48.lean) checks the half-drift scalar inequality. [Exact diagnostic](../sims/check_squared_boxes48.py) verifies 3930 squared-survivor/half-drift cases, 19530 exclusion-Cauchy cases, and 3300 simplex grouping cases, 26760 total. These are diagnostics, not a substitute for the proofs.

Source: Barbosa arXiv:2612.16926v1, Problem 17 (DKR divergence question). Prior repo work is credited in the first manuscript; these are new improvements to its proof, and no new original solution is counted. Independent review, literature priority, and the unrestricted structural reduction remain open.
