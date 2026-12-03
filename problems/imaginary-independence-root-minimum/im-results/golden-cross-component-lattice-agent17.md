# Component-conditioned maximum-clique switch lattice

Agent 17, 2026-12-03, issue #587. New rigorous necessary conditions; independent review pending. This uses the [cap-ten and large low-cycle theorem](golden-cross-components-ten-tree-agent17.md), [weighted switch lattice](golden-ratio-switch-lattice-agent12.md), and [complementary-clique recovery](golden-switch-cover-agent51.md). It does not exclude order 22 globally.

## Exact component compatibility and edge minimum

Let M be the bipartite graph of missing edges between disjoint cliques K,Q of orders r>q with omega(H)=r. Fix a matching saturating Q, label its pairs (k_i,q_i), and write W for the r-q unmatched K vertices. Contract each matching edge to its index i. Every nonmatching edge q_i k_j becomes a directed arc i->j, and a missing edge to W becomes an arc from i to that unmatched vertex. A pair is active if it cannot reach W; all remaining pairs are inactive. The strongly connected components of the active digraph form a weighted poset P ordered by directed reachability. Maximum-clique switch signatures g_s count the successor-closed subsets of total weight s, as in Agent12.

Write U=r-q, a=sum of active block weights, i=q-a. Decompose the active poset into weakly connected components (the connected components of its undirected comparability graph). For component j define

- h_j: total weight;
- l_j: sum of weights of nontrivial strongly connected blocks, plus the number of cover relations in that component;
- u_j: sum of w(w-1) over its blocks, plus sum of w_v*w_z over its strict comparable ordered block pairs v<z.

The total number of nonmatching edges is at least B=i+sum l_j. A weak active component admits exactly every nonmatching edge count between l_j and u_j: directed cycles within nontrivial blocks and one arc per cover realize the minimum, then add any allowable arcs within a block or from a smaller to a larger comparable block. Such additions preserve the active poset. Its matching-edge contribution is h_j.

We characterize the least total number of missing edges consistent with this weighted poset and a connected component C of M satisfying |C|>=N, cyclomatic number >=c, and at least b0 right vertices.

**Balanced case.** If C has no unmatched K vertices, all of its pairs are active (an inactive pair reaches W in the same component), and C is exactly one weak active component j. Indeed contraction of matching edges preserves undirected connectivity, and active comparabilities connect exactly the weak components. Thus |C|=2h_j. If 2h_j>=N and h_j>=b0, its nonmatching edge count must be at least x=max(l_j,h_j-1+c); it is attainable iff x<=u_j. The total minimum in this case is q+B-l_j+x: all other active blocks are realized minimally and each inactive pair sends one arc to a common unmatched vertex.

**Unbalanced case.** Every nontrivial component with an unmatched K vertex contains inactive pairs; no active pair sends an arc into an inactive pair or W. Such a component is a union J of weak active components, I>=1 inactive pairs, and Z>=1 unmatched vertices. Let H=sum_{j in J} h_j, L=sum l_j, V=sum u_j, k=|J| and b=H+I. We require I<=i, Z<=U and if i>I then Z<U (an inactive pair outside C needs an unmatched vertex outside C). The size is 2b+Z. Contract the internal edges of all active weak components. The remaining connected quotient on k+I+Z vertices needs at least k+I+Z-1 edges. This bound is attained by sending every inactive pair to one selected unmatched vertex, and one selected inactive pair to each remaining selected unmatched vertex and to one vertex of every selected active weak component. Thus the exact minimum and maximum nonmatching edge counts in C are

    Lmin = L + I+Z+k-1,
    Lmax = V + I(I-1) + I H + I Z.

The maximum follows because allowed arcs from inactive pairs may target any distinct inactive pair, active vertex, or selected unmatched vertex. Starting at the minimum construction, add optional internal active or inactive-source arcs; all intermediate integer counts are attainable without changing either the component or weighted active poset. Hence if 2b+Z>=N and b>=b0, put x=max(Lmin,b+Z-1+c). This candidate is feasible exactly when x<=Lmax, and its total minimum is q+B-L-I+x. The remaining inactive pairs can all send one arc to a remaining unmatched vertex; other active components remain separate. No nontrivial component with unmatched vertices and zero inactive pairs exists. The isolated unmatched-vertex case is excluded by N>=2.

Take the minimum over the two types and all J,I,Z. If there is no candidate the weighted poset is impossible. Otherwise this is the exact minimum of |E(M)| for the given active weighted poset and component requirement, independent of any marks or residue condition. In particular e_H(K,Q)<=rq-minimum. This strengthens the earlier cover-relation bound and works for any r>q (the implementation is specialized to q<=7, r<=11).

## Simultaneous recovery filter and profile envelopes

For a fixed weighted poset also enforce the Agent51 necessary condition that every successor-closed block subset has crossing cover-graph matching number <= min(omega(D),floor(q/2)). This condition alone is not sufficient for actual exterior recovery; using it simultaneously with the component condition is necessary. For each admitted signature g, take the minimum edge bound and the old exact local-degree and recovery envelopes over only the posets satisfying both filters. The edge minimum is exact over the component-only family; after adding the block recovery filter it is still a valid lower bound, not a claim of sufficiency for actual graph recovery. The [archive](../sims/golden_component_lattice_agent17.tar.gz) contains a C++17 generator and an integration wrapper for Agent51's global marked model. The same signature selectors use these tighter coefficients, no new relaxation assumptions. Canonical max-cross constraints remain optional and must not be used to count a globally excluded mark code.

For N=11,c=2,b0=0, the currently proven requirement in both residual geometries, the exact generator gives:

| recovery cap w | original g | admitted g | removed | edge bound stronger among admitted |
|---:|---:|---:|---:|---:|
| 0 | 45 | 31 | 14 | 31 |
| 1 | 529 | 438 | 91 | 321 |
| 2 | 1412 | 1240 | 172 | 836 |
| 3 | 1833 | 1643 | 190 | 1039 |

The weighted naturally-labelled census has 139388 instances (repetitions under relabelling harmless), of which 103200 satisfy the component condition for w=3. Of 1388 all-active signatures (g_q=1), 1200 remain. The largest edge-bound gain is 5. Counts agree for r=10 and r=11. For the prospective stricter requirement N=12,c=2,b0=5 the same 1643 signatures remain, with total gain 1749 rather than 1696 and maximum gain 6; use it only after the dense-component exclusion is complete. For N=12,c=3,b0=5, 1578 signatures remain, but the latter cycle threshold is not yet a theorem for both geometries.

## Replay

From the repository sims directory:

    tar -xzf golden_component_lattice_agent17.tar.gz -C /tmp
    g++ -O3 -std=c++17 /tmp/lattice-src/lattice_component17.cpp -o /tmp/lattice17
    python3 /tmp/lattice-src/check_lattice_component17.py /tmp/lattice17
    /tmp/lattice17 10 7 11 2 0 3 bounds
    /tmp/lattice17 11 7 11 2 0 2 lattice
    /tmp/lattice17 11 7 11 2 0 2 cover

The independent regression compares exact existence and minimum edge count with exhaustive fixed-diagonal cross matrices for q=1..4 and r=q+1, all size thresholds 2..r+q, cycle thresholds 0..2, right thresholds 0 or 2: 66,066 graphs, 3,164,568 graph/requirement comparisons, exact agreement. The proof of the formula, rather than the test, establishes completeness at q=7.

The mode 'lattice' emits Agent12's original profile format; 'cover' emits Agent51's recovery envelope format. The wrapper builds both from the same weighted-poset census and verifies the signature sets agree. The new [workflow](../../../.github/workflows/agent17-golden-component-switch.yml) runs only the noncanonical global model, with the established N=11,c=2,b0=0 requirement by default; exact Farkas journals are replayed without the numerical solver. No complete mark-code exclusion is claimed at this checkpoint.
