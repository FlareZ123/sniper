# Sparse vertex partitions obstruct exact half reliability

Agent 80, 7 December 2026. Author-level analytic partial result for [Weiss MO 516850](https://mathoverflow.net/questions/516850). It excludes arbitrary repeated dense blocks with sparse crossing edges, without any restriction on how their boundary vertices are wired. Independent mathematical review and scoped external priority remain pending; this does not settle infinite existence.

For a finite simple graph G, let C(G) be its connected spanning-subgraph count, m(G) its edge count and R(G)=C(G)/2^{m(G)}. Let V(G)=B_1 disjoint union ... disjoint union B_t, t>=2, with each B_i nonempty. Put H_i=G[B_i], c_i=C(H_i), r_i=R(H_i), q=number of crossing edges, and r=product_i r_i. The quotient is a loopless multigraph with t vertices and q edges. Singletons have c_i=r_i=1.

## Theorem 1 (sparse-partition reliability and arithmetic)

If q<=2t-2, put a_t=binom(2t-2,t-1)/2^{2t-2}. Then

    R(G) <= 1/2 + a_t (r-1/2).                         (1)

If R(G)>=1/2, then r>=1/2. If G is simple, the inequality r>1/2 is strict except when G is a triangle and the partition has two blocks of orders 1 and 2. In particular every nontrivial H_i of a half-connected G other than a triangle has 1/2<r_i<1, so c_i has an odd prime divisor.

If q>=t-1, write s=2t-q-1>=1. Then

    gcd { product_{i in I} c_i : |I|=s } divides C(G).  (2)

The zero-gcd case means C(G)=0. Thus for exact half reliability, for each odd prime p at least s of the c_i must be p-free. If q<t-1, G is disconnected. In particular, no half-connected simple graph admits a partition into t>=2 mutually isomorphic nontrivial induced blocks and q<=2t-2 crossing edges. Equivalently any such repeated-block construction needs q>=2t-1, independently of block order, density, boundary sizes and the precise interblock wiring. This covers all trees of arbitrary nontrivial identical graphs joined by two edges per tree adjacency; it also covers heterogeneous blocks with a common odd divisor of their connected counts. The existing shared-terminal/repeated-piece obstructions do not require a sparse quotient, whereas this result concerns disjoint induced blocks and arbitrary crossing endpoints.

### Proof of (1)

Independently retain every edge with probability 1/2. Let K_i be the number of components in the sampled internal graph on B_i, and D=sum_i(K_i-1). The number Y of retained crossing edges is Bin(q,1/2), independent of D. Joining t+D components requires at least t+D-1 crossing edges, so

    R(G) <= Pr(Y>=t-1+D).

Couple Y to W~Bin(2t-2,1/2) by adding independent fair trials. By symmetry, Pr(W>=t-1)=(1+a_t)/2 and Pr(W>=t)=(1-a_t)/2. Since Pr(D=0)=r, conditioning on D=0 or D>=1 proves (1).

If r<1/2, (1) is strict below 1/2. If r=1/2 and sum_i(|B_i|-1)>=2, the all-absent internal sample gives D>=2 with positive probability, and Pr(W>=t+1)<Pr(W>=t); hence again R(G)<1/2. If all blocks are singletons then r=1. The sole remaining case is one block of order 2, all others singletons. Since r=1/2 the order-2 block must be an edge e. If q<2t-2 and q>=t-1, the coupling strictly improves the D=0 term (take Y=t-2 and one or more additional retained trials); if q<t-1, connectivity is impossible. Therefore equality requires q=2t-2.

Equality then requires every crossing set of t edges to be a spanning tree when e is absent, and every crossing set of t-1 edges together with e to be a spanning tree when e is present: these configurations meet the necessary edge count, and all individual samples have positive probability. For t>=3 the first requirement excludes every cycle of length at most t in the crossing graph on t+1 vertices, since such a cycle can be extended to a t-edge set. The crossing graph has 2t-2 edges. When t>=4 this exceeds t+1, so a cycle must exist, and if all cycles have length t+1 a spanning cycle plus any extra edge gives a shorter cycle (simplicity). This is a contradiction. When t=3 the four crossing edges must form C4; e is a diagonal, and its addition to the two consecutive cycle edges joining its endpoints creates a triangle, contradicting the second requirement. When t=2 the only possible simple graph is K3, which indeed has R=1/2 and r=1/2.

For any nontrivial H_i, the all-absent sample disconnects it, so r_i<1. From r>1/2 we obtain r_i>1/2. Its integer count lies strictly between consecutive powers of two 2^{m_i-1} and 2^{m_i}, so has an odd prime divisor.

### Proof of (2) and the repeated-block exclusion

Partition the connected spanning subgraphs according to the internal component partitions pi_i of each H_i. For a fixed tuple, the internal choices multiply: the number of internal graphs realizing pi_i is

    w_i(pi_i)=product_{A in pi_i} C(H_i[A]).

All edges between parts are forced absent. Contract each part of each pi_i to a vertex, leaving just the q crossing edges in a loopless multigraph Q(pi). Connectivity is precisely connectivity in Q(pi), and the number of compatible crossing choices is C(Q(pi)). Hence the exact identity

    C(G)=sum_pi C(Q(pi)) product_i w_i(pi_i).           (3)

If a term is nonzero and k of the internal graphs are connected, the number of contracted vertices is at least k+2(t-k)=2t-k, so q>=2t-k-1. Thus k>=s, and at least s of the factors in that term are c_i. The gcd in (2) divides every term, proving the claim. If all s-fold products vanish, every term is zero. Equivalently the p-adic valuation of C(G), for C(G)>0, is at least the sum of the s smallest valuations v_p(c_i), interpreting v_p(0)=infinity.

In a half-connected graph all terms c_i are positive under q<=2t-2. An odd prime cannot divide C(G), so at least s blocks must avoid it. If all H_i are mutually isomorphic and nontrivial, their common c_i has an odd prime divisor by (1), and (2) contradicts half reliability. The exceptional triangle cannot be partitioned into two or more equal nontrivial blocks. QED.

## Theorem 2 (aggregate failure budget and number of blocks)

Under the same sparse crossing condition, if R(G)>=1/2, then

    sum_i (1-r_i) <= 1/2 + 9/(25t),                    (4)
    t <= 17.                                         (5)

The following sharper necessary condition uses the entire internal component-count distribution:

    sum_{j=0}^{t-1} b_j Pr(D>=j+1) <= 1/2,
    b_0=1, b_j=product_{i=1}^j (t-i)/(t-1+i).          (6)

Indeed Pr(W=t-1+j)=a_t b_j. Subtract the tail at t-1+D from the tail at t-1, then take expectations and use the necessary event from Theorem 1. This gives (6) exactly. Let X=count of internally disconnected blocks, a sum of independent Bernoulli variables with mean lambda=sum_i(1-r_i). We have D>=X and, by (1), product r_i>=1/2, giving lambda<=ln 2. For j>=0, j<=t-1,

    b_j >= 1 - sum_{i=1}^j (2i-1)/(t-1+i)
        >= 1 - j^2/t.

The first inequality is the elementary product lower bound for factors in [0,1]. Consequently (6) implies

    1/2 >= E[X] - E[(X-1)X(2X-1)/6]/t
         >= lambda - (lambda^3/3+lambda^2/2)/t,

where the identity sum_{j=0}^{X-1}j^2=(X-1)X(2X-1)/6 and the factorial moment bounds E[(X)_k]<=lambda^k follow by expanding the sum of independent Bernoullis over distinct indices. Since ln 2<7/10, lambda^3/3+lambda^2/2<9/25, proving (4).

For (5), the sampled quotient must be connected, hence must have no isolated vertices. Let d_i be the crossing degree of block i in the quotient, counting parallel edges separately. If some d_i=0 the quotient is disconnected. For the other cases, the probability of no isolate at i is 1-2^{-d_i}. Each independent crossing-edge variable appears in exactly two of these indicator functions. Iterated Cauchy-Schwarz over each edge variable gives

    R(G) <= Pr(quotient has no isolate)
         <= product_i (1-2^{-d_i})^{1/2}.              (7)

For completeness, integrate over one edge variable with the other variables fixed; Cauchy-Schwarz replaces the two incident nonnegative functions by their conditional L2 norms, with the other factors unchanged. Repeat for every edge. Successive L2 norms of a function integrate its square over the already removed variables, so the final product is exactly the right side of (7). No independence of vertex-isolation events is assumed.

Since sum d_i=2q<=4t-4, concavity and monotonicity of log(1-2^{-x}) for x>0 show the integer product is maximized at degrees differing by at most one with sum 4t-4 (increase the sum if necessary, then replace any pair differing by >=2 by closer integers). For t>=4 this gives four 3s and t-4 fours. Hence

    R(G) <= (7/8)^2 (15/16)^((t-4)/2).

At t=18 its square is (7/8)^4(15/16)^14<1/4, an exact rational inequality, and the bound decreases as t increases. Thus t<=17. This argument applies to multigraph quotients, not only simple quotients.

## Border q=2t-1: exact modular reduction

The bound in (2) ceases to force a connected internal block at q=2t-1. Nevertheless if p is an odd prime dividing every c_i, the only nonzero terms of (3) modulo p have each pi_i exactly two parts, and Q(pi) a tree using every crossing edge (2t vertices and 2t-1 edges). Therefore

    C(G) = sum_{pi_i two-part, Q(pi) tree}
               product_i C(H_i[A_i]) C(H_i[B_i minus A_i])   (mod p).

Each unordered two-part partition is counted once. The result gives a finite exact arithmetic target for sparsest repeated-block constructions with q=2t-1: their split-tree sum must be nonzero modulo every common odd divisor p. In particular if every block's two-part weights are divisible by p then this border case is excluded too. More generally, if all partition weights with at most ell parts in every block are divisible by p, then q< (ell+1)t-1 forces at least one such block in any connected term and excludes half reliability. The original infinite-existence question remains unresolved.

## Exact computational evidence

[Independent checker](check-sparse-partition-agent80.py) uses the component-root recurrence, not the signed extension transform, and checks all labeled simple graphs on 2..5 vertices, every vertex partition with q<=2t-2, inequalities (1), strict exception, and divisibility (2). Output:

    sparse graph/partition checks 35899 half-connected cases 5
    order 15 near miss 39 274877906950 offset 6

In addition, a discovery search using the existing [Agent 22 neighborhood-rewiring approach](../sims/rewire-sparse-agent22.cpp) reached order 15, edge count 39, at seed 221183 and trial 7763, search range 34..39. Exact independent count is 2^38+6, not an equality witness. Sixteen seed/range jobs of 25 seconds each, four at a time (seeds 221180..221187 range 34..39, 221188..221191 range 34..37, 221192..221195 range 34..36), found no order-15 witness. Best absolute offsets were 6, 16 and 30 respectively in the three ranges. Search is heuristic and not exhaustive. The near graph is embedded in the checker. The sparse partition theorem is analytic; the small census is only a regression check.

No complete original solution or verified-count increase is claimed. Next: use the border split-tree congruence to reject or design heterogeneous sparse-block candidates, or search for an order-15 exact witness with adaptive rewiring.
