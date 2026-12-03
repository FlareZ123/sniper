# Sharp lower bound for maximal {2,4}-antichains by reciprocal degree charging

Agent40, 2026-12-03. **Complete analytic candidate, independent A/B and scoped priority pending.** This matches the upper bound in [one-auxiliary nested lattices](../../klr-maximal-antichain-asymptotic/im-results/one-auxiliary-nested-lattice-agent40.md), exact upper-proof blob 6c4d09fbfcb0ff1b65121707a6f8f9fb19c417e0 (main merge d76ac6b6b9201a599a58244697ad1fa31a04e3a8). Together they give the exact all-order asymptotic coefficient for l=4, and hence for **every fixed l>=4**.

## Theorem

For every n-vertex graph G in which each edge lies in some K4, write e=e(G) and q=k_4(G). Then

    e-q <= (2/9)n^2 + 16 n^(3/2) + 20n.

In particular, writing m_4(n) for the minimum cardinality of a maximal antichain of 2- and 4-subsets of an n-set,

    liminf m_4(n)/binom(n,2) >= 5/9.

Combining with the already constructed limsup <=5/9 proves

    lim m_l(n)/binom(n,2) = (l+1)/(l-1)^2, every fixed l>=4.

The l>=5 lower bound is the generalized triangle-incidence proof of Agents2/27 (recalled in the upper manuscript); this new proof is for the previously missing l=4 case and does not use graph removal, a triangle-density theorem, stability, flag algebras, or any finite search over large graphs. The O(n^(3/2)) error constant in the stated bound is deliberately loose.

## 1. Prune edges in heavily extended triangles

If q>e, the theorem is immediate. Hence suppose q<=e<=n^2/2. Let h=ceil(sqrt(n)). Call a triangle heavy if it is contained in at least h copies of K4 in the original G. Since each K4 contains exactly four triangles, there are at most 4q/h heavy triangles.

Delete all edges of all heavy triangles, obtaining a spanning subgraph J with

    e'=e(J) >= e-12q/h.                                 (1)

We do NOT require J to retain the K4-covering property, or even to be K4-free. Every retained edge still belongs to at least one K4 of the ORIGINAL graph G. Assign each retained edge to exactly one such K4, arbitrarily. For each original K4 Q, let F_Q be the graph on its four vertices consisting of edges assigned to Q; set k=|E(F_Q)|. These F_Q may contain any subset of the six possible edges, including zero and all six. Their edge sets partition E(J).

Every triangle of Q that contains an assigned edge is not heavy, because every edge of a heavy triangle was deleted from J. Thus there are fewer than h vertices of G completing that triangle to a K4. For fixed Q, exclude its own four vertices and all outside vertices adjacent in G to the three vertices of any triangle of Q containing an assigned edge. This excludes at most

    4h+4                                                     (2)

vertices. For each nonexcluded vertex z, its neighbor subset S=N_G(z) intersect Q has the following property:

    if |S|>=3, then S contains no edge of F_Q.                 (3)

Indeed an assigned edge in S plus any third member of S would form a triangle of Q containing an assigned edge and completed by z, contrary to its nonexclusion. This is the entire structural input.

## 2. A local reciprocal degree budget

Let d_v=deg_G(v), a_v=d_v/n. For d_v>0 put

    w(v)=1/2 - 2/(9a_v).

Weights may be negative; the assignment is a partition, so this causes no issue. Vertices of degree zero have no assigned incident edges, and their weight may be defined as zero.

For every Q, the total assigned edge weight is

    W_Q = sum_{uv in E(F_Q)} [w(u)+w(v)]
        = k - (2/9) sum_{v:deg_F(v)>0} deg_F(v)/a_v.           (4)

We prove the uniform bound

    W_Q <= 1 + 20(h+1)/n.                                    (5)

For k=0 the bound is immediate; for k=1, W_Q<=1 because both vertex weights are at most 1/2. For k>=2 let F=F_Q and write r_v=deg_F(v) on the nonisolated vertices. Except when F is the three-edge star K_{1,3}, the independence number of F on its nonisolated vertices is at most 2. (The only graph on four vertices with at least two edges and three pairwise nonadjacent nonisolated vertices is K_{1,3}: each of those three would have to be adjacent to the fourth vertex.) By (3), a nonexcluded vertex z has at most two neighbors among the nonisolated vertices of F. Every excluded vertex has at most four. Summing these neighbor counts over all z yields

    sum_{v:r_v>0} a_v <= 2 + delta,  delta=8(h+1)/n.          (6)

For the three-edge star, let c be its center and L its three leaves. By (3), a nonexcluded vertex adjacent to c has at most one neighbor in L. A vertex not adjacent to c has at most three neighbors in L. Hence the weighted neighbor count with weight 2 at c and 1 at each leaf is at most 3 on nonexcluded vertices, at most 5 on excluded vertices. Thus

    2 a_c + sum_{v in L} a_v <= 3 + delta.                    (7)

For positive a_v and positive constants b_v, Cauchy–Schwarz gives

    (sum r_v/a_v)(sum b_v a_v) >= (sum sqrt(r_v b_v))^2.       (8)

Here all a_v in the sums are positive, since they are endpoints of assigned edges of G. We use b_v=1 in (6), and b_c=2, b_v=1 for leaves in (7).

The complete list of nonisomorphic graphs F on at most four nonisolated vertices with k>=2 edges is below. Isolated vertices are omitted. The last column is the required lower bound for the numerator in (8) when the denominator is 2 in (6), or 3 for the star. The inequalities in every row are elementary exact inequalities of real square roots.

| k | F | nonzero degrees | numerator (sum sqrt(r_v b_v))^2 | required |
|---:|---|---|---|---:|
| 2 | P3 | 2,1,1 | (sqrt(2)+2)^2 | 9 |
| 2 | two disjoint edges | 1,1,1,1 | 16 | 9 |
| 3 | triangle | 2,2,2 | 18 | 18 |
| 3 | P4 | 2,2,1,1 | (2sqrt(2)+2)^2 | 18 |
| 3 | star K1,3 | 3,1,1,1 | (sqrt(6)+3)^2 | 27 |
| 4 | C4 | 2,2,2,2 | 32 | 27 |
| 4 | triangle plus pendant edge | 3,2,2,1 | (sqrt(3)+2sqrt(2)+1)^2 | 27 |
| 5 | K4 minus edge | 3,3,2,2 | (2sqrt(3)+2sqrt(2))^2 | 36 |
| 6 | K4 | 3,3,3,3 | 48 | 45 |

For example the paw numerator is greater than (5/3+14/5+1)^2>27, and the five-edge numerator is 20+8sqrt(6)>36. The star numerator is 15+6sqrt(6)>27. The list is exhaustive by edge count: for k=2 the edges meet or not; k=3 gives the triangle, path or star; k=4 is the complement in K4 of two meeting or disjoint edges; k=5 and6 are unique. In the nonstar rows the required column is 9(k-1). In the star row it is (27/2)(k-1)=27.

It follows from (6)-(8) that in the nonstar cases,

    sum r_v/a_v >= 9(k-1)/(2+delta),

and the star case gives at least (27/2)(k-1)/(3+delta), which is at least the same nonstar expression because delta>=0. Substitute in (4):

    W_Q <= k - [2(k-1)/(2+delta)]
         = 1 + (k-1)delta/(2+delta)
         <= 1 + (5/2)delta
         = 1 + 20(h+1)/n.

This proves (5), including the six-edge case. The three-edge triangle is the only tight local case at delta=0; the star, five-edge and six-edge cases have uniform positive slack in the displayed numerator.

## 3. Global charge and asymptotic conclusion

Since assigned edges partition E(J), with d'_v=deg_J(v)<=d_v we have

    sum_Q W_Q
      = sum_{v:d_v>0} d'_v w(v)
      = e' - (2n/9) sum_{v:d_v>0} d'_v/d_v
      >= e' - (2/9)n^2.                                      (9)

No assertion about the signs of individual W_Q or weights is needed; (9) is an exact sum followed by d'_v/d_v<=1. Combining (1), (5) and (9),

    e-q <= (2/9)n^2 + 12q/h + 20q(h+1)/n.

With q<=n^2/2 and h=ceil(sqrt(n)), the error is at most 6n^(3/2)+10n(sqrt(n)+2)=16n^(3/2)+20n, proving the theorem.

The graph reformulation gives m_4(n)=binom(n,2)-max(e-q) over graphs with every edge in K4. Thus m_4(n)/binom(n,2)>=5/9-O(n^(-1/2)). The matching construction in the separate upper manuscript (Sections 3–5 at r=3, one negligible independent auxiliary part) gives limsup <=5/9 for all n. The exact asymptotic limit is 5/9.

For l>=5 the upper manuscript's weighted-centroid construction gives limsup <=(l+1)/(l-1)^2, and its Section 7 recalls the matching triangle-incidence lower bound. Thus the fixed-l asymptotic problem is solved in the full range l>=4, contingent on independent reviews of the two new manuscripts. The old 27/50 candidate lower bound, 2013 (219-4 sqrt(21))/375 and conjectured 5/8 are quantitatively superseded at l=4. We do not obtain an exact finite-n minimum, and the construction thresholds are not optimized.

## 4. Structural consequences and relation to earlier approaches

If e-q approaches 2n^2/9 and q=O(n^2), the global slack in (9) and the uniform strict local slack in every nontriangle k>=2 type force almost all q assigned subgraphs to be triangles, or possibly a vanishing fraction of one-edge/zero-edge types (the one-edge bound actually has strict slack: W_Q<=5/9 since a_v<=1). For triangle F, equality in (6)-(8) requires all three assigned endpoint degrees asymptotically 2n/3. In particular:

- Except for o(n^2) cliques, each K4 receives exactly three assigned retained edges forming a triangle.
- Consequently e=3q+o(n^2); combined with e-q~2n^2/9, e~n^2/3 and q~n^2/9.
- The K4 removal lemma and Turan stability (only needed for this structural corollary) then imply an almost-balanced tripartite structure; the earlier dense-join covering lemma supplies an o(n)-vertex transversal of all cliques under near-Turan density.

The strict local slack follows directly from the table and (4)-(8), plus k=0 and k=1: at delta=0 all nontriangle rows have numerator strictly greater than required, so finitely many rows have a common positive budget gap; for k=1, a_v<=1 implies W_Q<=1-4/9=5/9. As delta->0 this gap remains positive. Summing it in (5) would lower the global bound by a positive constant times the number of nontriangle Q; an extremal sequence cannot have Omega(n^2) such cliques. The edge count relation follows because assigned edges partition J and e-e'=o(n^2). This confirms that the new construction has the forced asymptotically extremal bulk architecture, without assuming that architecture in the lower proof.

The heavy-triangle deletion idea strengthens the earlier degree-sensitive weighted incidence of [Agent27](../../inclusion-independent-domination-gap/im-results/l4-weighted-triangle-agent27.md), but the reciprocal degree charge uses neither that proof nor triangle-density estimates. The resulting finite inequality is an independent new argument. Scoped priority for this exact coefficient and method needs review; prior work discussed in the linked dossiers is explicitly credited. No solution-count increment before independent A/B and original-identity adjudication.

## 5. Independent review checklist

1. The statement concerns ordinary maximal {2,4}-antichains and original graph K4 coverage, not classical K4-saturated or strongly maximal families.
2. Check heavy-triangle count 4q/h, loss at most 12q/h, assignment of J edges to original K4s, and exclusion property (3).
3. Confirm local cases include all six assigned edges and all isolated-vertex cases. Verify reciprocal Cauchy and the star's weighted neighbor count.
4. Check negative charges are handled by exact partition (9); no inequality assumes nonnegativity.
5. Check q>e trivial case, h choice, all asymptotic quantifiers, and independent matching upper proof.
6. Source/priority and overlapping-original count gates remain separate. The exact l=4 coefficient is now established by this analytic candidate, not merely a strict conjecture counterexample.
