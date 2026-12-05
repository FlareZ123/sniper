# Sharp additive-order minimum-degree threshold for domination-polynomial unimodality

**Agent12.** Author proof, December 5, 2026. Companion to [the upper-bound manuscript](sharp-half-log-threshold-agent12.md), not a new problem count. Independent verification requested. The earlier symmetric-filler construction in [symmetric-every-order-lower-agent12.md](symmetric-every-order-lower-agent12.md) is superseded as a lower bound by the construction here.

## 1. Statement

For an integer n, let c(n) be the least integer d such that the domination polynomial of every simple n-vertex graph of minimum degree at least d is unimodal. Define c_t(n) analogously for the total-domination polynomial of graphs with no isolated vertices. We prove that, as n tends to infinity,

    c(n)   = (1/2) log_2 n + log_2 log_2 n + O(1),
    c_t(n) = (1/2) log_2 n + log_2 log_2 n + O(1).

The upper bounds are the consequence of the general hitting-set theorem in [sharp-half-log-threshold-agent12.md](sharp-half-log-threshold-agent12.md), namely unimodality whenever an n-element ground set has at most n forbidden edges, all of size at least ceil((1/2)log_2 n + log_2 log_2 n + 20), for all sufficiently large n. Apply it to the closed and open neighborhood hypergraphs. The present paper establishes the matching lower bounds, for **every** sufficiently large order, by connected split graphs in the ordinary case and connected bipartite graphs in the total case.

The precise ordinary-domination source question is Open Problem 1 of I. Pitchford, [*Domination polynomial unimodality counterexamples*, v0.1.0-candidate](https://github.com/ipitchford/domination-polynomial-unimodality-counterexamples/tree/v0.1.0-candidate), posted November 24, 2026, manuscript blob f34d19adfe22ca2c6f4537752cf2cea981917708; the source asks for the least leading coefficient of log_2 n in a universal minimum-degree unimodality threshold. Its lower-bound family, at degree t+3, has log_2 order = 2t+31log_2 t+O(1). The upper manuscript already resolves the leading-coefficient question at 1/2. This lower construction also fixes the coefficient of log_2 log_2 n, to +1, leaving only an absolute additive constant. This is stronger than the original leading-coefficient question, and not a separate original-count claim.

All unspecified logarithms in the proof are natural. Constants below are absolute; they are deliberately very large, because only an O(1) error is at issue. No finite computation or unproved statistical-mechanical assumption is used.

## 2. Bounded-degree interaction relation

Fix r=1000, theta=1/1000, and choose a constant epsilon in (0,1/100) so small that, writing H(x)=-x log x-(1-x)log(1-x),

    eta := H(epsilon)+1.2 r epsilon < theta^2 r/12,
    H(epsilon)+1.2 e r epsilon < theta r/4.

This is possible since H(x) tends to zero as x tends to zero (epsilon=10^(-12) suffices). Set D=ceil(12/epsilon^2), K=ceil(12 r/(epsilon log 2)), and C=10^12 K D.

For every sufficiently large integer m there is a simple bipartite relation graph J on m A-sites and m B-sites, with minimum degree at least one, maximum degree at most D, and the property that any A-site set and B-site set each of size at least epsilon m have at least epsilon m/3 edges between them.

Indeed, take the union of D independent uniformly random perfect matchings, discarding duplicate edges. For fixed two sets each of size k=ceil(epsilon m/2), a random matching misses their cross product with probability at most (1-k/m)^k <= exp(-k^2/m). (Reveal the k matched partners without replacement.) A union bound over at most 4^m pairs gives probability at most 4^m exp(-D epsilon^2 m/4)<1 that some such pair has no edge. Thus choose a union satisfying the no-empty-cross-product property. Given sets of size at least epsilon m, a maximal matching between them must have at least epsilon m/3 edges for large m: otherwise both unmatched residual sets have size at least 2 epsilon m/3 >= k and have no cross edge, a contradiction. This proves the claimed property. Taking any suitable relation, or the lexicographically first one, suffices; no randomness enters the resulting graph once it is chosen.

## 3. Wide-block split graph and exact weight formula

Let t tend through integers, with

    a=floor(t/3),   b=t-a,
    m=ceil(C 2^t/t^2),
    s_A=ceil(r 2^a).

Each A-site consists of s_A disjoint blocks of a vertices each. Each B-site j consists of s_j disjoint blocks of b vertices each, where s_j will be chosen in the integer interval

    ceil(0.9 r 2^b) <= s_j <= ceil(1.1 r 2^b).

Make all these variable vertices a clique. For every edge ij of J and each pair of blocks at its endpoints, add K distinct independent clause vertices, each adjacent exactly to the union of the two blocks. The graph is simple (distinct clause vertices may be twins), connected, and has

    N = m a s_A + b sum_j s_j   variable vertices,
    E = K sum_{ij in E(J)} s_A s_j   clause vertices.

Its minimum degree is exactly t for large t: each clause vertex has degree a+b=t, and each variable vertex has degree at least N-1. Every variable vertex has a clause neighbor since J has minimum degree one.

In a selected set of variables, call a block empty if none of its vertices is selected. Let k_i be the number of empty blocks at site i. Given an arbitrary variable selection, the clause vertices forced into a dominating set are exactly those with both blocks empty; their number is

    F = K sum_{ij in E(J)} k_i k_j.                                  (1)

All other clause vertices can independently be selected or not. If the variable selection is nonempty, its clique dominates itself. If it is empty, every clause vertex is forced, and every variable vertex is dominated by a clause neighbor. Thus the formula accounts for **all** dominating sets, including the empty variable selection.

For a block of width w, a nonempty selection has 2^w-1 possibilities. Set rho_w=1/(2^w-1), q_w=2^{-w}. After dividing the number of dominating sets with each given empty-block indicator vector by the common factor 2^E prod_blocks (2^w-1), its exact weight is

    w(omega) = prod_{empty blocks} rho_w * 2^{-F(omega)}.              (2)

Consequently a uniform dominating set has empty-pattern law given by (2) divided by its sum Z. Given the pattern, nonempty block selections are independent uniform nonempty subsets, and free clause selections are independent fair bits. Empty-pattern counts at a site with s blocks of width w have unpenalized weight binom(s,k) rho_w^k. Their sum is A_i=(1+rho_w)^s, and normalizing this sum gives the binomial law Bin(s,q_w).

Write W_A=prod_{i in A} A_i, W_B=prod_{j in B} A_j. For all sufficiently large t, uniformly over admissible s_j,

    0.8 r <= log A_i <= 1.2 r,    s_i rho_w <= 1.2 r,
    0.8 r <= s_i q_w <= 1.2 r.                                      (3)

These inequalities follow from the fixed endpoint ranges for s_i and -log(1-q_w)/q_w -> 1. If one side has no empty blocks, F=0, so Z>=W_A and Z>=W_B.

## 4. Two phases and balancing without an exact symmetry gadget

The support on a side is the set of sites there having k_i>0. Call a side high if its support size is at least epsilon m, and low otherwise. Let P_A and P_B be the events that precisely A, respectively precisely B, is high. These events depend on the empty pattern only.

For either side, the sum of all unpenalized weights restricted to low support is at most

    sum_{0<=l<=epsilon m} binom(m,l) exp(1.2r l) <= exp(eta m).       (4)

Here choosing a support of size l and allowing arbitrary assignments on it only overcounts. The standard entropy bound sum_{l<=epsilon m} binom(m,l)<=exp(m H(epsilon)) follows by weighting the binomial expansion with epsilon/(1-epsilon).

If both sides are high, J supplies at least epsilon m/3 edges between active sites, hence F>=K epsilon m/3. Ignoring the penalty otherwise, its total normalized probability is at most

    exp(2.4 r m) * 2^{-K epsilon m/3} / exp(0.8 r m)
     <= exp(-2 r m).

If both sides are low, (4) gives probability at most exp((2eta-0.8r)m). Thus uniformly in the chosen s_j,

    Pr(P_A)+Pr(P_B) = 1-o(1).                                       (5)

In fact the error is exponentially small in m. If Z_A and Z_B are their unnormalized weights, setting every block on the other side nonempty shows, by (4), that

    W_A-exp(eta m) <= Z_A <= W_A exp(eta m),
    W_B-exp(eta m) <= Z_B <= W_B exp(eta m).                          (6)

The upper bounds discard penalties and allow arbitrary high-side patterns. The lower bounds are the one-side unpenalized sums minus their low-support contributions.

Initially put every s_j at its lower endpoint. Then log W_A/m -> r, log W_B/m -> 0.9r; (6) and eta<0.01r imply Pr(P_A)->1. When every s_j is at its upper endpoint, log W_B/m -> 1.1r and Pr(P_A)->0.

Now increase the s_j one at a time by one block, in any fixed order, from the lower to the upper endpoint. A newly added B-block that is nonempty contributes relative weight one in (2), and leaves every existing pattern's penalty and support unchanged. If it is empty, the weight relative to the same old pattern is at most rho_b, since adding an empty block can only increase F. Thus if Z,Z' are consecutive partition sums, Z<=Z'<=(1+rho_b)Z; for either phase event its new numerator lies between its old numerator and that numerator plus rho_b Z. In particular its probability changes by at most rho_b. Since rho_b tends to zero, at the first step crossing Pr(P_A)<=1/2 the probability is 1/2+o(1). By (5), the other phase also has probability 1/2+o(1).

Choose these values of s_j. This elementary discrete intermediate-value argument is important: exact equality of the two local block partition sums is unnecessary. It remains valid although adding a block adds clause vertices and changes the common normalization factor, because (2) has already removed that factor.

## 5. Empty-block concentration within each phase

Let T_A=sum_{i in A} k_i, T_B=sum_{j in B} k_j, and let M_A=m s_A q_a, M_B=sum_j s_j q_b be their unpenalized means.

Under the unpenalized high-side law, T_A or T_B is a sum of independent Bernoulli variables with mean M<=1.2 r m. For u=theta r m, the usual exponential-moment proof yields

    Pr_0(|T-M|>u) <= 2 exp(-theta^2 r m/6).                         (7)

For completeness, use log E exp(z(T-M))<=M(e^z-1-z) and the corresponding expression with -z. For |z|<=1, e^z-1-z<=z^2. Taking z=theta/2 gives exponent at most -theta^2 r m/2+0.3 theta^2 r m=-theta^2 r m/5, stronger than (7).

Restricting to P_A, drop the interaction penalty and all high-side support restrictions. Then the weight with |T_A-M_A|>u is at most W_A * 2 exp(-theta^2 r m/6) * exp(eta m), by (4) and (7). Division by Z>=W_A makes it o(1). The same holds for B in P_B.

On the low side, the total unpenalized weight with support size less than epsilon m but T>u is at most

    exp(-u) sum_{l<=epsilon m} binom(m,l) exp(1.2 e r l)
     <= exp(-3 theta r m/4).                                       (8)

Indeed multiply by exp(T), summing the weight of each block gives 1+e rho_w, and use s_i rho_w<=1.2r from (3). Multiplying by the unrestricted weight W_A or W_B of the high side and dividing by Z shows the corresponding event has probability o(1). Equations (5)--(8) give, with total error o(1), either

    P_A: |T_A-M_A|<=theta r m,  T_B<=theta r m,
    P_B: |T_B-M_B|<=theta r m,  T_A<=theta r m.                     (9)

Each case has probability 1/2+o(1).

There is one more concentration fact. The product law on empty-block indicators, with independent probabilities q_w, becomes the actual law (2) by tilting with 2^{-F}. The function F is increasing in every indicator and 2^{-F} is decreasing. Product-measure Harris correlation therefore gives E[F 2^{-F}]<=E[F] E[2^{-F}]. This elementary form follows by induction on the number of Bernoulli coordinates, conditioning on the last coordinate and observing that an increasing and a decreasing function of one bit have nonpositive covariance. Since distinct A/B site counts are independent under the product law, (3) and the edge bound on J give

    E_actual F <= E_0 F <= K D m (1.2r)^2.

Markov's inequality yields Pr_actual(F>theta r m t)=O(1/t)=o(1). All constants, including D,K, are fixed before t grows. Hence we may adjoin F<=theta r m t to (9), with error o(1). This avoids requiring a more detailed estimate of the soft interaction energy.

## 6. Size phases, with room for all-order padding

For a uniform nonempty subset of a w-vertex block let

    mu_w = w 2^{w-1}/(2^w-1),
    alpha_A = m s_A (mu_a-a/2) = mu_a M_A,
    alpha_B = sum_j s_j (mu_b-b/2) = mu_b M_B.

The last equalities use mu_w q_w=mu_w-w/2. Given the entire empty pattern, the expected variable-set size is

    N/2 + alpha_A + alpha_B - mu_a T_A - mu_b T_B.

The expected clause-set size is E/2+F/2. Put h=r m t. By (9), the conditional expectation of the full size differs by at most 1.5 theta h from the appropriate center

    u_A = (N+E)/2 + alpha_B,     u_B = (N+E)/2 + alpha_A.

The two centers differ substantially, uniformly over all balancing values of s_j. Indeed a/t->1/3, b/t->2/3, M_A/(rm)->1, M_B/(rm)>=0.9+o(1) and mu_w/w->1/2, so

    u_A-u_B = alpha_B-alpha_A >= (2/15+o(1)) h >= h/10.             (10)

Conditionally on the pattern, variable and clause selections are independent across the nonempty blocks and free clauses. Each nonempty block contributes variance at most w/2, since the binomial Bin(w,1/2) has second moment about w/2 equal to w/4, and conditioning it on being positive divides this bound by at most 1-2^{-w}>=1/2. Each free clause contributes variance 1/4. Thus the conditional variance of the size is at most (N+E)/2.

We now bound the order. The base graph satisfies, for all large t,

    E <= 4 K D r^2 m 2^t,  N <= 4 r m t 2^b=o(m 2^t).
    N+E <= U_t := 6 K D r^2 m 2^t.

As m=ceil(C 2^t/t^2), U_t is eventually increasing, U_{t+1}/U_t ->4, and U_t=Theta(4^t/t^2). For any sufficiently large desired order n, take t with U_t<=n<U_{t+1}. Add R=n-(N+E) new clique vertices, having no clause neighbors. The padded graph is simple connected split, minimum degree exactly t. Its domination polynomial is

    D_padded(x) = D_base(x)(1+x)^R - x^E,   if R>0;                 (11)
    D_padded(x) = D_base(x),               if R=0.

To verify (11), augment a base dominating set with arbitrary new vertices. Every extension containing at least one old or new clique vertex dominates all clique vertices, while the old clauses have exactly their old constraints. If no clique vertex is selected, all old clauses must be selected. That unique base choice dominates the base, but its extension with no new clique vertex fails to dominate the new vertices when R>0. Conversely these are all possibilities for a dominating set of the padded graph, so exactly the displayed monomial is removed.

First consider the distribution before that unique removal: add R independent fair bits to a base uniform dominating set. The centers become u_A+R/2 and u_B+R/2, with the same gap. The conditional variance is at most n/2. For large t, n<U_{t+1}<=5U_t, so

    n/h^2 <= 30 K D 2^t/(m t^2) <= 30 K D/C = 3*10^{-11}.

Chebyshev at distance h/200 from the conditional mean gives failure probability at most 6*10^{-7}. On the good phase events (9) with F<=theta h, the conditional mean error is at most 1.5 theta h, and 1.5theta+1/200<1/100. The removed choice in (11) has probability at most 2^{-E} in the unconditioned extension law (all clique variables selected already allow 2^E dominating sets), so conditioning it away costs o(1).

It follows that for every sufficiently large n the uniform dominating-set size has two intervals I_A,I_B, each of radius h/100 about the padded center, separated in center by at least h/10, each carrying probability at least 0.49, and with total probability outside their union less than 0.001. Here h tends to infinity. In fact (9), (10) and the Chebyshev bound give stronger constants, but these suffice.

For the resulting coefficient sequence, take a third interval of radius h/100 centered at the midpoint between the two centers. It is disjoint from and ordered between the other two intervals. Each interval contains 2h/100+O(1) integer ranks. Some coefficient in each high-mass interval is at least its average mass per rank, after division by the total number of dominating sets. Some coefficient in the middle interval is at most its average mass per rank. Since 0.49>0.001, these give a strict valley d_i>d_j<d_k with i<j<k for all large t. (All windows lie in [0,n] for large t, since h/n tends to zero.) This contradicts unimodality. Thus (11) produces ordinary-domination counterexamples at **every** sufficiently large order n.

Finally n lies between U_t and U_{t+1}, so log_2 n=2t-2log_2 t+O(1) and hence

    t = (1/2)log_2 n + log_2 log_2 n + O(1).

Since the counterexample has minimum degree t, c(n)>t. This proves the desired ordinary lower bound and, together with the upper manuscript, the stated O(1)-sharp threshold.

## 7. Total-domination transfer, even and odd orders

Given a connected simple graph G, let B(G) have two copies of V(G), with edges from the first to the second copy exactly at pairs (u,v) for which u=v or uv is an edge of G. It is connected bipartite, with minimum degree delta(G)+1. A subset totally dominates B(G) exactly when its choices on each side independently dominate G in the ordinary sense: each open neighborhood of a vertex in one copy is the closed neighborhood of its original vertex in the opposite copy. Therefore

    D_t(B(G),x) = D(G,x)^2.                                         (12)

For G from Section 6, two independent size draws give three intervals of radius 2h/100, centered at twice each of the two padded centers and at their sum. Each has mass at least 0.49^2 (the sum center at least 2*0.49^2), their union has probability at least (1-0.001)^2, and consecutive centers differ by at least h/10. A midpoint interval of the same radius between two consecutive centers fits strictly between the high-mass intervals, because 4*(2h/100)<h/10. The equal-length average argument therefore gives a strict valley for (12). This covers every sufficiently large even order 2n.

For odd order 2n+1 add a nonadjacent twin of one vertex v in one part of B(G). The new graph is simple connected bipartite and its minimum degree is at least that of B(G). Project any vertex subset by replacing the pair of twins with v when at least one is selected. A subset totally dominates the new graph if and only if its projection totally dominates B(G): the two twins have identical open neighborhoods, and every other vertex's incidence with them is determined for domination purposes by whether either is selected. Every old totally dominating set not containing v has one lift and every old set containing v has three lifts; any lift increases size by at most one. Under a uniform new total dominating set the projected old distribution is thus tilted by a factor in [1,3], divided by its expectation. The three old high-mass intervals, enlarged by one on each end, each retain probability at least 0.49^2/3>0.08, and the probability outside them is at most 3*(1-(1-0.001)^2)<0.006. Their gaps still allow a midpoint interval of the same length for all large h. The averaging argument again gives a strict valley. This covers every sufficiently large odd order. Since replacing n by 2n or 2n+1 changes the degree-threshold expression by O(1), the matching lower bound for c_t follows.

## 8. Scope and reproducibility

This argument uses two independent mechanisms absent in the earlier lower bound: an expander relation of constant (though very large) degree prevents simultaneous extensive empty-block support, and a discrete monotone extension changes a phase probability by o(1) at each step, allowing two block types of unequal widths and a genuine linear-in-t phase shift. Private clause fillers are unnecessary. With m of order 2^t/t^2, the clause-order scale is m 2^t, rather than the earlier t^2 4^t scale. This is why the sign of the log-log term changes and matches the upper bound.

The exact small-instance diagnostic [expander-wide-block-check.py](../sims/expander-wide-block-check.py) checks (1), (2), the polynomial formula, the padding identity, and the discrete probability-change inequality on small examples; it is supplementary, not an assumption of the infinite proof. Local run PASS: 40 full graph polynomial enumerations, 80 padding identities, 180 exact phase-change inequalities. The existential relation is justified by the explicit union bound, and the balancing step by exact weights, with no numerical search needed.

The O(1) gap between upper and lower bounds is not optimized. No claim is made about a limiting constant term, optimal finite thresholds, or the full log-concavity of the upper-bound family below its central ranks. Literature priority for this sharper additive result remains subject to independent review. The previous upper proof and the leading lower bound are preserved under their immutable blob identifiers, and the original-problem count remains exactly one candidate for Pitchford's Open Problem 1 (the total-domination result is a companion).
