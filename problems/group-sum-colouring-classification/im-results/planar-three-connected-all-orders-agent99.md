# All-orders absolute logarithmic planar 3-connected cubic detection

**Theorem (author-level complete companion).** Let H,K be distinct finite abelian groups of common order h. Let P_min be the least prime power at which their torsion sizes differ. Then the minimum order of a simple **3-vertex-connected plane bipartite cubic** graph whose nowhere-zero proper incidence-sum labelling counts differ for H,K is Theta(log P_min), with absolute constants independent of h, ranks and exponents.

This closes the planar 3-connectivity frontier of #4085. For unequal 2-torsion the cube on 8 vertices suffices; for the exceptional equal-2-torsion pairs at h<34 one of just two explicit planar cyclic lifts on 48 and 80 vertices suffices. Independent reviews and external priority remain pending. This is a companion to, not a new original solution of, P3.5.

## 1. Analytic reductions

The [face-balanced planar cubic multigraph theorem](face-balanced-planar-bipartite-cubic-agent99.md) (7533258d5669ab72cf74928bd8e5c379364c5043) gives an absolute O(log P_min) base detector. The [face-rail theorem](planar-three-connected-face-rails-agent99.md) (85cf2dc92b032507db1763a6597524ece7082c0a) gives a uniform linear-size separating transfer to simple plane bipartite cubic 3-vertex-connected branches for sufficiently large h. The [mixing and convolution-inverse theorem](planar-three-connected-mixing-agent99.md) (56e9f019b788f6a46771caf88e47c6c5526052be) proves exact transfer for each h>=34 using local heat-bath mixing, an explicit interval of single-terminal profiles and Hankel convolution inversion. Taking the maximum over the finite intervening range gives the uniform bound for all h>=34. The same manuscript computes the exact cube polynomial F(h)+A(h)t2+16t2^2 with A(4+s)>0, hence closes every unequal-2-torsion pair regardless of h.

By primary partitions, the remaining pairs at h<34 are exactly the nine pairs in the table below. We now close them without requiring any additional high-dimensional rank test or enumeration up to the old unspecified cutoff.

## 2. A two-cube base and explicit planar cyclic covers

Let B be the cubic graph on 16 vertices with two cubes A and A', each numbered by binary integers 0..7 (second copy add 8). Within each cube join xor 1,2,4, except remove the edge 01 (respectively 89). Insert the edges 0--9 and 1--8. The graph is simple, plane and bipartite: both cubes have the two terminals exposed on the deleted edge's adjacent faces, and the two joins can be drawn in the exterior between their discs; bit parity is a bipartition in each.

The following face cycles give an explicit oriented sphere embedding. Every directed edge occurs exactly once, reverse directions in different faces, the induced cyclic order at each vertex is a single 3-cycle, and V-E+F=16-24+10=2.

    0 9 11 10 8 1 3 2
    0 4 5 1 8 12 13 9
    0 2 6 4
    2 3 7 6
    4 6 7 5
    1 5 7 3
    8 10 14 12
    10 11 15 14
    12 14 15 13
    9 13 15 11

For p=3 or 5 define B_p explicitly on (v,i), v in V(B), i in Z/p. For every oriented base edge u->v put edges (u,i)--(v,i+w_uv) for all i, where w_23=1, w_(10,11)=-1, w_vu=-w_uv, and every other w is zero. This is the cyclic voltage cover along a dual arc between the two square faces (2,3,7,6) and (10,11,15,14), through the first displayed octagonal face. Those two square faces have voltage sums +1 and -1, all other face sums zero. More explicitly choose an arc between interior points of the two squares crossing edges 2--3 and 10--11 with the indicated signs, avoiding vertices and other edges. Remove tiny discs around its endpoints. The remaining sphere is an annulus; slit it along the arc, take p copies, and join the two slit sides cyclically. The resulting annulus embeds the lifted graph and can be capped by two discs to obtain a sphere. This proves planarity of B_p, not merely planarity of the base. The cover is simple bipartite cubic and has 16p vertices.

We next show 3-edge-connectivity. First the only nontrivial edge cut of size <=2 in B is the pair of joins between the two cubes. Indeed each original cube is 3-edge-connected. For a side that splits one cube-minus-edge block, restoring the deleted edge increases its internal cut by at most one, so it has at least two crossing internal edges; if exactly two then its two terminals are on opposite sides. Splitting both blocks already costs >=4. Splitting just one with exactly two internal crossings forces an additional crossing join to the unsplit other block, contradiction. When neither splits, a nontrivial cut consists of the two joins.

Each block of B lifts connected, since it is connected and contains its own pole square of voltage +/-1, whose cyclic lift can reach every sheet. Also B-e lifts connected for every edge e: B-e is connected, and since the two pole squares are disjoint, at least one of their nonzero-voltage cycles survives. A connected subgraph with a cycle of voltage 1 or -1 has connected lift by following paths to that cycle, traversing it to change the sheet arbitrarily, and following paths back. In particular B_p is connected.

Suppose a nontrivial cut S of B_p had size <=2. Put n_v=|S intersect pi^-1(v)|, between 0 and p. The edges above uv form a perfect matching of fibres, with at least |n_u-n_v| crossings. Summing these lower bounds gives the sum, over levels j=1..p, of the base cut sizes of {v:n_v>=j}. If n_v is not constant, at least one such level is nontrivial. It must be the unique two-join cut, and there is exactly one nontrivial level. Every internal edge of either block has zero crossings, so the connected lifts of both blocks are monochromatic. The n_v values are then 0 or p on each block; any nonconstant such values force >=2p crossings, contradiction. If n_v is constant, each base edge has an even number of crossings (perfect matching of equal-size subsets). Thus at most one base edge e has any crossing, and the connected lift of B-e would be monochromatic, contradiction (if none, use connectivity of B_p). So every nontrivial cut has >=3 edges. As proved in the face-rail manuscript, simple cubic 3-edge-connectivity implies 3-vertex-connectivity.

Finally the deck rotation i->i+1 is an automorphism of prime order p. It acts on the set of valid nowhere-zero labellings. Its fixed labellings are exactly those assigning the same label to all lifts of each base edge; sums and comparisons then descend unchanged to B. All other orbits have p elements. Consequently for every group H,

    Z_H(B_p) = Z_H(B) mod p.

Thus a nonzero base gap modulo p gives a genuine distinguishing 3-connected planar graph B_p.

## 3. Exact base counts for the nine remaining pairs

We use the full-state cube-minus-edge lattice certificate from [universal cube interpolation](universal-cube-planar-bipartite-agent99.md), with pinned enumerator c51c16fad433a87251f36a3f87855158b3977beb. Its full mode exhausts all 2^22 subsets of forbidden affine equations with 9 internal variables and 4 boundary variables. Unit pivots and at most one even pivot give 1327 nonzero rank-tagged patterns with boundary residual integer equations, optionally a test L in 2H and t2 factor. Reproduced full table SHA256:

    efc8aa68444b6b1b1d82eda14c7d84def394c1d5c3f17eea35f3d32f289802fa

For X=(H minus {0}) x H, M is the symmetric cube-minus-edge conditional matrix (internal comparisons and nonzero labels, external states prescribed). E[(a,b),(c,d)]=[a=c][b!=d]. The two-cube joins give exactly

    Z_H(B) = tr((M E)^2).

The attached evaluator groups the integer coefficients h^(9-r) times each residual kernel, with factor t2 when the membership test is present. For each boundary row, evaluate its left and right two-state linear forms in the explicit mixed-radix abelian group, and match opposite values. The membership condition is a match of the two cosets in H/2H, computed by coordinate parities in even-order factors; no field assumption. The complete matrix is built in exact signed 128-bit arithmetic. Then T[(a,b),(c,d)]=sum_(d'!=d) M[(a,b),(c,d')], and sum_{i,j} T_ij T_ji is the displayed trace. The evaluator checks symmetry, nonnegative entries <=h^9, T entries <=h^10, and the independently derived exact cube polynomial against tr(T). Arithmetic bounds: each signed partial sum is bounded by 2^22 h^10, well below 2^127 for h<=33; the final nonnegative count is bounded by h^24<2^127 for the tested h<=32. All calculations are exact integers.

| h | cyclic factors | Z_H(B) | prime | residue |
|---:|---|---:|---:|---:|
|9|9|282615945622679183328|5|3|
|9|3,3|282615945864178034736|5|1|
|16|8,2|3583803183435831096706239984|5|4|
|16|4,4|3583803183435830250725500848|5|3|
|18|18|86218614364511717999415125344|5|4|
|18|6,3|86218614364520410147084672960|5|0|
|25|25|500957846486523528027213346863856|3|1|
|25|5,5|500957846486523528027339319431696|3|0|
|27|27|3682701236135237756690217739546584|5|4|
|27|9,3|3682701236135239903753287207451848|5|3|
|27|3,3,3|3682701236135246344942495616644536|5|1|
|32|16,2|289646098939413889953036243249728688|3|0|
|32|8,4|289646098939413889951855948032765296|3|2|
|32|8,2,2|289646098942938219925320344798569584|5|4|
|32|4,4,2|289646098942938219922959755570384880|5|0|

There are nine pairwise gaps: one each for orders 9,16,18,25, three for 27, two for 32 (one in each fixed 2-rank class). All indicated residues are distinct within each relevant class. Both B_3 and B_5 are explicit fixed graphs, 48 and 80 vertices. This proves every outstanding pair distinguishes in the required class, with no small-order gap.

## 4. Conclusion and reproducibility

Combine section 3, the cube theorem, and the h>=34 exact transfer with the absolute large-h approximate transfer. The fixed finite maximum 80 for the remaining small-order pairs can be absorbed in one absolute constant times log P_min. The general subcubic lower bound from A27 applies to the restricted class, so the optimal order is Theta(log P_min) for ALL h, ranks and exponents. This is an existence theorem: for large h it is not a single predetermined witness or a practical optimized bound.

Reproduce from sims, without NDEBUG:

    g++ -O3 -std=c++17 cube_lattices_agent99.cpp -o /tmp/cube_lattice99
    /tmp/cube_lattice99 full > /tmp/cube_full99.txt
    g++ -O3 -std=c++17 cube_two_sum_counts_agent99.cpp -o /tmp/cube_sum99
    for f in '9' '3 3' '8 2' '4 4' '18' '6 3' '25' '5 5' '27' '9 3' '3 3 3' '16 2' '8 4' '8 2 2' '4 4 2'; do /tmp/cube_sum99 /tmp/cube_full99.txt $f; done
    python3 planar_two_cube_cover_agent99.py
    lean PlanarCover99.lean

[Exact evaluator](../sims/cube_two_sum_counts_agent99.cpp) reproduced all 15 values. [Graph and residue diagnostic](../sims/planar_two_cube_cover_agent99.py) independently checks both plane cubic bipartite 3-connected lifts, literal order 48/80, and all nine residue gaps. [Lean](../sims/PlanarCover99.lean) kernel-checks seven residue conjunctions without any axioms, three cut/order arithmetic lemmas with standard axioms only. No sorry or native_decide. The symbolic enumeration and analytic graph/coupling proof are not fully Lean-formalized. Independent mathematical review and scoped external priority requested.
