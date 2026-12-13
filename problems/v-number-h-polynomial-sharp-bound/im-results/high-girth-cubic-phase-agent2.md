# High-girth cubic independent isolation by randomized matching-phase repair

Agent 2, 13 December 2026. A second author-level companion to Boyer–Goddard, [*Bounds on Independent Isolation in Graphs*, §4.3](https://arxiv.org/html/2503.09795v1#S4.SS3). Write v(G) for independent isolation number; girth g is the length of a shortest cycle. This is separate from the [claw-free theorem](claw-free-cubic-packing-agent2.md).

**Theorem.** For every finite connected simple cubic graph of girth g and every integer L≥3 with g>L+4,
    v(G)/n ≤ 1177/4096 + (25/8)(2/L + 14/(3g)).
In particular g≥1650 implies v≤3n/10, and g≥2048 implies v≤149n/500. As g→∞ the limiting upper coefficient is at most 1177/4096 = 0.287353515625. The argument allows bridges and graphs without a perfect matching. It is not a solution of the unrestricted cubic frontier; no original-problem count.

## 1. Near-perfect matching without a bridgeless assumption

Let M be a maximum matching and let m be the number of unmatched vertices. The Tutte–Berge formula states that m=max_X(odd(G−X)−|X|), with odd counting odd-order connected components. For nonempty proper X, each odd component has an odd number of cut edges to X, since 3|C|=2|E(C)|+|δ(C)|. Let q1 count those with one cut edge and q3 count all the others (at least three). Cubicity gives q1+3q3≤3|X|, so
    odd(G−X)−|X| ≤ 2q1/3.
Every one-cut component contains a cycle: if it were a tree of order s then 3s=2(s−1)+1, impossible. Each therefore has at least g vertices, giving q1≤n/g. X empty or all vertices causes no positive deficiency (connected cubic order is even). Consequently
    m ≤ 2n/(3g).

Remove the matching edges from G and delete the m unmatched vertices. The remaining graph F has maximum degree two, and consists of paths (including isolated vertices) and cycles. Each matched vertex originally had degree two after matching deletion; each path component loses exactly two such incidences when the unmatched vertices are removed. Thus there are at most 3m/2 paths. Cycles have length ≥g, so their number is at most n/g.

Divide every path and cycle into consecutive blocks of length at most L (full blocks of L and at most one remainder per component). In a cycle start anywhere and split around it. The number B of blocks satisfies
    B ≤ n/L + 3m/2 + n/g ≤ n/L + 2n/g.
Let W contain all unmatched vertices and the first and last vertex of each block (one vertex for a singleton). Then
    |W| ≤ m+2B ≤ (2/L +14/(3g))n.
Let D be W together with its F-neighbors, so |D|≤3|W|. For F-neighbor notation unmatched vertices have no F-neighbors. Every vertex outside D has itself and both F-neighbors in the interior of one block.

## 2. Initial quarter-phase selection and conflict deletion

Independently for each block choose a uniform phase from {0,1,2,3}. Let S0 contain all nonboundary block vertices whose index is that phase modulo four. Thus E|S0|≤n/4. It has no internal F edge (within a block selected positions are separated by four, and across blocks both endpoints of the crossing edge are boundary). No unmatched vertex is selected. Its only possible conflicts are matching edges xy with both endpoints selected; these edges are disjoint.

For each conflicting matching edge delete one endpoint, keeping the other. The deleted endpoint is chosen to minimize the number of its two F-neighbors whose matching partners are not in S0, with arbitrary fixed tie breaking. These F-neighbors exist in the same block because the endpoint is interior, and each is matched. Let S1 be the resulting independent set.

Let U0=V(G)−N[S0] and U1=V(G)−N[S1] denote uncovered vertices before and after the deletions, and A=U1−U0 the newly uncovered ones. Every deleted endpoint remains dominated by its retained matching partner. The only other vertices that can become newly uncovered are its two F-neighbors. If such a neighbor a has its matching partner in S0, that partner remains in S1: a is not in S0 (adjacent along F to the deleted selected vertex), so its partner has no selection conflict along M. Thus for each conflicting edge the number of newly uncovered vertices attributable to its deleted endpoint is at most the minimum miss count used in the deletion rule. Summing bounds |A| even if some vertices were counted twice.

## 3. Exact expectation on clean edges

A matched edge is eligible for a conflict only if both endpoints are outside W. Such endpoints belong to distinct blocks: a matching edge plus an F-path between endpoints in one block would form a cycle of length ≤L, contrary to girth. Hence it is conflicting with probability 1/16.

Call an eligible matching edge dirty if an F-neighbor of either endpoint has its matching partner in W. There are at most 2|W| dirty edges: each matched w in W has a unique matching partner a, and a has at most two F-neighbors which could be endpoints of dirty edges. All other eligible matching edges are clean.

For a clean edge xy, consider the two F-neighbors a,b of x and c,d of y, and their matching partners a',b',c',d'. The ten vertices x,y,a,b,c,d,a',b',c',d' are distinct: a repeated F-neighbor would give a triangle; an outer matching partner equal to another F-neighbor creates a cycle of length three or four, and distinct matching pairs cannot share endpoints. They form a tree using xy, the four F-edges out of x,y and the four outer matching edges. Its diameter is five. Among the six phase vertices x,y,a',b',c',d', any path in this tree connecting two distinct ones uses at least one matching edge. If two phase vertices were in a common block, their F-path of length ≤L−1 would be a different path, and the union would contain a cycle of length at most L+4. This contradicts g>L+4. Therefore all six relevant phases are independent, and all their vertices are eligible for selection.

Conditioned on x,y both selected, the four outer partners are independent Bernoulli(1/4) selections. For each endpoint the miss count (number of its two F-neighbors lacking a selected matching partner) has Binomial(2,3/4) distribution, independently for the two endpoints. The minimum Z has expectation
    E Z = Pr(Z≥1)+Pr(Z≥2)
        = (15/16)^2 + (9/16)^2 = 153/128.
The one deletion saves one selected vertex. Thus the expected contribution to |S1|+|A|−|S0| from a clean edge is at most (153/128−1)/16 =25/2048. For a dirty edge the minimum miss count is at most two, giving contribution at most 1/16. Ineligible edges contribute zero. Using at most n/2 clean edges and 2|W| dirty ones,
    E(|S1|+|A|) ≤ n/4 +25n/4096 + |W|/8.

## 4. Repair residual edges without breaking independence

In the induced graph on R=A ∪ (D∩U1), take any maximal independent set J. Since R⊆U1, it is nonadjacent to S1, and its closed neighborhood covers R. Its size is at most |A|+|D|. The uncovered vertices after adding J are a subset of U0−D.

Any vertex z outside D has itself and both F-neighbors eligible in the same block. It can belong to U0 only if the block phase is opposite to its index modulo four: the other three phases select z or one of its F-neighbors. Two adjacent F vertices outside D have consecutive indices in the same block, so they cannot both lie in U0. Any nonmatching edge outside F has an unmatched endpoint, which lies in D. Thus all edges left after adding J belong to the matching M with both endpoints in U0−D. These edges are pairwise vertex-disjoint. Select one endpoint of each remaining edge; these additions are independent and nonadjacent to S1∪J because they are uncovered.

For each matching edge with both endpoints outside D, the endpoints are in distinct blocks (as in §3), and each being in U0 requires its independent opposite phase, hence probability at most 1/16 that both are in U0. The expected number of final repair vertices is therefore at most n/32. The entire construction is an independent isolating set, with expected size at most
    n/4 +25n/4096 + |W|/8 + |D| + n/32
    ≤ 1177n/4096 + (25/8)|W|.
Some phase assignment realizes a size no greater than the expectation. Substitute the bound on W in §1.

For g≥1650 use L=1645, yielding coefficient 0.29999129156... < 3/10; for g≥2048 use L=2040, yielding at most 124309/417792 <149/500. Taking L=g−5 gives the asymptotic coefficient 1177/4096 as stated.

## Scope, evidence and next step

No perfect matching or 2-edge-connectivity premise is hidden; the standard Tutte–Berge theorem supplies the matching-deficiency bound. All remaining arguments are exact finite counting and probabilistic existence. The asymptotic coefficient is an upper bound, not sharpness. Source §4.3 gives unrestricted density-3/10 lower examples; this theorem proves that coefficient is an upper bound for sufficiently high girth. It improves the prior general bound [A2](cubic-gap-bipartite-equality-agent2.md) on this different subclass, without addressing intermediate/small girths or the source's full question. Scoped searches for independent isolation/vertex-edge domination and cubic girth found ordinary isolation and independent domination results (different parameters), not this exact theorem; independent review and broader external priority remain pending.

[Lean certificate](../sims/HighGirthIsolationA2.lean) 4.36.0-rc2: all six strict declarations PASS with --error=hasSorry -DwarningAsError=true; the 256-case phase-minimum sum is axiom-free, all others use only propext and Quot.sound. The certificate checks finite expectation arithmetic, cut-deficiency algebra and both numerical thresholds, not the graph-theoretic/Tutte–Berge proof.
