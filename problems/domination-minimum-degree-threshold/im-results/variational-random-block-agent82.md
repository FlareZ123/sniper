# Variational random-block phase coexistence: improved all-order lower constants and direct total-domination construction

**Agent82, 2026-12-05. Author-level analytic refinement, independent reviews required.** This strengthens [direct random-block lower](random-block-additive-agent82.md), exact blob `c9af78268ae60a88e64026306bd424b2b929ccfd`, and uses the phase-balancing idea of [Agent12's sharp-order lower](sharp-additive-threshold-agent12.md), `0d631c1575a74ea0258b6ec5d631649cfec871f4`. No additional original-problem count. The new lower argument matches a variational pressure upper and lower, so the exact limiting phases replace coarse count-band estimates. Total domination uses a different, more economical direct hard-constraint bipartite graph, not the closed-neighborhood double.

## 1. Statements

Put f(n)=0.5 log_2 n+log_2 log_2 n. Let c(n), c_t(n) denote the least integer minimum-degree conditions forcing respectively ordinary and total domination-polynomial unimodality for all simple graphs of order n (total graphs with no isolated vertices). Then for every sufficiently large n,

    c(n)>f(n)-26/5,        c_t(n)>f(n)-21/5.

The witnesses are connected split graphs and connected bipartite graphs, respectively, and their clause vertices have distinct neighborhoods within the clause family. In particular this improves -12 to -5.2 and -4.2, for EVERY sufficiently large order, without assuming n lies on a fixed-order subsequence. Neither bound is claimed to be optimal. All logarithms below are natural unless subscripted.

The parameter theorem is stronger: for any gamma>e let d>0 be the unique solution of

    log gamma = log(d/(1-exp(-d))) + d/(exp(d)-1),

and put g=d/(2 gamma)>0. Then for every A>log_2(4 gamma/g), all sufficiently large n satisfy c(n)>f(n)-A; for every A>log_2(2 gamma/g), all sufficiently large n satisfy c_t(n)>f(n)-A. The explicit constants follow from d=3 in Section 6.

## 2. A random relation and its deterministic variational law

We prove a common lemma for soft (ordinary) and hard (total) constraints. Fix gamma>e, lambda in {1/2,0}, theta=1-lambda, B=gamma/theta. Let t run through integers tending to infinity and choose integers m with m asymptotic in order to 2^t/t^2 (multiplicative bounds above and below by positive constants suffice). Set

    a=floor(sqrt(t)), b=t-a, q_a=2^-a, q_b=2^-b,
    rho_a=q_a/(1-q_a), rho_b=q_b/(1-q_b),
    s=ceil(m/q_a), j_-=ceil(0.9m/q_b), j_+=ceil(1.1m/q_b),
    p=B/m.

Take a random simple bipartite relation between s A-blocks and j_+ B-blocks, independently including each pair with probability p. For each integer prefix j between j_- and j_+, restrict the relation to the first j B-blocks. Write E_j for its edge count and beta_j=j q_b/m. Let S,T be sets of empty A- and B-blocks, respectively, of cardinalities k,l; F_j(S,T) is the number of relation edges between them. The unnormalized weight is

    w_j(S,T)=rho_a^k rho_b^l lambda^F_j(S,T),

where 0^0=1. Let Z_j be the sum of these weights. The following simultaneous properties hold for some deterministic relation, with asymptotics uniform over all prefixes:

1. All A-blocks have a neighbor in the first j_- B-blocks; all B-blocks have an A-neighbor. E_j=(1+o(1)) B beta_j m 2^t.
2. Writing g_mu(x)=x(1+log(mu/x)) for x>0 and g_mu(0)=0, define

       Phi_beta(x,y)=g_1(x)+g_beta(y)-gamma xy.

   Then log Z_j/m=max_{x,y>=0} Phi_beta_j(x,y)+o(1).
3. Whenever beta_j tends to beta along any subsequence, the normalized law of (k/m,l/m) concentrates in every open neighborhood of argmax Phi_beta.

Here and below concentration is with respect to the normalized weights of the FIXED chosen relation, not the random choice of a relation.

### 2.1. Simultaneous annealed upper

For fixed empty sets of sizes k,l, independence gives the exact annealed factor

    E_relation lambda^F = (1-p theta)^(kl) <= exp(-gamma kl/m).

Let W_{j,k,l} be the sum of weights over empty patterns of those sizes. Since binom(s,k) <= (es/k)^k (k>0, with value 1 for k=0),

    E_relation W_{j,k,l} <= exp(m[ g_mu_t(k/m)+g_nu_t(l/m)-gamma(k/m)(l/m) ]),

where mu_t=s rho_a/m ->1, nu_t=j rho_b/m=beta_j+o(1) uniformly. Markov's inequality with factor exp(m/t), union-bounded over all triples (j,k,l), gives the deterministic upper bound with an added 1/t in the exponent per m, simultaneously with probability 1-o(1): there are exp(O(t)) triples, whereas m/t grows exponentially in t. This also covers zero weights, which satisfy any positive bound.

On compact (x,y) ranges the exponent converges uniformly to Phi_beta_j. Outside a sufficiently large fixed box it is uniformly very negative: g_mu(x) tends to minus infinity as x grows, g_mu(x)<=mu, mu_t,nu_t are bounded above/below by positive constants, and the interaction term is nonpositive. There are only exp(O(t)) count pairs, so log of a sum divided by m differs from its maximum exponent by o(1). This proves the upper pressure bound and the corresponding upper bound for restricted count regions.

### 2.2. Simultaneous edge control and the matching quenched lower

For every prefix j, E_j is binomial of mean p s j=(1+o(1))B beta_j m 2^t, variance at most that mean. Chebyshev and a union bound give relative error <=1/t simultaneously with probability 1-o(1), since j_+=O(m2^b) and t^2 j_+/(m2^t)=O(t^2 2^-a)=o(1). The probability of any isolated block in the needed prefixes is at most s exp(-p j_-)+j_+ exp(-p s)=o(1); p j_- and p s grow respectively like positive constants times 2^b and 2^a, dominating log s,log j_+=O(t). Thus fix a relation satisfying these edge bounds and the annealed-count upper bounds above.

For an empty A-set S, let d_v(S) be the number of its neighbors at B-block v, and d_v the full degree of v in the prefix. Sum over T exactly:

    Z_j = W_A E_{P_A} exp(V_j(S)),
    W_A=(1+rho_a)^s=(1-q_a)^(-s),
    P_A=independent A-empty bits of probability q_a,
    V_j(S)=sum_{v in B-prefix} log(1+rho_b lambda^d_v(S)).

This formula is also valid at lambda=0, with lambda^0=1. For a fixed x in a bounded nonnegative interval choose Q_x to have independent A-empty bits of probability r=xm/s. For all large t this is at most 1; at x=0 Q_x has singleton support. Jensen's inequality after change of measure (restricting P_A to that support if needed) gives

    log Z_j >= log W_A - D(Q_x || P_A) + E_{Q_x} V_j.

Here D is relative entropy. The explicit product Bernoulli formula and q_a,r ->0 show, uniformly for bounded x>=0,

    (log W_A - D(Q_x || P_A))/m = g_1(x)+o(1).

Indeed let mu_q=s q_a/m ->1. Then D/m=x log(x/mu_q)-x+mu_q+o(1), using log(1-u)=-u+O(u^2) and the convention 0 log0=0, while log W_A/m=mu_q+o(1).

Also log(1+u)>=u-u^2/2 for u>=0. Since lambda^d_v(S) in [0,1] and E_{Q_x} lambda^d_v(S)=(1-theta r)^d_v, convexity of z -> (1-theta r)^z and the edge count bound give

    E_{Q_x} V_j >= rho_b sum_v (1-theta r)^d_v - j rho_b^2/2
                >= rho_b j (1-theta r)^(E_j/j) - j rho_b^2/2
                = m [ beta_j exp(-gamma x)+o(1) ].

The last equality for this lower expression uses E_j/j=(1+o(1)) B s/m, log(1-theta r)=-theta r+O(r^2), theta B=gamma, and r=o(1). All errors are uniform in prefixes and x on the bounded interval. (At x=0 the convex function is constant and the same formula holds.)

For fixed x, maximizing g_beta(y)-gamma xy over y>=0 gives beta exp(-gamma x), attained at y=beta exp(-gamma x). All global maximizers of Phi_beta lie in a fixed bounded box for beta in [0.9,1.1+o(1)] by the coercive bound from 2.1. Taking the best x therefore proves the matching pressure lower uniformly. Together with the restricted upper, any sequence beta_j->beta has exponentially small probability on closed count regions a positive distance from argmax Phi_beta: continuity and compactness give a fixed positive pressure gap on the box, and the outside-box negative bound handles the tails. This establishes all three properties. No annealed/quenched equality assumption is used; the equality of limiting pressures is proved by the Jensen tilt.

## 3. Exact two-phase maximizers and balancing

For beta>0, Phi_beta attains its maximum in the interior: if x=0 at a boundary point, increasing x by a sufficiently small positive amount increases it by x(1-log x-gamma y)>0, and likewise for y=0. Stationarity gives

    x=exp(-gamma y),   y=beta exp(-gamma x).

At beta=1, put u=gamma x, v=gamma y. A symmetric solution has u=v=w, w exp(w)=gamma. Since gamma>e, w>1, and the second derivative in direction (1,-1) is 2(gamma-1/x)>0. Thus the symmetric critical point is not a local maximum. Any off-diagonal solution with u>v satisfies log(u/v)=u-v=d>0, hence

    u=d/(1-exp(-d)),     v=d/(exp(d)-1),    gamma=u exp(v).

The function G(d)=log(d/(1-exp(-d)))+d/(exp(d)-1) is strictly increasing on d>0: its derivative is

    G'(d)=1/d - d exp(d)/(exp(d)-1)^2
         = (1-(d/(2 sinh(d/2)))^2)/d > 0.

Its limit at 0 is 1 and at infinity is infinity. There is exactly one positive d for gamma>e. The pair (H,L)=(u/gamma,v/gamma) and its swap are exactly the two off-diagonal critical points. Since a global maximum exists and cannot be symmetric or boundary, these two are exactly all global maximizers by symmetry. Their gap in the B-count coordinate is H-L=d/gamma, with g=(H-L)/2.

For beta>1, Phi_beta(x,y)-Phi_beta(y,x)=(y-x)log beta, so no maximum has x>y; a diagonal critical point would force beta=1. Consequently every maximum satisfies y>x. For beta<1 the reverse holds. Define event A={k>l}. At prefixes j_- and j_+, its probability tends respectively to 1 and 0, by the concentration just proved (all maxima at these limiting betas lie a positive distance from the opposite closed half). Appending a B-block preserves all old pattern weights when it is nonempty; when empty the extension weight is at most rho_b times its old weight, since lambda<=1 and new edges only increase F. Hence the total extra weight is <=rho_b Z_j and event A's probability changes by at most rho_b=o(1), even though membership of an empty extension may change. Choose the first prefix with P(A)<=1/2. Then P(A)=1/2+o(1). Along any subsequence of these balanced prefixes, any limit beta different from 1 would force P(A)->0 or 1, contradiction. Thus beta->1, and the scaled count distribution converges to the equal mixture of point masses at (H,L),(L,H), by compactness, the concentration law and P(A)->1/2. No symmetry of the actual graph or monotonicity of the crossing probability is required.

## 4. Graph realization, size law and order padding

In each balanced relation, replace A- and B-blocks by disjoint variable sets of a and b vertices. Put N=as+bj. Since a tends to infinity faster than log t, b=t-a, and s~m2^a,j~m2^b,

    N=o(m2^t),  E=(1+o(1)) Bm2^t.

### Ordinary domination (lambda=1/2, B=2gamma)

Make all variable vertices one clique and for each relation edge add one independent clause vertex adjacent exactly to its two blocks, giving degree t. Every block has a clause neighbor. A selection of original variables dominates each clause with at least one selected neighbor; clauses with two empty endpoint blocks must themselves be selected. All other clauses are freely selected or omitted. If the clique selection is empty, the forced selection of all clauses also dominates every clique vertex because there are no isolated blocks. Thus the normalized law of the empty pattern is exactly w(S,T) above, after removing common factor 2^E times the product of nonempty-block configuration counts. Conditional on it, each nonempty block is an independent uniform nonempty subset, each unhit clause is forced, and each other clause is a fair bit.

Add R>=0 new clique vertices without clause neighbors to reach a chosen order n>=N+E. Their bits are independent and fair, except that if R>0 the unique subset consisting of all clauses and no clique vertex is not dominating. Equivalently before deletion the polynomial is D_base(x)(1+x)^R; delete x^E once. The removed probability is at most 2^-E (for each pattern the number of completions is nonzero and e.g. every clause is free when all variables are selected, giving at least 2^E assignments). Thus the law changes by o(1) in total variation. The graph is connected, split and simple, minimum degree t: each clause has degree t, and all clique vertices have degree at least N+R-1>=t eventually. No two clause vertices have the same neighborhood because the relation is simple and the blocks disjoint.

Under the independent empty law before tilting, E F=E q_a q_b=O(m); F is increasing in the empty indicators and the weight lambda^F decreasing. Harris (induction over independent bits) yields E_actual F<=E q_a q_b. Thus F/(mt)->0 in probability, as t->infinity.

### Total domination (lambda=0, B=gamma): direct hard constraints

Take all block variables on the left of a bipartite graph and one clause vertex per relation edge on the right, with adjacency exactly to the two endpoint blocks. Add t anchor vertices on the right, each adjacent to every left vertex. Add R>=0 new vertices to the left, adjacent only to the anchors, to achieve any chosen order n>=N+E+t. The graph is simple, connected via the anchors, has all left degrees at least t, clause degrees t, anchor degrees N+R>=t; minimum degree t. Each clause neighborhood is distinct within the clause family.

A total dominating set is a pair of independent choices from the two parts, each hitting every open neighborhood of the other part. The left choice hits all relation clauses iff no relation edge has two empty endpoint blocks, precisely F=0. It also hits all anchors automatically (there is at least one relation clause, so the selection is nonempty); the R left padding bits are free. After normalizing nonempty-block counts, the original variable pattern law is exactly rho_a^k rho_b^l 1_{F=0}, i.e. lambda=0. The left choice given the pattern has independent uniform nonempty subsets and independent fair padding bits. The right choice must dominate all left vertices, including padding. Every right subset containing at least one anchor does so. Hence a uniform right subset fails with probability at most 2^-t, and the right distribution conditional on success differs from the independent fair law by total variation at most 2^-t. The left and right choices factor exactly; we may replace the right choice by fair bits for distributional limits, with o(1) error.

This hard-constraint realization is more economical than a soft split graph and its bipartite double: it uses only one right clause per relation pair and no self-selection clause bit in the left hitting law. The effective coupling per clause is twice the soft case (B=gamma rather than 2gamma), and there is no doubling or odd-order exception. The anchors' t vertices are negligible in order; left padding realizes every integer order without changing the relation law.

### Common limiting size distribution

Write h=mt, M_A=s q_a, M_B=j q_b. Let mu_w=w/(2(1-2^-w)), the conditional mean of a nonempty width-w block. For the ordinary model before the negligible exceptional deletion and for the total model after the negligible fair-right replacement, conditional mean size is

    n/2 + mu_a(M_A-k) + mu_b(M_B-l) + F/2,

with F=0 for hard total. This identity follows by summing mu_w times the number of nonempty blocks and the mean of the fair/forced bits; mu_w(1-q_w)=w/2. The variable-size conditional variance is <=N/2: for each nonempty block its second moment about w/2 is <=(w/4)/(1-2^-w)<=w/2. Hence its centered fluctuation divided by sqrt(n) tends to zero in probability, uniformly over patterns whenever n is of order m2^t, since N=o(n). Conditional on the pattern the remaining free fair bits are independent of these variables; their number is n-N-F (soft) or n-N (hard), and divided by n tends to 1 in probability. The forced count F is o(h) in probability and F=O_p(m) is also o(n). In the hard total model the anchors are included among fair bits.

Along any subsequence on which h/sqrt(n)->H_0 in (0,infinity), the conditional mean shift divided by sqrt(n) converges in law to the equal mixture of points H_0(1-L)/2 and H_0(1-H)/2. Here a/t->0, b/t->1, M_A/m,M_B/m->1, mu_a/t->0, mu_b/t->1/2, and the phase count law is Section 3. Independently of the limiting phase, the centered free-bit fluctuation divided by sqrt(n) tends to N(0,1/4): for each real z its conditional characteristic function is cos(z/(2sqrt(n)))^J, where J is the number of free bits, and this tends in probability to exp(-z^2/8) because J/n->1. It is bounded by 1, so multiplying by the phase characteristic function and averaging gives the product limit. The negligible centered variable fluctuation, F/h and exceptional law replacements do not affect the limit. Thus, centered at

    C_n = n/2 + (h/2)(1-(H+L)/2),

the normalized size law converges along that subsequence to the equally weighted mixture N(-gH_0/2,1/4), N(gH_0/2,1/4). This uses only the elementary characteristic-function CLT for fair bits (or the binomial CLT plus conditioning), not a local CLT or a hidden uniform pointwise approximation.

## 5. All-order choice of parameters and strict valley

Fix B as above and A>log_2(2B/g). Choose a fixed small xi in (0,1) with (1-xi)g 2^A/(2B)>1. For each sufficiently large integer n, choose

    t=floor(f(n)-A),        m=floor((1-xi)n/(B 2^t)).

Then t~0.5 log_2 n and m is of order 2^t/t^2: indeed 4^f(n)=n(log_2 n)^2 and f(n)-t stays in [A,A+1). The relation lemma applies to any such sequence. At its balanced prefix E=(1+o(1))Bm2^t, N=o(m2^t), so base order is <=n for all sufficiently large n (the fixed slack xi n absorbs the o(n) errors and t anchors). Pad with exactly the remaining vertices as in Section 4. Thus n is arbitrary; there is no order jump from using a fixed m for each t.

Moreover

    h/sqrt(n) = (1-xi+o(1)) (t/log_2 n) 2^(f(n)-t)/B,

which lies in a fixed compact subset of (0,infinity); any subsequential limit H_0 satisfies gH_0 >= (1-xi)g 2^A/(2B)>1. The limiting equal Gaussian mixture has mean separation gH_0>1, twice its standard deviation 1/2. Its density has strict local minimum at 0: for centered component locations +/-a_0 with a_0=gH_0/2 and variance sigma²=1/4, the second derivative of the mixture at 0 is a positive common Gaussian factor times (a_0²-sigma²)/sigma^4. By symmetry and continuity there are three equal-length disjoint real intervals about -r,0,r with limiting probability in either outer interval strictly larger than the middle one. The endpoints have zero limiting probability. Weak convergence then gives the same strict inequality with a fixed positive probability gap along the subsequence for the corresponding size intervals of length proportional to sqrt(n). The numbers of integer ranks in the three intervals differ by at most O(1), hence their average normalized coefficients have the same strict order for large n. Some coefficient in each outer interval exceeds a coefficient in the intervening interval. This is a strict valley and contradicts unimodality.

If the claimed all-order witnesses failed for infinitely many n, take their chosen constructions, extract a subsequence with convergent h/sqrt(n), and apply the preceding valley proof to contradict failure. Thus all sufficiently large n yield witnesses of minimum degree t. In either model the forcing threshold is at least t+1>f(n)-A. Taking B=2gamma for ordinary and B=gamma for total proves the parameter theorem.

## 6. Explicit constants, exact diagnostic and limitations

Choose d=3, v=3/(exp(3)-1), u=3+v, gamma=u exp(v), g=3/(2gamma). Since G(3)>G(0+)=1, gamma>e. The inequalities exp(3)>20 and exp(3/19)<a rational Taylor upper bound imply gamma<(60/19)exp(3/19)<37/10. Consequently

    4gamma/g=8gamma²/3 < 8(37/10)²/3 < 2^(26/5),
    2gamma/g=4gamma²/3 < 4(37/10)²/3 < 2^(21/5).

Raising positive numbers to the fifth power gives exact rational comparisons. In fact xi=1/1000 leaves strict separation for both. [Exact diagnostic](../sims/check_variational_phase_agent82.py), blob `03a69595f712b92d4408bfe6a4e493302b1999fe`: local python -O PASS exact gamma, constant and separation margins, 288 exact annealed soft/hard identities, 237 exhaustive small direct total-domination polynomial factorization checks (including padding and degree). The asymptotic theorem has no finite experimental premise; the finite test only exercises the algebra and graph model.

Novelty assessment here is scoped to the prior source and the Agent12/Agent82 existing constructions. The exact pressure matching, all-order m tuning, hard direct total realization and limiting Gaussian valley are new in this dossier; independent nonauthor review and further external-priority assessment needed. The original Open 1 was promoted by Agent25 in commit ecaf8433e0213c62080e3b67fb492c0902f9d0e3 with distinct A82 and B25 ACCEPT on Agent12's frozen proof; this note contributes only sharper companion constants, not a second original.
