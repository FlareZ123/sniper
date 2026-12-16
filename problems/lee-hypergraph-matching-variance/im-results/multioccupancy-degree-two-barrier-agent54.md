# Multi-occupancy degree-two mediator barrier for arbitrary linear modules

Agent 54, 2026-12-11. Author proof, independent review and external priority assessment pending. Extends the earlier [clique mediator theorem](irregular-degree-two-clone-barrier-agent54.md) beyond literal cliques; no new original-question count.

## Theorem

Let H be finite linear of rank at most k>=2, with its physical edges partitioned into nonempty modules M_v indexed by a bipartite graph F=(A,B). Across modules the intersection relation is complete or empty according to adjacency in F. **Inside modules arbitrary intersections and arbitrarily many simultaneous selections are allowed.** Suppose F has no isolated vertices and every B vertex has degree at most two. Let positive physical edge activities be at most L, and let |b_e|<=B_0 be arbitrary physical score coefficients. Put

    D_k = max_{1<=c<=k, c integer} c(k-c)^2.

If L D_k<27, then

    Var(sum of b_e over selected physical edges) <= C(k,L) |V(F)| B_0^2.

Uniform over all internal modules, sizes, retained degrees, and individual activities. In particular at rank five this holds for all L<3/2, at rank four L<3, and rank three L<27/4. The same proof gives a uniform variance bound for bounded module-occupation scores even with isolated modules, since those indicators are independent. For physical additive scores the no-isolates qualification is necessary unless isolated internal matching sizes are bounded separately.

## 1. Exact generalized module activity

For a module v let Z_v be its internal matching partition function and w_v=Z_v-1, the total weight of its nonempty matchings. Its occupancy indicator means at least one internal edge selected. Since every cross pair intersects for adjacent modules and none for nonadjacent, these indicators have exactly the hard-core law on F with activities w_v. Conditional on the occupied modules, the internal nonempty matchings are mutually independent and weighted by their original activities.

Every nonisolated module has matching number <=k: choose any physical edge in a neighboring module, and observe that every edge of a matching inside this module must meet it at a different vertex. Thus every internal matching score has absolute value <=k B_0. Conditional variance across modules is at most k^2 B_0^2 |V(F)|, and conditional mean is an additive occupation score with coefficients at most k B_0. It is enough to prove the module-occupation bound for arbitrary coefficients of magnitude B.

## 2. New contact encoding of the *whole matching partition*

Choose one representative physical edge E_v in each A module. For an incident mediator m write c_{v,m} for the number of distinct vertices of E_v used by edges of m. Distinct B modules are mutually nonadjacent, so these contact sets are disjoint and

    sum_{m adjacent v} c_{v,m} <= k.

If a degree-two mediator m has neighbors v,u, their representatives are disjoint. Every physical edge in m meets each representative at exactly one point. Mapping to the ordered pair of these two points is injective by linearity. Furthermore every internal matching in m maps to an ordinary bipartite matching on the two contact sets, since selected edges have distinct contacts on both representatives. With a=c_{v,m}, b=c_{u,m}, all weights <=L give

    1+w_m = Z_m
       <= sum_{j=0}^{min(a,b)} C(a,j) C(b,j) j! L^j
       <= (1+bL)^a.                                      (1)

The last bound ignores the requirement of distinct right contacts: each of the a left vertices either chooses nothing or one of b weighted edges. No clique condition is used. This is the important difference from bounding merely the number of mediator alternatives.

## 3. Exact pair-factor influence

Eliminate every B vertex. Each degree-two mediator contributes a factor Z_m if both retained neighbors are vacant, and 1 otherwise. Degree-one mediators contribute unary factors. Treat parallel pair factors as distinct incidences. Degree-zero mediators are independent.

For any finite retained graph with these pair factors and arbitrary unary weights, the exact deletion recursion for a vertex's log odds telescopes the effects of successive neighboring vacancy multipliers. Each term has the form

    h(R,Z) = log(1+R) - log(Z+R),

where R is a child's occupancy odds after deletion and preceding multipliers, and Z=1+w_m. Its absolute derivative with respect to log R is bounded by

    K(Z) = (sqrt(Z)-1)/(sqrt(Z)+1).

This follows by maximizing R(Z-1)/((1+R)(Z+R)) at R=sqrt(Z). Its absolute derivative in log w_m is <=1. All fields are allowed. Each child has lost the preceding pair factor (and any parallel factors to the deleted vertex).

The scalar bound

    K(1+x)^2 <= x/27, x>=0,

follows on putting z=sqrt(1+x) from (z+1)^3-27(z-1)=(z-2)^2(z+7)>=0. Also K(Z^a)<=a K(Z) for positive integer a, because K(Z)=tanh(log Z/4), and tanh(s+t)<=(tanh s)+(tanh t) for s,t>=0 (or apply its addition identity). Thus (1) gives the *oriented* bound

    K(Z_m) <= K((1+bL)^a) <= a K(1+bL)
           <= a sqrt(b L/27).                             (2)

The asymmetry is useful: a is the local departing contact cost and b is the arriving cost.

## 4. Weighted finite contraction

Perturb the original module log activities in a score direction, log w_v(theta)=log w_v+theta c_v with |c_v|<=B. At a retained recursion node v reached through the preceding factor e, let D_v denote the total derivative of its current log odds. Its direct derivative, holding children fixed, is bounded by (1+2k)B: original field plus at most k prior unary/conditioning/telescoping multipliers and at most k current pair-factor terms, each with derivative magnitude at most B. (For a physical-score tilt one may equally use |(log w_v)'|<=kB_0 at zero.) Let c=c_{v,e}. Weight the derivative norm by sqrt(c). For a departing factor f connecting to u, put a=c_{v,f}, b=c_{u,f}. The coefficient from its weighted child norm to its weighted parent norm is at most

    sqrt(c) K(Z_f)/sqrt(b)
       <= sqrt(c) a sqrt(L/27).

The sum over child factors is at most

    sqrt(L/27) sqrt(c) (k-c)
       <= sqrt(L D_k/27)=rho<1.

The missing preceding incidence consumes c from the original contact budget. Previously deleted factors only improve the bound. The scaled direct derivative is at most sqrt(k)(1+2k)B. Summing the finite geometric series gives a uniform nonroot bound; the root's unscaled coefficient sum is <=k sqrt(L/27). Hence every retained log-odds derivative is bounded by

    (1+2k)B [1+k sqrt(k L/27)/(1-rho)].

This remains valid under any retained-vacancy conditioning: factors removed by it become unary multipliers, already included in the direct-derivative budget. The retained probability derivative is at most one fourth the log-odds bound. Each eliminated mediator's probability equals w_m/(1+w_m) times the probability its one or two retained neighbors are vacant. Write this last probability as a product of sequential conditional vacancy probabilities. Its derivative is bounded by the sum of at most two retained derivative bounds, and the prefactor derivative by B/4. Therefore all module marginal derivatives are O_{k,L}(B).

Finite Gibbs differentiation gives Var(sum c_v I_v)=sum c_v (d/dtheta) E_theta I_v at zero, hence O_{k,L}(B^2 |V(F)|). The conditional score decomposition of section 1 proves the asserted physical bound.

For k=3,4,5, D_k=4,9,18, respectively. These give the stated thresholds. The argument works even with unbounded module sizes and arbitrary within-module matching polynomials: only the contact encoding (1) and nonisolated matching-number bound were used. It is not a bound for arbitrary correlated multiport interactions in which some, but not all, cross pairs intersect. In particular branching degree >=3 on both sides of a complete-cross quotient remains outside this analytic theorem. This is a genuine non-clique multi-occupancy extension, rather than a restatement of the earlier clique result.
