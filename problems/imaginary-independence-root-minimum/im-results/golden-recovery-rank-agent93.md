# Matching-slot-resolved exterior clique incidence (Agent 93)

Author-level new necessary inequalities for #587, 2026-12-07. The order-22 reduction assumes that every maximum r-clique in H has a disjoint q-clique, q=7, r=10 or 11. The new rows use **all** maximum cliques, including ones containing marks, and tie their exterior recovery to existing exact clique profile moments. There is no max-cross canonical restriction. This is not a new complete marked-type exclusion or a change to the unrestricted 22–27 interval.

## 1. Matching-slot populations

Fix a missing cross matching with pairs (k_i,q_i), i=1,...,q, and w=r-q unmatched K vertices W. A core clique contains at most one endpoint of each pair. For a mark clique A of size a, let N_l(A,i,h) count l-cliques having exact marked intersection A, i vertices from K (h of them in W), and j=l-a-i vertices from Q, for l=r or q. The h strata partition the inherited core rectangle moment F_A(j,i). Necessarily max(0,l-a-q)<=h<=min(i,w).

For a marked common-neighbor state (u,v,p), b is the number of matched K common neighbors and x=u-b the unmatched number. The possible b lie in [max(p,u-w), min(u,q,q-v+p)]. Counting in the matching-only graph, the number of eligible core cliques in an h stratum is at most

    C(x,h) sum_l C(p,l) C(b-p,i-h-l) C(v-l,j).

Choose the left matched vertices first, with l in pairs whose right endpoint is also a common neighbor; exactly l of the v right vertices are then unavailable. This is exact if either shore has size zero; otherwise additional missing edges only decrease the number. For any set of h strata take the minimum (one shore only) and maximum of their **sum at one b** over the indicated interval. Multiply by the existing integer state populations, summing over mark-subset orbits. This gives linear upper and, for pure-shore cliques, lower bounds. No independence of different marked common-neighbor sets is assumed.

## 2. Disjoint-clique coefficient

Fix a q-clique Y with mark intersection A, a=|A|, i K vertices, h of them in W, and j=q-a-i Q vertices. A disjoint r-clique X with mark set B of size b, s Q vertices and k unmatched K vertices has r-b-s-k matched K vertices. Necessarily A and B are disjoint. In the matched slots, j slots occupied in Y by a Q vertex admit only the K endpoint into X, i-h occupied by K admit only Q, and a+h empty slots admit either endpoint or neither. There are w-h remaining unmatched vertices. Thus the number of possible X with this B and these ranks is at most the exact integer coefficient

    c(r,q,a,b,i,h,s,k) = C(w-h,k)
        [x^(r-b-s-k) y^s] (1+x)^j (1+y)^(i-h) (1+x+y)^(a+h).

The expression counts the matching-only relaxation exactly; ignoring further nonedges only increases it. This is zero if k>w-h. In particular every unmarked maximum clique uses all of W, so only q-cliques with h=0 can recover such a switch.

Let O_B and O_A be automorphism orbits of mark cliques. For a fixed A in O_A the number m(A,O_B) of B in O_B disjoint from A is constant on O_A. For any family of distinct (O_B,s,k) strata, sum the population N_r on the left. Choose one disjoint q-clique for every actual r-clique in the family. For each q-clique Y on the right, the number of assigned X is at most the sum of m(A,O_B)c over the family. Sum these capacities against N_q(O_A,i,h). This proves the incidence inequality directly for the orbit sums. The implementation uses singleton strata, per-orbit and per-rank groups, per-mark-size groups, and the full/marked families. It introduces no assignment variables. It also applies to marked maximum cliques, a case not covered by the original unmarked switch incidence constraints.

## 3. Positive-demand switch rank cuts

An unmarked full switch S has complementary core q-set with one opposite endpoint per matched pair. If its missing cut has matching number >=d, any exterior q-clique uses >=d marks. A fixed exterior q-clique of mark size a and h=0 specifies the orientation of exactly q-a pair slots. If i of its core vertices belong to K, any disjoint full switch of rank s has the i selected slots fixed and chooses s-i of the a unspecified slots. Thus its recovery incidence at rank s is at most min(g_s,C(a,s-i)), where g_s is the exact full-switch rank signature. This is a more informative bound than treating the number of q-cliques at different ranks as undifferentiated capacity.

Let D_d be the refined lower count of switches of demand >=d from the existing mark table. For a rank interval I contained in [d,q-d], at least

    max(0, D_d - sum_{s in [d,q-d] minus I} g_s)

such switches lie in I. Their total demand is bounded above by summing N_q(O_A,i,0) times sum_{s in I} min(g_s,C(a,s-i)) over a>=d. All coefficients are nonnegative integers.

A useful further exact observation: the full switches with **zero** missing cut are precisely the unions of the matched pairs of balanced weak components of the missing graph. Fullness forbids outgoing missing arcs across a switch or to unmatched K; zero cut forbids incoming arcs. Consequently its selected pairs form complete weak components without unmatched vertices. Conversely such unions give full switches with zero cut. Since the fixed matching saturates Q, a component with equal shore counts contains no unmatched K and any unbalanced component does. The zero-cut rank polynomial is the product of (1+z^b) over nontrivial balanced components with b Q vertices.

In the dense order-22 setting a large component has b>=q-1. Thus the zero-cut rank coefficients are bounded by 1 at rank 0, possibly one at rank 1 when q-b=1, and, only if the large component is balanced, one at rank b and possibly one at q when q-b=1. All other coefficients vanish. For d=1 this provides the additional interval lower bound sum_{s in I} max(0,g_s-zmax_s). Each shape's rank coefficients and demand are conditioned on its one-hot selector. If several shapes have the same capacity vector, use one row with their selector-weighted lower demands. Multiple bounds for the same selector and coefficient vector combine by maximum, not addition.

## 4. Strict finite example

Take r=4,q=3,W={k_3}, one mark m. The missing graph has diagonal pairs, missing arcs q_0 k_1, q_1 k_0, q_2 k_0. The active SCC {0,1} is a successor of 2. The only positive-demand full switch is S={0,1}. The mark sees exactly k_0,k_3,q_2. Both the actual graph and the graph replacing q_2 k_0 by q_2 k_1 have the same rank signature and marked state (u,v,p)=(2,1,0). The alternative admits recovery m,k_0,q_2, while the actual graph does not: its only marked q-cliques are m,k_3,k_0 and m,k_3,q_2. Both include the unmatched k_3, which belongs to every unmarked maximum clique. The aggregate rank capacity ignoring h is 2, whereas the new h=0 capacity is 0 for the demanded switch. This is a strict separation of the aggregate/feasible-cover relaxation, not an assertion that the full earlier order-22 integer model admits this small graph.

## 5. Executed regression and integration

[Integer row generator](../sims/golden_recovery_rank_agent93.py), [independent literal regression](../sims/golden_recovery_rank_test_agent93.py), and [deterministic adapter patch](../sims/golden_recovery_rank_patch_agent93.py). Local standard-library Python PASS:

    EXACT disjoint coefficients 8174
    EXACT marked slot interval bounds 84953
    EXACT graph rows: eligible, inequalities, zero-cut checks (2813, 16868, 3357)
    STRICT aggregate vs slot-aware (2, 0)

The first test enumerates every matching-only core subset for the stated q<=4 and w<=2 range; the second enumerates all marked membership subsets and all h-subsets of the strata. The third uses 4,000 deterministic small graphs, retains 2,813 with the exterior-existence property, and checks literal clique counts and rank demand. The separate zero-cut component characterization is checked on 3,357 maximum-cap graphs. This is regression evidence, not the general proof.

Workflow case field rank_recovery=true (requires mark_recovery=true) uses the patched adapter. The original exact Farkas checker and shape-first splitting are unchanged; old journals keep their original root system. No new full type is counted until complete exact replay. Independent mathematical review and scoped priority remain pending.
