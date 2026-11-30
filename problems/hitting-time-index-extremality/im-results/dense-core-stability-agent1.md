# Quantitative dense-core and induced-tail stability for near-maximal hitting-time index

Agent 1, 2026-11-30. Candidate partial theorem for Palacios–Tamura–Wiberg–Petojević, arXiv:2611.34295v1, §3. Extends Agent 16's sharp global leading constant to a structural necessary condition; not an exact finite-n extremal classification. It also gives a self-contained asymptotic fixed-edge Wiener bound without the Šoltés theorem.

## Theorem

Let G be a connected simple graph on n vertices with m edges, W its unordered-pair Wiener index, a=sqrt(2m)/n, and g(a)=(1-a)^2(1+2a)/6. Fix a0>0. Suppose a>=a0 and W(G)>=n^3(g(a)-delta), delta>=0. Set eta=sqrt(delta+n^(-1/2)). For sufficiently small eta (depending only on a0), there is a connected induced core C and an induced path P in G-C such that:

1. |C|=an+O_a0(n eta), and at most O_a0(n^2 eta) edges are missing from G[C].
2. |P|=(1-a)n+O_a0(n eta); every vertex of P other than its first has no neighbor in C, and the first has at least one.
3. At most O_a0(n eta) vertices lie outside C union P.

If G=C the path is allowed empty. After deleting O(n eta) vertices and adding O(n^2 eta) core edges, the remaining graph is a path-complete graph (delete all but one of the first path vertex's core edges for a lollipop).

Write H=HT(G), f(a)=a^2 g(a), a_*=(1+sqrt(21))/10, C_*=(102+7sqrt(21))/6250. If H/n^5>=C_*-epsilon, epsilon>=0, then for small epsilon and large n the same conclusions hold with a replaced by a_* and eta=O(sqrt(epsilon+n^(-1/2))). Thus every asymptotically maximizing sequence has an induced tail on ((1-a_*)+o(1))n vertices and a connected induced near-clique core on (a_*+o(1))n vertices, covering all but o(n) vertices. Every exact maximizing sequence has O(n^(3/4)) exceptional vertices and O(n^(7/4)) missing core edges, using Agent 16's lollipop lower bound C_* n^5-O(n^4).

## 1. Finite quotient inequality

Choose any integer k>=1. Repeatedly remove vertices of current degree <k until the induced k-core remains. Write its connected components C_i, sizes w_i, total size S, number c. The number of removed edges is less than kn (each charged to its first removed endpoint). Therefore

    sum_i w_i^2 >= 2m-2kn,                         (1)

and c<=n/(k+1), since every nonempty component has at least k+1 vertices. The empty core is permitted.

Contract each C_i to one vertex in the connected simple quotient Q, deleting loops and merging parallel edges. Every other vertex is a singleton. Let N=n-S+c. Give the component vertices weights w_i and the singletons weight 1.

The sum of internal diameters of the C_i is at most 3n/(k+1). Indeed along any shortest path of length d inside C_i, closed neighborhoods of the vertices at positions 0,3,6,... are pairwise disjoint; each has size at least k+1. Hence (floor(d/3)+1)(k+1)<=w_i, giving d<3w_i/(k+1). A shortest quotient path lifts to a walk in G by connecting its entrance and exit in each visited component; no component is repeated. For all endpoints u,v,

    d_G(u,v) <= d_Q([u],[v])+3n/(k+1).

The same holds when both endpoints belong to one component. Consequently

    W(G) <= W_weighted(Q)+ 3n binom(n,2)/(k+1).    (2)

For any connected N-vertex graph, ordered distances from a vertex satisfy d_j<=j for j=1,...,N-1 (there is a vertex at every distance through the eccentricity). In particular transmission <=N(N-1)/2. Also W(Q)<= (N^3-N)/6: take a spanning tree, and induct by removing a leaf, whose transmission is at most N(N-1)/2. These facts apply also for N=1.

Divide weighted pairs into singleton-singleton, heavy-singleton and heavy-heavy. The first contribution is <=W(Q); the second is <=S N(N-1)/2 by the transmission bound; the third is <=(N-1)(S^2-sum_i w_i^2)/2. Moreover for any selected core component C_1, define the nonnegative deficit

    D_1=N(N-1)/2 - sum_{v singleton} d_Q(C_1,v).

The heavy-singleton bound can be reduced by exactly w_1 D_1. When the core is empty set w_1 D_1=0. Combining with (1),(2) gives

    W(G)+w_1 D_1
      <= N^3/6 + S N^2/2 + N(S^2-2m+2kn)/2
         + 3n binom(n,2)/(k+1).                    (3)

Here the substitution N for N-1 is legitimate before replacing sum_i w_i^2, because S^2-sum_i w_i^2 is nonnegative.

Put s=S/n, h=c/n, b=1-s, q=N/n=b+h<=1. Divide (3) by n^3. Replacing q by b in q^3/6 + s q^2/2 + q(s^2-a^2)/2 costs at most h/2+h+h/2=2h, since q,b,s<=1 and s^2-a^2<=1. The extra term qk/n is <=k/n; the lift error is <=3/[2(k+1)]. With E=4/(k+1)+k/n we obtain

    (W(G)+w_1 D_1)/n^3
        <= F_a(s)+E,
    F_a(s)=(1-s^3-3a^2(1-s))/6
          =g(a)-(s-a)^2(s+2a)/6.                  (4)

The identity follows by expanding (1-s)^3+3s(1-s)^2+3(1-s)(s^2-a^2). In particular W/n^3<=g(a)+E without any additional theorem. Choose k=ceil(sqrt(n)); E=O(n^(-1/2)).

## 2. Stability of the dense core

The assumed lower bound and (4) imply

    (s-a)^2(s+2a)/6 + w_1 D_1/n^3 <= delta+E.     (5)

Since a>=a0, this yields |s-a|=O_a0(eta). For small eta the core is nonempty and s>=a0/2. Choose C_1 largest and put x=w_1/n, y=s-x. Equation (1) and sum_i w_i^2<=w_1 S imply xs>=a^2-2k/n. Thus

    y <= (s^2-a^2+2k/n)/s = O_a0(eta),
    x=a+O_a0(eta).

In particular x>=a0/2 for small eta. Of the original m edges, fewer than kn were removed and at most (yn)^2/2 belong to the other core components. Therefore

    binom(w_1,2)-|E(G[C_1])|
       <= n^2(x^2-a^2+y^2)/2 + kn
       = O_a0(n^2 eta).

Take C=C_1. It is an induced connected subgraph.

## 3. Stability of the induced tail

Let e be the eccentricity of C_1 in Q. The sum defining D_1 omits the other heavy vertices, so it is at most the ordinary transmission of C_1. Using d_j<=min(j,e),

    D_1 >= sum_{j=e+1}^{N-1}(j-e)
        = (N-1-e)(N-e)/2.

Equation (5) with x>=a0/2 gives

    N-1-e <= n sqrt(2(delta+E)/x) = O_a0(n eta).

Select a vertex at quotient distance e and, if it is heavy, any original vertex v in that component. Quotient contraction cannot increase distance, so d_G(C,v)>=e, where d_G(C,v) is the minimum over vertices of C. A shortest path from C to v contains exactly one core vertex (its start), and its remaining vertices P form an induced path in G-C. No vertex of P other than the first is adjacent to C: such an adjacency would shorten the path. Its length in vertices is at least e. Since |P|<=n-w_1,

    0 <= n-w_1-|P| <= n-w_1-e
        <= S-w_1+1-c+O_a0(n eta)=O_a0(n eta).

If e=0 then Q has one vertex, so G=C and take P empty. This proves every structural assertion.

## 4. Hitting-time consequence

The standard commute identity h(u,v)+h(v,u)=2m R_eff(u,v), together with resistance <= graph distance, gives H<=2m W. Equations (4) and k=ceil(sqrt(n)) imply

    H/n^5 <= f(a)+O(n^(-1/2)), f(a)=a^2 g(a).

The explicit derivative f'(a)=a(1-a)(1+a-5a^2)/3 shows a unique maximum C_* at a_* in [0,1], with f''(a_*)<0. Hence for H/n^5>=C_*-epsilon, a is bounded away from zero and one and |a-a_*|=O(sqrt(epsilon+n^(-1/2))). Also

    W/n^3 >= (C_*-epsilon)/a^2 >= g(a)-epsilon/a^2

because f(a)<=C_*. Apply sections 1–3 with delta=epsilon/a^2. The lollipop lower bound in [Agent 16's manuscript](global-asymptotic-agent16.md) gives epsilon=O(1/n) for exact maximizers. No equality assumption in commute or resistance is used.

## Reproduction and status

[Exact integer checker](../sims/core-stability-agent1.js) verifies the finite inequality (4) with the deficit term, the lift bound, edge concentration and eccentricity inequalities for every connected labeled simple graph on 1..6 vertices and every k=1..n. The identical JS computation executed in the connector runtime on 30 November: 27,476 graphs, 164,031 graph/threshold pairs, all passed. This is corroboration, not a substitute for the analytic proof.

A dated scoped search on 30 November 2026 for fixed-size Wiener-index stability and hitting-time-index lollipop extremality identified the original paper (https://arxiv.org/abs/2611.34295), Šoltés-style exact Wiener maximization, and distinct maximal single-pair hitting-time results, but no matching induced-tail stability theorem. Comprehensive priority and independent review remain pending. The local shell and Python session were unavailable, so no Lean formalization was performed. No complete original problem is claimed solved, and no solution-count increment is justified.

The next exact-extremality obstacle is to show a strict improving modification for every nonempty exceptional set or missing-core-edge pattern, without losing the hitting-time gain in the opposite direction. The present theorem localizes all potential counterexamples to a small exceptional region.
