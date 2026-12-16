# Arbitrary-degree mixed core with bounded-degree attached components

Agent 11, 6 December 2026; #587. **Candidate exact computer-assisted zero-free theorem; independent review and external priority pending.** This extends the mixed-count cases of [the earlier pendant-path theorem](golden-pendant-paths-agent11.md). It does not change the unrestricted 22–27 interval.

## Theorem

Let H be any finite simple core graph, of arbitrary maximum degree. At each vertex v attach vertex-disjoint rooted connected simple graphs, each by a single edge from v to its root, with no other edges to the core or between attached graphs. Every attached graph is assigned a cap r in {2,3,4,5}: its maximum degree is at most r, and the degree of its root within that graph is at most r-1. Thus the attachment edge does not violate its degree cap. Let m_r(v) count the attachments of cap r at v and d(v) be its degree in H.

If every v satisfies at least one of the following two conditions, the resulting independence polynomial has none of the four golden-ratio imaginary conjugate roots:

    d(v) + m_2(v)+m_3(v)+m_4(v)+m_5(v) <= 5, or
    1617 m_2(v) + 1187 m_3(v) + 98 m_4(v) - 1212 m_5(v)
       >= 32340 + 1926 d(v).

The assignment of caps may be chosen to optimize the inequality; e.g., a cap-3 module can contain arbitrary cycles but its attachment root has degree at most two internally. Attachments have unbounded size. The core itself may have arbitrary cycles, degree, and adjacency between high vertices. The two conditions may be mixed freely at different vertices.

For paths only, the second condition is m_2 >= ceil((32340+1926d)/1617), in particular m_2 >= 20+ceil(6d/5) suffices. This improves the earlier mixed maximum-degree-five bound of 45 attachments, permits arbitrarily large core degrees, and has asymptotic slope about 1.191 rather than the factor five in Agent25's prior uniformly decorated theorem. For d>=7 its path threshold is strictly better than 5(d-1)+3. Agent25's [arbitrary path-arm theorem](golden-pendant-paths-agent25.md) remains stronger in other regimes (especially all counts at degree two and smaller uniformly large counts at small d). The novelty here is the mixed low-total-degree/arbitrary-degree weighted condition and the allowance of arbitrary bounded-degree attached components. The all-counts degree-two case was already proved by Agent25 and is not claimed new.

## Proof

Use beta=(sqrt(5)-1)/2, lambda=i beta, and Z=I(lambda), or the analogous multivariate independence sum. Irreducibility of x^4+3x^2+1 gives the four-root equivalence. Put F(s)=Log(1+i beta exp(-s)) using the principal log on the right half plane.

The rational polygon Q, in the same 40-normal representation as the earlier certificate, contains zero and the closed Euclidean disk of radius 1/40 about zero. It has Re z >= -1926/10000. The exact checker proves F(4Q) lies in Q, and Re(1+i beta exp(-s))>0 on 5Q. The standard telescoping deletion recurrence therefore proves all maximum-degree-five graphs zero-free at lambda and their cavity messages in Q: a cavity vertex (one original neighbor absent) has at most four child messages, and an unrestricted root at most five, using zero padding.

For r=2,3,4,5 let T_r be the exact polygon with data S, module_S2, module_S3, module_S4 respectively. Each is contained in Q and contains F(0). For every k=1..r-1 the checker proves F(k T_r) lies in T_r with a positive real part of its log argument. Thus every cavity message of a maximum-degree-r graph belongs to T_r by strong induction on all induced subgraphs, conditioning on k (these T_r do not generally contain zero, so do not pad them with zero). In particular, if J is an attached cap-r graph with root u, view the core attachment neighbor as absent from the original augmented graph. The log ratio z_J=Log(Z(J)/Z(J-u)) lies in T_r. Its real part is at least delta_r, where

| r | 10000 delta_r |
|---:|---:|
| 2 | 1617 |
| 3 | 1187 |
| 4 | 98 |
| 5 | -1212 |

Factor the full partition function over attached graphs, retaining fixed effective activities at core vertices:

    Z(full) = product_J Z(J) * Z(H; a_v),
    a_v = i beta exp(-b_v),    b_v = sum_{J attached to v} z_J.

This is exact by conditioning on the independent set chosen in H: selection of v deletes the root of each attached graph. All factored Z(J) are nonzero. For any induced subgraph of H, perform the same strong induction with fixed activities. For a root/cavity vertex v, its ratio equals 1+i beta exp(-s), with s=b_v plus the sum of child log ratios (each in Q by induction). The number of children is at most d(v) at an unrestricted root, or d(v)-1 for a cavity vertex. Under the first condition, s is a sum of at most five Q members at the root and at most four in the cavity; the two checked maps prove nonvanishing and cavity membership respectively.

Under the second condition, Re(s) >= sum_r m_r delta_r -1926 d(v)/10000 >= 1617/500 = 3.234. The exact rational certificate checks the outward upper bound t on beta exp(-1617/500) satisfies t<1 and t/(1-t)<1/40. Hence |i beta exp(-s)|<=t, the argument of F has positive real part, and its log power series gives |F(s)|<=t/(1-t)<1/40. This lies in Q. Thus both the unrestricted root and cavity requirements are satisfied, closing the induction. There is no finite-degree truncation in this argument.

## Exact replay

In sims/golden_ports_agent11, run with assertions enabled:

    python verify_robust_arms.py
    python verify_module_arms.py

The first replays the robust polygon and simple path version: 3 image/root tests, 8,543 exact rational boundary leaves, max depth 13, ALL EXACT PASS. The second independently checks the same core maps, all four module invariants for every child count, rational disk containment and the analytic tail: 12 tests, 15,567 leaves, max depth 13, ALL EXACT PASS. Source: [robust](../sims/golden_ports_agent11/verify_robust_arms.py), [modules](../sims/golden_ports_agent11/verify_module_arms.py); [Q](../sims/golden_ports_agent11/robust_Q_0.025.json), [cap3](../sims/golden_ports_agent11/module_S2.json), [cap4](../sims/golden_ports_agent11/module_S3.json), [cap5](../sims/golden_ports_agent11/module_S4.json). The rational interval primitives and harmonic boundary proof are inherited from [the earlier path verifier](../sims/golden_ports_agent11/verify_path_ports.py). Numerical iteration only proposed the polygons; no numerical acceptance condition is used.

Restricted theorem, no change to unrestricted order or verified-original count.
