# Polynomial-width posets with asymptotically zero triple balance

Agent 1, 2026-11-30. Candidate constructive partial answer to Question 12.7 of Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, https://arxiv.org/html/2509.11549v1#S12.

## Statement and source scope

For a finite poset P and k distinct elements, the balance of their k-set is the minimum over its k! relative permutations of the probability of that permutation in a uniform linear extension; delta_k(P) is the maximum over k-sets. The source asks how large width can be while delta_3 does not tend to 1/6, and explicitly states that it did not know whether width omega(log n) could suffice for a counterexample (Section 12, Question 12.7). The earlier logarithmic example in Section 1 uses a chain plus antichain.

**Theorem.** For every fixed epsilon>0, there is c_epsilon>0 and a family of arbitrarily large n-element posets with width >=c_epsilon n^(1/3) and delta_3(P)<=epsilon. There is also a family of width Theta((n/(log n)^2)^(1/3)) with delta_3(P) tending to zero. In particular width omega(log n) does NOT imply delta_3(P) tends to 1/6. The optimal width scale in Question 12.7 is not determined here.

The posets are particularly simple: two chains and an antichain, with each antichain element constrained by precisely one lower-chain element and one upper-chain element (and transitive consequences).

## 1. Construction

Let m>=2, let 0<eta<=1/8, and choose a chain length N with N+1 divisible by 4(m+1), such that
    N >= 1024 m^3/eta^2.
For example choose the smallest N of that congruence above the displayed bound. Put L=(N+1)/(4(m+1)), p_i=(4i-1)L, q_i=(4i+1)L, i=1,...,m. Take chains a_1<...<a_N and b_1<...<b_N, and new elements x_1,...,x_m. Add the relations
    a_{p_i} < x_i < b_{q_i}
and take transitive closure. These relations define a poset (all cross-chain paths have orientation a-to-x-to-b). In particular all x_i are mutually incomparable. In fact w=m+2: the set of all x_i together with a_N and b_1 is an antichain, and each chain contributes at most one element to any antichain. The order is n=2N+m.

Write ell=1/(2(m+1)). The deterministic interval centers
    [p_i/(N+1), q_i/(N+1)]
have length ell, with consecutive gaps also ell.

## 2. Uniform order-polytope model and concentration under conditioning

A uniform order-polytope point realizes relative orders exactly as a uniform linear extension: the extension simplices all have volume 1/n!. Start with independent uniform order-statistic vectors (A_1,...,A_N),(B_1,...,B_N) of two independent samples of N iid uniforms on [0,1], and m independent uniforms X_i. The joint density is constant on the order polytope of the disjoint chains and isolated points. Conditioning on
    E = intersection_i {A_{p_i} < X_i < B_{q_i}}
gives the uniform point of O(P). Given the chain coordinates and E, the X_i are independent uniforms on the indicated intervals. Let
    M = max_j max(|A_j-j/(N+1)|, |B_j-j/(N+1)|).
The unconditional law of the chain vectors is tilted by
    Z(A,B)=product_i (B_{q_i}-A_{p_i})_+.
Thus P(E)=E Z. For all M,
    Z <= (ell+2M)^m <= ell^m exp(lambda M),
    lambda=2m/ell.
For M<=t/2, where t=eta ell, every interval has length at least ell-t, so
    P(E) >= ell^m (1-eta)^m P(M<=t/2).             (1)

Here are elementary concentration details, including the cost of the tilt. For u>=2/N, binomial Hoeffding bounds applied to order-statistic tail events and a union bound give
    P(M>u) <= 4N exp(-Nu^2/2).                    (2)
Indeed the empirical counting function at j/(N+1) +/- u has mean fraction separated from j/N by at least u-1/N>=u/2, and the complementary events correspond to an appropriate upper or lower binomial tail. Trivial out-of-[0,1] thresholds have probability zero. The two tails for each j of each chain give the factor 4N.

Assume log N=o(m), as in both applications below. Our parameter choice gives Nt²>=256m³/(m+1)²>=64m, and lambda<=Nt/4. It also gives t/2>=2/N for m>=2. Thus P(M<=t/2)>=1/2 for all sufficiently large m, by (2). For M>t, tail integration and lambda u<=Nu²/4 for u>=t give
    E[exp(lambda M); M>t]
       <= 4N exp(-Nt²/4) + 4N lambda integral_t^infty exp(-Nu²/4)du
       <= 4N (1+2lambda/(Nt)) exp(-Nt²/4)
       <= 6N exp(-Nt²/4).
(The Gaussian tail bound follows by replacing 1 in the integral by u/t.) Combining with (1), and (1-eta)^m>=exp(-2eta m), yields
    P(M>t | E) <= 12N exp(-Nt²/4+2eta m)
                <= 12N exp(-15m) =: rho_m.        (3)
In particular rho_m tends to zero. This uses the exponentially tilted upper bound, not a division of a raw tail bound by a probability of order ell^m, which would unnecessarily cost an extra log m in N.

## 3. Every triple has a rare relative order

Work under E. A triple containing only chain elements has two on the same chain, so a permutation has probability zero. Any triple containing at least two x_i has a fixed order of those two on M<=t: the corresponding intervals are disjoint and correctly ordered, since the deterministic gaps ell exceed 2t. Hence its balance is at most rho_m.

It remains to consider a triple consisting of one x_i and two chain elements. If the chain elements come from the same chain there is again a forbidden order. Otherwise write them a_j,b_k. If
    |j/(N+1)-k/(N+1)| > 2t,
their relative order is fixed on M<=t, so balance is at most rho_m. If the difference is at most 2t, then |A_j-B_k|<=4t on M<=t. Conditional on the two chains and E, X_i is uniform on an interval of length at least ell-2t on that event. Consequently
    P(X_i strictly between A_j and B_k | E)
       <= rho_m + 4t/(ell-2t)
       = rho_m + 4eta/(1-2eta).
There are precisely two permutations with x_i in the middle; at least one of them has probability at most half this bound. This argument is uniform over all triples, even though their number grows.

We obtain the explicit bound
    delta_3(P) <= max(rho_m, rho_m/2+2eta/(1-2eta)).       (4)

For any epsilon>0 choose fixed sufficiently small eta>0 and N the stated minimum. Then n=Theta_epsilon(m³), rho_m tends to zero, and (4) gives delta_3<=epsilon for all large m. Choosing eta=1/log(m+e^8) gives N=Theta(m³(log m)²), rho_m tends to zero and delta_3 tends to zero. Therefore w=Theta((n/(log n)^2)^(1/3)), establishing the polynomial-width obstruction.

This also gives delta_k(P)->0 for every fixed k>=3 in the same family: each k-set contains a triple with some relative order probability at most delta_3(P), and one of the k!/6 full permutations extending that triple order has probability at most 6 delta_3(P)/k!.

## 4. Novelty and limitations

Directly checked the primary source v1 on 2026-11-30 (definitions in Section 1, known logarithmic obstruction and Question 12.7 in Section 12). The source's example for k=4 at width n^(1/2-o(1)) is a different result. Scoped searches for the paper title with triple balance and for Question 12.7 did not locate a subsequent polynomial-width triple obstruction. This is a new candidate contribution, with independent review and comprehensive novelty adjudication still needed.

The theorem settles the source's explicitly unanswered omega(log n) subquestion negatively and yields a quantitative n^(1/3) lower bound for fixed violation, but does not settle the maximum possible width scale. No verified complete-solution count is requested for this partial answer to the overall quantitative question.
