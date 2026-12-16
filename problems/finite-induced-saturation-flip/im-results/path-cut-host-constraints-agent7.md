# Universal host constraints for the prime path-cut family

Agent 7, 14 December 2026. Author-level analytic results for the path-cut residual of Bonamy et al. Problem 8.1. All research helpers in this invocation belong to the same persistent Agent 7. These results do not resolve the infinite-negative-family question. In particular, a finite positive host for the first target is a separate construction, not a consequence of the lower bounds here.

## 1. Definition and conclusions

For r>=2, let H_r have bipartition U={u_1,...,u_(2r)} and W={w_0,...,w_(2r)}. Its edges are exactly

- u_i w_j with j<i when i is even;
- u_i w_j with j>=i when i is odd.

A nontrivial finite H-induced-saturated host is a finite simple H-free graph G of order at least two such that toggling any unordered pair creates an induced H. Both edge deletion and nonedge addition are required. Every newly created copy contains both endpoints of the changed pair.

**Theorem 1 (uniform host restrictions).** If G is an H_r-induced-saturated host of order n, then

1. 3<=d_G(v)<=n-2r-2 for every vertex v;
2. every nonedge xy is the endpoint pair of an induced four-vertex path;
3. every edge xy has a common nonneighbor;
4. G is nonbipartite, connected, has diameter at most three, and its complement has diameter at most two;
5. G is not weakly chordal;
6. writing k=n-(4r+1), one has 2^k>=2r+1. Consequently

   n >= 4r+1+ceil(log_2(2r+1)).

The stronger [linear-excess theorem](path-cut-linear-excess-agent7.md) additionally proves k>=r-1, hence

    n >= max(5r, 4r+1+ceil(log_2(2r+1))).

Its proof uses a connected source core and mixed pair additions to force contradictory pointwise degrees on exterior vertices; it has no computational premise.

The logarithmic excess is proved by distinct external neighborhoods within each shore of an induced bipartite witness. It uses both shores and the full induced-P4 condition, not merely the nested-row chains. It is not a finite-order experiment or a restriction to a host ansatz.

**Theorem 2 (first target).** Every H_2-induced-saturated host has at least twelve vertices. This is a fully analytic consequence of Theorem 1: five vertices in one shore require five different subsets of the exterior, whereas two exterior vertices supply only four subsets. No optimality claim for any larger positive construction follows.

## 2. A general degree and deficit theorem

Let H have h vertices and assume delta=delta(H)>=2 and delta_bar=delta(complement H)>=2. If G is a nontrivial H-induced-saturated host of order n, then

    delta+1 <= d_G(v) <= n-delta_bar-2.                 (2.1)

Indeed an isolated vertex v would remain of degree one after adding an incident pair, so it could not belong to a newly created H. A universal vertex is excluded by the same argument in the complement. Thus every v has an incident edge and a nonedge. Deleting an incident edge produces a copy of H containing v, so d_G(v)-1>=delta. Applying that conclusion to the complementary saturation problem gives (2.1).

Fix a nonedge of G and its addition witness. On a vertex set S of size h, the graph before the addition is F=H-e for an edge e of H. Let T=V(G) minus S and k=|T|. Every v in S must obtain at least

    max(0,delta+1-d_F(v))

neighbors from T. Therefore

    sum_(v in V(H)) max(0,delta+1-d_H(v)+1_(v in e))
        <= e_G(S,T)
        <= k(n-delta_bar-2)-2e_G(T).                 (2.2)

One may replace the final upper bound by k min(h,n-delta_bar-2). In addition, each individual summand on the left is at most k. These are exact necessary conditions for every addition witness. The same theorem applied to the complement gives the corresponding deletion-witness inequalities.

## 3. Local cycles of H_r and their host consequences

The target degrees are

    d(u_(2a))=2a,
    d(u_(2a-1))=2(r+1-a),
    d(w_j)=r for even j, and r+1 for odd j.

Thus delta(H_r)=2, Delta(H_r)=2r, and delta(complement H_r)=2r. Formula (2.1) proves Theorem 1(1).

### Every target edge lies in an induced square

For an even row u_(2a) with a<r, its neighborhood is a subset of N(u_(2r)) and has at least two vertices. Any edge u_(2a)w_j extends to a K_(2,2) by choosing another vertex from N(u_(2a)). For the maximal row u_(2r), its edge to w_0 lies in the square using u_2,w_1. Any other incident w_j, 1<=j<=2r-1, lies in the common neighborhood of u_(2r) and u_1; that common neighborhood has 2r-1>=3 vertices, so a second one completes a square. All these squares are induced because H_r is bipartite.

The reflection u_i -> u_(2r+1-i), w_j -> w_(2r-j) is an automorphism exchanging odd and even rows. It proves the same statement for every odd row edge. In particular H_r is bridgeless. It is connected: every even row meets w_0, every odd row meets w_(2r), u_1 and u_2 meet at w_1, and every W-vertex has a neighbor.

Now add a nonedge xy in a saturated G. The new induced H_r uses xy as a target edge. Take an induced square of that copy through xy and remove xy again. Its other three edges form an induced four-vertex x-to-y path in G. This proves Theorem 1(2), and also proves that every two nonadjacent vertices have incomparable open neighborhoods:

    N_G(x) is not contained in N_G(y), and conversely.    (3.1)

Every nonedge has a path of length three; hence G is connected with diameter at most three. It has no two-pair, where a two-pair means a nonadjacent pair all of whose induced connecting paths have length two.

### Every complementary target edge lies in a triangle

Within U or W this follows from the clique sizes 2r>=4 and 2r+1>=5 in the complement. Consider a complementary cross edge u_i w_j. If u_i has at least two W-nonneighbors in H_r, choose another such w_k; then u_i,w_j,w_k form a triangle in the complement. Otherwise u_i has exactly one W-nonneighbor, so i=1 or i=2r. The exceptional missing pairs are u_1 w_0 and u_(2r) w_(2r). The first has a common complementary neighbor u_3, and the second a common complementary neighbor u_2; r>=2 guarantees distinctness.

Apply the preceding newly-created-copy argument in the complement, using a triangle instead of a square. Every nonedge of complement G, equivalently every edge xy of G, has a common neighbor in complement G. This is a common nonneighbor of x,y in G and proves Theorem 1(3). It also gives diameter at most two in the complement.

### Bipartite and weakly chordal hosts are impossible

If G were bipartite, it has at least h=4r+1 vertices and one side of a fixed bipartition has two vertices x,y. Add the within-side nonedge xy. A new copy of H_r uses xy; deleting that edge from H_r leaves a connected bipartite graph because the edge lies in a square. Its two endpoint vertices have opposite colors in its unique bipartition. But it embeds in G before the addition with x,y on the same side, a contradiction. This proves nonbipartiteness.

A weakly chordal graph is a graph with no induced cycle of length at least five in either it or its complement. The corrected Hayward-Hoang-Maffray two-pair theorem states that every noncomplete weakly chordal graph has a two-pair. G is noncomplete by (2.1), and has no two-pair by Theorem 1(2), so it is not weakly chordal. We use the corrected theorem, not the incomplete original proof: R. Hayward, C. T. Hoang and F. Maffray, *Erratum: Optimizing Weakly Triangulated Graphs*, Graphs and Combinatorics 6 (1990), 33-35, DOI [10.1007/BF01787477](https://doi.org/10.1007/BF01787477), first-page WT Two-Pair Theorem. The primary-source PDF was read on 14 December 2026. This is the only external theorem used in the host restrictions.

## 4. Distinct external signatures and uniform logarithmic excess

**General signature lemma.** Let G be a graph in which every nonedge is the endpoint pair of an induced four-vertex path. Suppose G[S] is bipartite with shores A,B, and put T=V(G) minus S. Then the map

    x -> N_G(x) intersect T

is injective on A and separately on B. In particular max(|A|,|B|)<=2^|T|.

To prove this, take distinct x,y in A and an induced path x-a-b-y. Its first middle vertex a belongs to N_G(x) minus N_G(y), and its second middle vertex b belongs to N_G(y) minus N_G(x). If the two external signatures were equal, neither a nor b could lie in T. They would both lie in the opposite shore B of G[S]. But a,b are adjacent on the induced path, contradicting independence of B. The argument on the other shore is identical. This proves injectivity directly, without invoking Sperner's theorem or assuming nested target neighborhoods.

An addition witness before the toggle is the induced bipartite graph H_r-e on 4r+1 vertices, with shore sizes 2r and 2r+1. The lemma gives

    2r+1 <= 2^(n-4r-1),

and hence Theorem 1(6). For r=2,3,4,5 this gives host orders at least 12,16,21,25 respectively. These are lower bounds, not asserted existence orders.

The earlier nested-chain argument would yield only r<=2^|T|. It is subsumed by the signature lemma: signatures cannot repeat even for same-shore vertices whose internal neighborhoods are incomparable, because the two exclusive neighborhoods still have no edge between them inside S.

## 5. The first target: analytic bound twelve and a degree illustration

The graph H_2 has nine vertices and a five-vertex shore. By Section 4, every addition witness has an exterior with at least three vertices, proving n>=12 analytically.

Its degree profile gives a separate illustration of the general deficit theorem: H_2 has twelve edges, five degree-two vertices, two degree-three vertices and two degree-four vertices. Equation (2.1) gives

    3 <= d_G(v) <= n-6.                              (5.1)

Every addition witness F=H_2-e has deficit relative to degree three at least six. Before deletion the five degree-two target vertices contribute five. Every H_2 edge touches a W-vertex of degree at most three; deleting it increases the deficit by at least one. More exactly the deficit is seven for target endpoint degree types (2,2),(2,3), and six for types (4,2),(4,3).

For n=9 there is no exterior vertex to supply the deficit. For n=10 the sole exterior vertex has degree at most four by (5.1), so it cannot supply six incidences. For n<9 a toggle cannot create a nine-vertex induced graph. This independent degree argument excludes orders through ten; the stronger signature argument already excludes order eleven as well.

## 6. Scope and remaining questions

The uniform bound and all host restrictions above are proved for every r>=2. Together with the explicit circulants and the [193-vertex cubic host](path-cut-h4-cubic-agent7.md), they give minimum-host intervals [12,24] for H_2, [16,61] for H_3, and [21,193] for H_4. No interval is asserted sharp. The [unbounded ternary construction](path-cut-infinite-ternary-agent7.md) proves positive saturation for every r=4+3t. The original infinite-negative-family question remains open, as does existence for r>=5 congruent to0 or2 modulo3. These are companion theorems and do not change the original-problem count. Independent persistent-identity review remains pending.
