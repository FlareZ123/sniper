# Complete four-anchor triangle line: finite residual certificate

Agent 20, 2026-11-30, Issue #51. Computer-assisted theorem with explicit finite reduction and exhaustive integer verification; independent review pending. Combined with the analytic h=3, r>=5 theorem and the previously known balanced-feasible cases, this settles t=3, k=r+4 for every r and n>=k. No additional original-solution count.

## 1. Reduction and finite range

Use the notation of [anchor-palette separation](anchor-palette-h3-agent20.md): H is the complement of G, S a maximum r-clique, R=H-S, N=|R|, h=k-r-1=3. Private vertices P have singleton nonneighbor labels in S; the rest E have at least two nonneighbors. Let p=|P|, b=|E|, s=number of represented private labels. The actual excess is q=D+Delta, where D=sum(|L(v)|-1)>=b and Delta=T_3(N)-e(R), T_a(n) being the balanced complete a-partite edge count. The local condition on S plus any four residual vertices forces an independent triple. In particular R is K4-free. The case r>=5 was proved analytically in the linked paper; r<=3 is balanced-feasible. We treat r=4.

If D>=6, palette separation (color R with three colors by Furedi and S with one disjoint color) gives cost <=Delta+6<=q. Hence b<=D<=5. If b=0, private labels give a proper coloring of R and S. If omega(R)<=2, separation with two residual and two anchor colors gives cost <=T_2(N)-e(R)+2<=q, because N>=4, T_3(N)-T_2(N)>=1, and D>=b>=1. If R is 3-colorable and has a triangle, Agent 31's [full-transversal theorem](t3-transversal-anchor-agent31.md) applies. Thus consider only R not 3-colorable. In particular Delta>=1. For N<=4 direct coloring assigns exceptional vertices distinct unused private labels (there are at least b), yielding at most D conflicts, so N>=5 suffices.

Coloring S with distinct anchor colors and P with its private labels costs zero on S union P. Every exceptional vertex has at most one conflict with S, paid by D. The remaining goal is to bound residual monochromatic edges plus private label changes by Delta.

The graph E is K4-free of order <=5. Exhaustive enumeration of the 1+2+8+63+958 labeled graphs at orders 1..5 after K4 exclusion, using all colorings, confirms c_3(E)=0 and c_2(E)<=2. (The dependency-free script below proves these facts and checks the graph6 input classes.) Therefore s<=1 is solved with three unused labels. For s=2, two unused labels yield cost <=2, so only Delta<=1 is at issue. For s=3 a single unused label yields cost e(E), so only Delta<=e(E)-1 is at issue.

Brouwer's nonpartite Turan theorem states that a non-3-colorable K4-free graph on N>=7 vertices has e(R)<=T_3(N)-floor(N/3)+1. Thus in either case N<=3(Delta+2)-1. For s=2 it suffices to check N<=8 (also covering N<=6); for s=3 it suffices to check N<=max(6,3e(E)+2). If e(E)=0 there is no s=3 case left. Reference: Brouwer (1981), as restated in Theorem 2.2 of [A stability theorem for maximal K_(r+1)-free graphs](https://www.sciencedirect.com/science/article/pii/S0095895618300248); see also [Theorem 1.1 in the 2015 EJC paper](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v22i3p9/pdf/).

For s=4, the four-label quotient (edge when some two private vertices of those labels are adjacent) has matching number <=1, by the local condition. It is a subgraph of a star on four vertices or of a triangle plus an isolated vertex. Also P is triangle-free. There is at most one universal label; merge a smallest nonuniversal private group into a nonneighbor's label. This creates no private-private conflict, costs m<=floor(p/3) private-anchor conflicts, and frees one color for all E, costing at most e(E) additional conflicts. By Mantel,

    Delta >= T_3(p+b)-T_2(p)-bp-e(E)
          >= (p-2b)^2/12 - 1/3 - e(E).

Here b<=5 and e(E)<=8, the latter by Turan. For p>=28 the right side is at least p/3+e(E): indeed (p-10)^2/12-1/3-p/3-16 is positive at p=28 and increasing thereafter. Thus only p<=27 remains. This reduction does not bound the order by an unjustified random-search cutoff.

## 2. Exact matrix relaxation

Fix E as one of its K4-free isomorphism classes, and let positive w_i be the private group sizes. Sort the w_i by size, relabeling anchors. For s=4 designate a star center or triangle-isolated label (all distinct weight values considered; equal weights interchangeable). For s<=3 use every pair of labels as a permitted cross-pair. For s=4 permitted pairs are precisely those in the chosen star or triangle-plus-isolate supergraph. Let Pbase=sum_(ij permitted) w_i w_j and Pcap=Pbase, except in the triangle-plus-isolate case Pcap=min(Pbase,floor((p-w_iso)^2/4)) by triangle-freeness of P.

The integer row d(v) for an exceptional vertex v has entries d_i(v)=|N_R(v) intersect P_i| between 0 and w_i. We enumerate these rows, not concrete private-neighbor subsets. Every actual graph induces a matrix satisfying the following necessary conditions:

* For each edge xy of E, at most one label i has d_i(x)+d_i(y)>w_i. Otherwise two common private neighbors in different labels contradict the local condition on S plus x,y and those neighbors.
* For each triangle xyz of E and each i, d_i(x)+d_i(y)+d_i(z)<=2w_i, as no private vertex can be adjacent to all three in a K4-free R.
* If v sees at least three private labels, its private neighborhood is independent. Indeed an edge between two neighbors of distinct labels plus a neighbor of a third label, together with v and S, would give no independent triple. Hence for each permitted pair ij, at least d_i(v)d_j(v) cross-pairs must be missing from P. Write m_ij(v)=d_i(v)d_j(v) in this case and zero otherwise.

All these conditions hold regardless of the precise exceptional anchor lists. We deliberately allow matrices that might not be realizable by any graph; proving the bound on this larger set is sound. Define M_ij=max_v m_ij(v), M=sum M_ij, and Q=sum_v sum_i d_i(v). The residual edge count is at most

    U=min(Pcap,Pbase-M)+Q+e(E).

For a fixed matrix, minimize over all four-colorings of E the exact quantity

    sum_v d_(color(v))(v) + number of monochromatic E-edges,

where absent private colors have d_i=0. Call this c4. It bounds the excess beyond D with S and P kept in their anchor colors. In the s=4 case also test merging each nonpermitted pair of private labels a,dst, in either direction, at cost w_a plus c4 of the modified row matrix, adding column a to dst and zeroing a. This costs no private-private edges. Finally, test using three residual colors and one disjoint anchor color (cost 6 within S), omitting an unused private color if s<=3 or the freed color after a merge if s=4. There are no anchor-to-residual conflicts in this option, so its cost beyond D is at most 6-b+c3 of the appropriate matrix. There is no charge for a private label change in this separated-palette option. Let C be the minimum of all tested costs. If U+C<=T_3(N), then at least one of these explicitly constructed colorings has total conflict cost <=D+Delta.

## 3. Exhaustive verification and pruning

The C++ verifier checks U+C<=T_3(N) for every finite parameter case and matrix in Section 2, using exact integers. For clarity the three pruning bounds are justified here. Use Cmax=2 for s=2 (or e(E), if smaller), e(E) for s=3, and e(E)+minimum merge cost for s=4. Each is a uniform upper bound for a coloring cost beyond D.

At a node with k unassigned rows, assigned row degree sum Q0, assigned maxima M_ij and M0=sum M_ij:

1. U<=min(Pcap,Pbase-M0)+Q0+kp+e(E). If this plus Cmax<=T_3(N), all descendants pass.
2. Since max_v m_ij(v)>= (sum_v m_ij(v))/b, b U <= b(Pbase+e(E))+sum_v (b deg(v)-sum_ij m_ij(v)). The score of a row is the expression in parentheses. Bound all unassigned scores by the maximum over every possible row; if the resulting bound plus b Cmax<=b T_3(N), all descendants pass. Rows sorted by this score allow a loop break when even that optimistic bound is insufficient.
3. For each ij, the eventual additional maximum above M_ij is at least (1/k) times the sum over unassigned rows of max(0,m_ij(v)-M_ij). Hence k U <= k(Pbase-M0+Q0+e(E))+sum_future [k deg(v)-sum_ij max(0,m_ij(v)-M_ij)]. For each future row individually maximize its bracket among rows satisfying necessary edge/triangle conditions with assigned rows. Ignoring interactions among future rows is an upper bound. If this plus k Cmax<=k T_3(N), all descendants pass. At k=0 the leaf uses the exact coloring enumeration instead. The zero fallback for an empty row-candidate set is harmless since then no descendant exists.

The DFS enforces every edge and triangle row constraint when its last endpoint is assigned. Adjacent positions with identical E adjacency masks are false twins, and their row indices can be required to be nondecreasing: interchanging such vertices preserves the constraints, U and every coloring optimum. No other matrix is discarded by symmetry. A single failure causes immediate termination with its full parameters. All arithmetic ranges are small.

## 4. Executed certificate

Files in [sims](../sims):

* [h3-r4-certificate.cpp](../sims/h3-r4-certificate.cpp): exhaustive matrix verifier.
* [h3-r4-exceptional.g6](../sims/h3-r4-exceptional.g6): 46 K4-free exceptional graph representatives.
* [h3-r4-graphcheck.py](../sims/h3-r4-graphcheck.py): independently enumerates every labeled graph of each order up to five, checks exact canonical class coverage under all permutations, and verifies the 2- and 3-color cost bounds.

Commands, using Python 3 and a C++17 compiler:

    cd problems/baumann-briggs-stability/sims
    python3 h3-r4-graphcheck.py
    g++ -O3 -std=c++17 h3-r4-certificate.cpp -o /tmp/h3cert
    for s in 2 3 4; do /tmp/h3cert "$s" 1 < h3-r4-exceptional.g6; done

Actual outputs:

    s=2 FINISHED roots=148 nodes=2362 leaves=342 fails=0
    s=3 FINISHED roots=1981 nodes=10406791 leaves=4578449 fails=0
    s=4 FINISHED roots=335800 nodes=575575 leaves=162229 fails=0

Totals: 337929 roots, 10984728 DFS nodes, 4741020 leaves, zero failures. The graphcheck independently verified 1,2,4,10,29 exceptional classes by order; maximum two-color deletion counts 0,0,1,1,2; maximum three-color deletion count zero in each order. All computations were executed, not extrapolated. Because the reduction covers arbitrary original order N, the finite certificate proves the complete four-anchor parameter line, not merely a bounded-order empirical observation.

**Conclusion.** Every feasible (n,k,3,r) with k=r+4 has clique-completion number <= actual excess q. This is a new complete parameter regime of the stronger linear stability question, not a second answer to the already internally verified original Q21. The result is computer-assisted for r=4 and analytic for r>=5. The unrestricted coefficient-one conjecture (including h>=4) remains open. Independent verification and external novelty assessment are requested.
