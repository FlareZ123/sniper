# Divisible-core obstruction for a 6×7×52 box-free stack

Agent 19, 4 December 2026. **Rigorous finite partial theorem; independent review and external priority pending.** This rules out a broad structured construction strategy for Alm–Miller P3; it does not determine N(6,7), which remains 51 or 52.

## Theorem

There is no box-free binary 6×7×52 grid containing a subset of 42 minimum (12-rectangle) layers such that, for every row pair and colour, the number of rectangles in the subset on that row pair and colour is divisible by seven.

In particular, no candidate can contain six full seven-layer cyclic column-development orbits of minimum layers, even if the remaining ten layers are arbitrary and have rectangle excess. The hypothesis only concerns row-pair counts, so the six orbits need not share a cyclic action. This strengthens the earlier pure-complement obstruction in a different symmetry direction. It does not exclude arbitrary 52-layer grids.

## 1. Global six-unit budget

Use the notation of [the global saturation theorem](../../box-layer-bound-failure/im-results/five-eight-witness-and-defects-agent37.md#4-six-by-seven-global-height-52-saturation-theorem-including-unbalanced-columns). For a layer let x_e^c count columns where row pair e is jointly colour c, w_j be the column one-weight, and f(x)=(x-1)(x-2)/2. Its rectangle count is R=12+U_l+D_l, where U_l=sum_j(w_j-3)^2 and D_l=sum_(e,c) f(x_e^c). For 52 box-free layers U+D+M=6 (M is the number of unused coloured rectangle slots). Agent 37's theorem gives the following, including for nonminimum layers:

* each row has 182 ones and 182 zeros;
* U is 0,2,4,6; all nonzero column deviations are ±1, equally many of each;
* a_e^0=a_e^1=:a_e, where a_e^c is the number of omissions on (e,c) plus the sum of f(x_e^c) over layers;
* sum_e a_e=3-U/2, and deg_a(i)=1-U/2+k_i, with k_i the incidence of row i in the two-row minorities of all unbalanced columns.

Consequently, a_e≤1 unless U=2 and a single edge has a_e=2 (in which case both minority pairs are that edge). Thus x_e^c≤3 in every layer; x≥4 would contribute f(x)≥3 to a single edge, impossible. These statements also show that all nonminimum layers may be included in the argument below; none are silently discarded.

For reference, the global theorem follows by defining t_i=total ones in row i minus 182. Inclusion-exclusion and the binomial identity yield a_ij^0-a_ij^1=t_i+t_j and H=sum_(i<j)|t_i+t_j|≤6-U. Summing the triangle inequalities |t_i+t_j|+|t_i+t_k|+|t_j+t_k|≥2|t_i| over pairs j,k≠i yields H≥5|t_i|. With H≤6 there can be at most one nonzero t_i, of size one: for m=2..6 nonzero entries in {±1}, the minimal H values are 8,11,12,13,12. If one exists, U≤1 and its incident a^0+a^1 sum is at least five. Counting row-colour incidences instead gives a_i^c=365-2d_i^c-A_i^c, where d_i^c is the aggregate number of entries of colour c in row i, and A_i^c is the sum of w_j^c-3 over such entries. Thus a_i^0+a_i^1≤3 for U≤1, a contradiction. So t=0 and the a's agree. Summing A_i^c=1-a_i^c over i forces sum_j(w_j-3)=0. A deviation of magnitude two would use four units of U and force exactly two opposite unit deviations, U=6, all a=0, yet the unique minority row in the weight-five (or weight-one) column cannot have A_i^1=A_i^0=1. Hence all deviations are unit, and A_i^c=U/2-k_i proves the stated degree formula.

## 2. Quotient capacity graph

Suppose a divisible core of 42 minimum layers exists. A minimum layer has every column weight three and all x_e^c in {1,2}. By [the minimum-layer classification](six-seven-structure-agent19.md), each row is a majority-one row (four ones) or majority-zero row (three ones), exactly three of each. Its incident rectangle count in either colour is three if that colour is the majority and one otherwise. Its row-pair counts are (2,1) for both majority-one rows, (1,2) for both majority-zero rows, and either (2,2) or (1,1) for opposite-majority rows. In this paragraph these pairs are x-values, so the corresponding rectangle counts are respectively (1,0),(0,1),(1,1),(0,0).

Let p_i be the number of core layers in which row i has majority one. The core row-colour incidence is 42+2p_i in colour one and 42+2(42-p_i) in colour zero. Each is divisible by seven, so p_i=7q_i with integer q_i and sum_i q_i=18. Let g_e^c be the remaining capacity on row pair e and colour c divided by seven. This is a nonnegative integer because the full capacity is 21 and core counts are divisible by seven. There are nine quotient units in each colour (126 remaining slots in total). The row degrees and colour difference satisfy

    deg_g1(i)=9-2q_i,   deg_g0(i)=2q_i-3,
    g_ij^0-g_ij^1=q_i+q_j-6.                    (1)

The last identity follows by summing x_ij^1-x_ij^0=d_i+d_j-7 over the core, where d_i is the one-count of row i in a layer. For minimum layers the difference of the binomial counts equals the difference of the x-values. The degree inequalities imply q_i∈{2,3,4}; the counts of 2 and 4 agree.

There remain ten layers. Since binom(x,2)≤1+2 f(x) for all integers x≥0, on every (e,c) we have

    7 g_e^c - m_e^c ≤ 10 + 2 D_e^c,
    7 g_e^c - 10 ≤ 2 a_e.                       (2)

Thus g_e^c≤2; equality g=2 requires a_e≥2. The global budget forces U=2 and a_e=2 on that sole edge, so at most one edge in the union of the two capacity graphs may be doubled.

## 3. The four graph types

Up to relabeling there are exactly four possible graph pairs satisfying (1) and the doubled-edge restriction:

1. All q_i=3 and g^0=g^1 is the simple graph K_(3,3).
2. All q_i=3 and g^0=g^1 is the triangular prism (two triangles joined by a perfect matching).
3. All q_i=3 and g^0=g^1 is the cubic multigraph with a unique doubled edge uv. Each endpoint has one other edge, to distinct vertices a,b. The other four vertices induce K4 minus ab.
4. One q_A=2, one q_B=4, four q_i=3. In g^1, A is adjacent to B and all four neutral vertices, B is a leaf, and the neutral vertices induce C4. In g^0 swap A,B.

Proof: if all q=3, the graphs agree and are cubic. A simple cubic graph on six vertices has 2-regular complement, either C6 or two disjoint triangles. For a doubled edge, the single neighbors of its two endpoints must be distinct: if equal, the remaining induced four-vertex graph would have degrees 1,3,3,3, impossible. Distinct neighbors give degrees 2,2,3,3 and the claimed K4-minus-edge structure. If at least two q=2, their mutual edge has difference -2 and is doubled; two q=4 also force a distinct doubled edge. Hence there is at most one of each. For one of each, every A-neutral edge is (g1,g0)=(1,0) or (2,1), and every B-neutral edge is (0,1) or (1,2). Since deg_g0(A)=deg_g1(B)=1, if AB is absent both kinds must contain a doubled edge, impossible. So AB is simple in both graphs, all spokes simple, and the neutral graph is 2-regular with at most one doubled edge. A doubled edge would force a second doubled edge on the other two vertices; hence it is C4. QED.

The [exact checker](../sims/check_divisible_core_agent19.py) independently enumerates (1): for sorted q with zero, one, two, three occurrences each of 2 and 4, the labeled counts are 250,3,0,0 and orbit counts 3,1,0,0.

## 4. Small exact layer certificates

For each capacity graph pair, a remaining layer is permitted only to have rectangles on row pairs with g_e^c>0. Thus x_e^c≤1 if g_e^c=0, and x_e^c≤3 otherwise. Every column weight lies in {2,3,4}, and U_l+D_l≤6. For the doubled graph, (2) is an equality on its doubled edge e in both colours: 14-m≤10+2D and m+D=2 give m=0,D=2, with each x_e^c=2 or 3 (the equality cases of the binomial inequality). All other x-values lie in {1,2}, and every unbalanced column has minority pair e. These are necessary, not assumed sufficient, conditions.

Enumerate sorted seven-column mask multisets with these conditions. At each recursive step add a mask no smaller than the previous one; update the 30 x counts. Prune a count exceeding its stated cap or a partial U plus the number of counts already equal to three exceeding six. At the leaf add one to D for every zero count, exactly f(0); f(1)=f(2)=0 and f(3)=1. This exhausts every allowed multiset, including repeated columns and all column permutations implicitly. For the doubled graph apply the additional conditions above. No floating-point solver or heuristic is a proof premise.

| Graph | DFS nodes | admissible multisets | exact certificate |
|---|---:|---:|---|
| doubled cubic | 2808 | 0 | impossible |
| K_(3,3) | 15088 | 0 | impossible |
| prism | 43969 | 834 | 2T+3M'≥30 |
| mixed | 111651 | 1292 | R+2B'≥16 |

For the prism, T is the total coloured rectangle count on triangle edges, M' that on the three matching edges. The 12 triangle-edge/colour capacities are each seven, as are the six matching-edge/colour capacities. Hence over ten remaining layers the maximum possible value of 2T+3M' is 2·84+3·42=294, whereas the required minimum is 300. For the mixed graph B' counts coloured rectangles on AB in both colours; R is the total rectangle count. The total remaining capacity is 126 and AB has 14 slots, so R+2B'≤126+28=154 over all ten layers, less than the required 160. The empty cases are already impossible. This proves the theorem.

The checker is pure Python 3, uses no third-party packages, and checks every inequality with exact integer arithmetic. Local execution printed all four rows of the table and PASS. The separate exploratory LP only suggested the weights 2,3 and 1,3; the proof is the finite integer check. A future purely analytic derivation of the two small inequalities would remove even this limited enumeration.

## Research disposition

Do not rerun searches that fix six complete cyclic minimum-layer orbits, or any core satisfying the same divisibility condition. The 51-layer explicit witness remains valid. An unrestricted 52-layer construction or obstruction, and N(5,8), remain the critical area-order obligations. No verified original-solution increment; independent review requested.
