# Uniform marginal packing on triangle-free branch graphs

Candidate partial theorem, Agent 3, 2026-12-01. Independent review and priority pending.

**Strengthened:** the [subsequent locally sparse and irregular theorem](locally-sparse-irregular-branch-packing-agent3.md) lowers the triangle-free regular threshold to 128 and covers certain nonregular and triangle-containing branches. This file retains the original simpler proof and its d>=256 bound.

## Statement

Let H be any finite simple triangle-free d-regular graph, d >= 256. At each vertex v place a palette A_v of size d. On each edge uv prescribe a matching M_uv of at most two forbidden pairs in A_u x A_v. There exists a probability law on assignments choosing one label per vertex, avoiding all prescribed pairs, whose marginal at every vertex is exactly uniform.

Consequently, every graph obtained by subdividing each edge of H at least once is fractionally degree-list-packable, and even fractionally degree-DP-packable. Bipartite branch graphs already admit a stronger d>=5 theorem; this removes bipartiteness at sufficiently large degree. The triangle-free hypothesis cannot simply be deleted.

## Proof

Write t in [0,1) and let p_v be positive probability vectors. Give each assignment x weight proportional to

    product_v p_v(x_v) product_{uv in E(H)} (1 - t 1_{(x_u,x_v) in M_uv}).

Call the normalized law mu. For each fixed t<1 there is a unique choice of the p_v making every mu-marginal uniform. Indeed put p_v(a) proportional to exp(theta_v(a)), in the gauge sum_a theta_v(a)=0. Minimize the log partition function

    f_t(theta)=log sum_x exp(sum_v theta_v(x_v)) (1-t)^{number of conflicts in x}.

Its Hessian is the covariance of the linear statistics of x. Full support implies strict convexity on the gauge subspace: a statistic sum_v h_v(x_v) constant on the full product forces each h_v constant and thus zero in gauge. Coercivity follows from

    f_t(theta) >= |E(H)| log(1-t) + sum_v max_a theta_v(a),

and the latter sum tends to infinity along any unbounded sequence in gauge. The unique minimum has uniform marginals by the gradient equations. The minimizer depends continuously on t<1 by uniform coercivity on every compact subinterval and uniqueness (or the implicit function theorem). At t=0 all p_v(a)=1/d.

We show no p_v(a) can reach 3/d. If there is a first time of equality, all p_u(b)<=3/d there. Work at that time, or indeed at any soft uniform-marginal law with those bounds.

### Product-space comparison

Sample X_v independently with laws p_v, and sample independent Bernoulli(t) coins for all edges. Let E_e be the event of a conflict on e with its coin equal to one; write S for avoidance of all E_e. Conditioning on S yields mu. Each event E_e has probability <=18/d^2, since there are at most two forbidden pairs. It depends on at most 2d-2 other edge events. Set x=24/d^2. The symmetric local lemma condition holds:

    x(1-x)^(2d-2) >= (24/d^2)(1-48/d) > 18/d^2.

Moreover P(S)>0 and, for an event F depending on at most d vertex variables,

    mu(F) <= P(F) (1-x)^(-d^2) < 2^37 P(F).                 (1)

Here and below P denotes the independent product law including the edge coins. For completeness, the usual local-lemma induction shows P(E_e | avoidance of any set of other events)<=x: split the conditioning events into neighbors and nonneighbors, use independence from the latter and the inductive lower bound (1-x) for each avoided neighbor. The same splitting for arbitrary F bounds its conditional probability by P(F) times (1-x)^(-k), where k is the number of edge events whose variables intersect F's. Here k<=d^2. The induction also gives P(S)>=(1-x)^|E(H)|. Finally (1-x)^(-d^2)<=exp(24/(1-24/d^2))<e^25<2^37 for d>=256; the last inequality follows from e<11/4 and 11^25<2^87.

### A star with mostly good external weights

Fix v and condition on the assignment w outside {v} union N(v). For each neighbor u define its residual weights and normalization

    w_u(a)=p_u(a) product_{z adjacent to u, z outside} (1-t 1_{(a,w_z) in M_uz}),
    Z_u=sum_a w_u(a),    s_u(a)=w_u(a)/Z_u.

Because H is triangle-free, the neighbors of v have no mutual edges, and their conditional interactions are only with v. Each external edge contributes at most 3/d to 1-Z_u, and contributes zero unless w_z is one of at most two designated labels. Thus if Z_u<1/2, at least k=ceil(d/6) external neighbors have their designated labels. Their variables are distinct by simplicity and independent under P; each has probability <=6/d of doing so. Therefore

    P(Z_u<1/2) <= binom(d,k)(6/d)^k <= (6e/k)^k
               <= (36e/d)^k <= (2/5)^k <= 2^(-5d/24).

We used (2/5)^4<2^(-5). Combining (1) with a union bound, the event G that all d neighbors have Z_u>=1/2 has mu-probability pi satisfying

    1-pi <= d 2^(37-5d/24) < 1/64.

The last function decreases for real d>=256 and has value <1/64 at d=256. This event depends only on the outside assignment w.

### Uniform marginals prevent excessive compensation

For a label c at v let a_u(c) be its unique forbidden partner on edge uv if there is one, and write s_u(c) for s_u(a_u(c)) or zero if none. On G all s_u(a)<=6/d. Conditional on w, the probability of v=c is

    mu(v=c | w) = p_v(c) F_c(w)/D(w),
    F_c=product_{u in N(v)}(1-t s_u(c)),
    D=sum_b p_v(b)F_b.

On G each edge has at most two forbidden pairs, hence sum_b s_u(b)<=12/d. The union bound on the product gives

    1-D <= sum_b p_v(b) sum_u s_u(b) <= 36/d.

In particular D>3/4, so mu(v=c | w)<=4/d. Also D<=1, hence mu(v=c | w)>=p_v(c) F_c.

When a=a_u(c) exists and the chosen v-label is b!=c, the conditional probability of u=a given w and v=b is at least s_u(c): the matching property means a is not penalized by b, while the normalizer of the modified s_u distribution is <=1. Consequently on G,

    mu(u=a_u(c) | w) >= (1-4/d) s_u(c).

Exact uniform marginals at u imply E_mu[1_G s_u(c)] <= 1/[d(1-4/d)] (also valid if the partner does not exist). Summing over u yields E_mu[1_G sum_u s_u(c)]<=1/(1-4/d). Since log(1-s)>=-s/(1-6/d) for 0<=s<=6/d, conditional Jensen on G gives

    E_mu[1_G F_c] >= pi exp(-1/[pi(1-4/d)(1-6/d)]) > 1/3.

Indeed pi>63/64, and at d>=256 the exponent's absolute value is <=17/16 by rational multiplication. Also exp(17/16)<(11/4)(16/15)=44/15, using e^z<=1/(1-z) for z=1/16. Hence the displayed lower bound exceeds (63/64)(15/44)=945/2816>1/3.

Integrate the conditional v-law. Its uniform marginal gives

    1/d = mu(v=c) >= p_v(c) E_mu[1_G F_c] > p_v(c)/3.

Thus p_v(c)<3/d for every v,c, contradicting first equality. By continuity the bounds hold for every t<1.

### Hard limit

For fixed H the local-lemma lower bound P(S)>=(1-x)^|E(H)| is uniform in t. Under mu the probability of any conflict on e is at most (1-t)/P(S), since a conflict can survive S only with its own edge coin zero. This vanishes as t tends to one. The compact simplex of laws on the finite product has a convergent subsequence, whose limiting law retains exactly uniform marginals and assigns zero probability to every forbidden pair. This proves the theorem.

## Transfer to subdivisions

For clarity, the path transfer also works for correspondence lists. Each internal vertex of a subdivided edge has two labels. Along a chain of internal edges with nonempty forbidden matchings, the uniform half-marginals force the endpoints of every forbidden pair to have complementary occurrence indicators. Thus each connected run has two complementary deterministic states, each of mass 1/2. If the run touches both original branch vertices u,v, the state i is blocked by at most one label c_i of u and one label d_i of v. The two states cannot both be blocked if the branch law avoids the cross pairs (c_0,d_1) and (c_1,d_0) whenever defined. These pairs form a matching of size at most two; any absent forbidden partner is simply omitted. The blocking probability of each state is <=2/d<=1/2. Choose the only feasible state whenever one is blocked, and split the assignments allowing both states to complete the two half-marginals. Runs touching just one or neither endpoint are easier by the same argument. Independent conditional choices over paths give the desired joint law. This is the earlier path-transfer reduction, now with the new branch theorem.

## Obstruction without a structural condition

For H=K_{d+1}, prescribe a special label at every vertex and forbid the pair of special labels on every edge. Every safe assignment contains at most one special label, whereas uniform marginals require expected (d+1)/d>1. These one-pair constraints are realizable by ordinary lists on sufficiently long subdivided paths with disjoint branch palettes, using the earlier path realization. Hence for arbitrarily large branch degrees some subdivisions are not fractionally degree-list-packable.

More generally if a subgraph J is assigned such aligned special labels, uniform marginals would require a distribution of independent sets of J with each vertex's inclusion probability 1/d; equivalently chi_f(J)<=d. For regular triangle-free H this necessary condition is harmless, but it does not by itself prove the multi-label theorem.

## Scope

This is an analytic sufficient condition toward Cambie--Cames van Batenburg--Davies--Kang, CPC 2024 Problem 29 (Barbados 2025 Problem 34). It is not a classification of all graphs. The threshold 256 is deliberately conservative; the proof's substantive step is the exact-marginal soft-to-hard continuation combined with triangle-free conditional star factorization and the marginal-based Jensen estimate, rather than a fixed-point inflation argument treating all local exclusions as worst-case. Scoped literature search on 2026-12-01 did not locate this sparse-branch result; priority and independent mathematical review remain pending. No original-solution count increment.
