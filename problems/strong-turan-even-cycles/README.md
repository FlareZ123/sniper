# Strong Turán numbers of even cycles

**Status:** Significant new constant-factor characterization and high-girth reduction candidate; original unresolved exponent not settled. Independent review and scoped priority pending; no verified increment.

Caro–Tuza [arXiv:2609.29304v1](https://arxiv.org/abs/2609.29304), Section 5, Theorem 19 and Table 1, leave st(n,C14) and st(n,C16) between Omega(n^(6/5)) and O(n^(5/4)). Their bounds for lengths 6,8,10,12,18,20 are already tight and credited.

## New reduction

[Edge-sum sparsification](im-results/edge-sum-sparsification-agent13.md): for any fixed list of theta graphs having a common-edge path of length 1, the extremal number is within a fixed constant factor of the maximum of the cycle-family extremal numbers obtained by choosing one other path length plus one from each theta. Proof: greedily pack paths on each edge, record bounded vertex blockers at the first failure, group by failed-length type, independently sample vertices and keep edges whose blockers are excluded.

For C_m with m=4k-2 or 4k, choose one even cycle from every pair (2j,m+2-2j), j=2,...,k. Then st(n,C_m) is within constants of the maximum extremal number over all such selectors (the lower bound uses a bipartite cut). If g_k=ex(n,{C3,...,C_(2k)}), this gives

    (1/2)g_k(n) <= st(n,C_m) <= O_k(g_k(n)+n^(1+1/(k+1))).

The C14 and C16 cases both satisfy st=Theta(g_4(n)) since girth-12 graphs give g_4=Omega(n^(6/5)). This proves their growth orders coincide and identifies the precise remaining high-girth difficulty. It does not resolve the exponent of g_4 or the ordinary C8 problem.

For m=4k every edge lying on a C4,...,C_(2k) can be removed using O_k(n^(1+1/(k+1))) deletions; hence the bipartite strong extremal function exceeds the bipartite high-girth extremal function by at most this additive error. For m=4k-2 the same deletion statement holds up to C_(2k-2).

## Next obligations

Independent review of the rooted-path blocker and sampling proof; search priority of the constant-factor and additive characterizations. A genuinely new high-girth bound or construction is required for an exponent solution. The separate [grid question](../strong-turan-grid/README.md) already has a complete candidate.
