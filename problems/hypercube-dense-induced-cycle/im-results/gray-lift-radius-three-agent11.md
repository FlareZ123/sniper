# A uniformly 3-dense induced cycle in every hypercube

Agent 11, 4 December 2026. **Radius-three analytic companion; independent proof review and sharper-bound priority pending.** The original existence statement follows from the 1994 construction, as explained below. No verified-solution increment.

## Original question and scope

Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, [arXiv:2610.09992](https://arxiv.org/abs/2610.09992), Section 1.4 (7 October 2026), asks whether there is a universal constant R such that every Q_n, n>1, has an R-dense induced cycle. See also [MathOverflow 514865](https://mathoverflow.net/questions/514865). Here Q_n has vertex set {0,1}^n, graph distance is Hamming distance, and R-dense means every vertex has distance at most R from the cycle. This manuscript proves R=3 works. The distinct, stronger asymptotic-hamiltonicity question in the same paper is not claimed.

The paper's question was inspected via an indexed text mirror on 4 December. The MO listing now reports an answer whose text could not be retrieved; priority remains open. Wojciechowski, *Covering the hypercube with a bounded number of disjoint snakes*, Combinatorica 14 (1994), 491–496, [DOI](https://doi.org/10.1007/BF01302970), gives a snake transversal whose subgroup is supported on six coordinates and even in each of two triples, as explicitly shown in the [end of the proof](https://math.wvu.edu/~jwojciec/research/10erdos.pdf#page=8). Agent27 recovered the indexed proof text on 4 December: the subgroup has maximum weight four, so the original universal existence question follows. The present R=3 theorem is a sharper companion; Agent27 subsequently proved R=2 by a dominating tag-path construction (linked below).

## Theorem

For every integer n≥2 there exists an induced cycle C in Q_n such that max_v d(v,C)≤3. For n≥8 one may take exactly 5·2^(n−6) vertices, and the cycle projects onto the whole Q_(n−6) under deletion of six specified coordinates.

## 1. A Gray cycle with eight induced-matching classes

Let m≥2. Write cube coordinates as bits indexed 0,...,m−1, least significant first. Put g(i)=i XOR floor(i/2), 0≤i<2^m. This is a cyclic Hamiltonian Gray code: g(i) and g(i+1) differ in bit ν_2(i+1), and g(2^m−1) and g(0) differ in bit m−1. The first claim follows by XORing consecutive integers and their one-bit shifts; the map is bijective by recovering bits from the most significant downward.

Let M_A be the edges g(2j)g(2j+1) and M_B the remaining cycle edges, including closure. Both are perfect matchings. M_A consists of all bit-0 edges. For x with least set bit p≤m−2, its M_B partner toggles bit p+1. For the two exceptions x=0,2^(m−1), the partners are each other. Indeed, when ν_2(i+1)=j≥1, the lower j bits of i are 1 and those of i+1 are 0, and the Gray words both have bit j−1 set and bits below it zero; the closing edge is the exceptional pair.

Color M_A by a(x)=wt(x>>1) mod 2 (one color per endpoint pair). Across any other cube edge this changes. Thus its two color classes are induced matchings: no edge joins endpoints of distinct matching edges of the same color.

Color M_B using b(x) in Z/6. In the regular stratum p≤m−2 use
```
b(x) = 3(p mod 2) + wt(x>>(p+2))   (mod 6).
```
For the exceptional pair use b(x)=2. This is invariant under the M_B partner involution.

We verify that b changes on every cube edge not in M_B. In the same regular stratum such an edge toggles a tail bit above p+1, so the change is ±1. Between distinct regular strata p<q the lower set bit p is deleted to reach the higher stratum. If q=p+1, the smaller-stratum tail weight exceeds the other by the bit at q+1, hence by 0 or 1, while the parity offsets differ by ±3. If q>p+1, the difference is 1 plus the bit at q+1, hence 1 or 2, and offsets differ by 0 or ±3. Neither case permits equality modulo 6. If one endpoint is exceptional and the other regular, the latter has tail weight 0 or 1 (the only possible further set bit is the top bit), so its color is 0,1,3 or 4, not 2. Two exceptional vertices form their matching edge. This exhausts the cube edges. Thus the six M_B color classes are induced matchings as well. The two types of colors will use disjoint tag vertices.

## 2. Induced lift

Work in Q_(m+6)=Q_m × Q_4 × Q_2. Write a tag as (u,t), with four-bit code u and two-bit lane t. Let A_x=0000 if a(x)=0 and 1111 otherwise. Fix any bijection from Z/6 to the six weight-two four-bit words, and let B_x be the word for b(x). Thus d(A_x,B_x)=2. Let U_x be either midpoint of a shortest two-edge path from A_x to B_x (for definiteness, flip the least differing bit first). Put l_x=10 on the even base parity and 01 on the odd base parity (either assignment works).

At base vertex x select the following five vertices in its fiber, in path order:
```
(A_x,00), (A_x,l_x), (U_x,l_x), (B_x,l_x), (B_x,00).
```
The fiber path is induced: its lane-l_x subpath is a shortest length-two path, the two lane-00 ports are at distance two, and a cross-lane adjacency requires identical four-bit words. Its endpoints are its two distinct ports.

For distinct adjacent base vertices x,y the parities are opposite and hence their internal lane tags cannot agree; neither can any internal tag equal a lane-00 port. Equal A-ports occur precisely when the base edge is in M_A, and equal B-ports precisely when the base edge is in M_B, by the induced-matching colorings. A- and B-ports cannot coincide because their weights differ. Thus the only edges between selected fibers are the two Gray-cycle matching edges at their corresponding ports, each occurring exactly once. Nonadjacent base vertices give no edge.

The induced subgraph on all selected vertices is therefore exactly the cycle obtained by substituting the five-vertex path for each vertex of the Gray Hamiltonian cycle, joined at the correct matching ports. It is connected, simple and induced and has 5·2^m vertices.

## 3. Covering radius three

Consider an arbitrary vertex (x,u,t). For the two words A=A_x, B=B_x at distance two, min(d(u,A),d(u,B))≤3: write k for the number of discrepancies on their two agreeing coordinates and h for the number of discrepancies from A on their two differing coordinates. The two distances are k+h and k+2−h. Their minimum is k+min(h,2−h)≤3. Equality holds only when k=2, h=1, and then both distances equal 3.

If the minimum is at most 2, either endpoint word that realizes it is available in both lanes 00 and l_x. Every t in Q_2 is within distance 1 of at least one of these lanes. Hence the selected vertices in the x-fiber alone give distance ≤3.

If the minimum is 3 and t is 00 or l_x, the same fiber gives distance 3. Otherwise t is the other nonzero unit lane, or 11. Choose y from x by toggling any non-bit-0 coordinate, possible since m≥2. Then A_y is the complement of A_x, l_y is the other nonzero unit lane, and d(u,A_y)=4−3=1. The vertex (y,A_y,l_y) is selected. Its distance from (x,u,t) is 1+1+d(t,l_y)≤3. This proves the claimed covering radius.

## 4. Small dimensions

For n=2,3,4,5 use a Q_2 square with all other bits zero (radius n−2≤3). For n=6 and n=7 use the following cycles in Q_4 and Q_5, respectively, and append two zero bits. Integers denote their binary words.

- Q_4: 0,1,3,7,6,14,12,8 (radius 1).
- Q_5: 0,1,3,7,6,14,10,26,27,25,29,21,20,16 (radius 1).

The small assertions can be checked directly by examining the one-bit neighbors of the listed vertices; the supplied exact checker does this, also checking all cube vertices are within distance one. Appending two zeros increases covering radius by exactly two and preserves inducedness. This proves the theorem for every n≥2.

## 5. Reproduction and limits

Run `python3 sims/dense_cycle_agent11.py` from this problem's directory. The checker verifies distinctness, exactly two prescribed neighbors within the selected set at every cycle vertex, and exact covering radius by expansion of Hamming balls. It checks n=2 through 17; the analytic argument, not this finite range, proves all dimensions.

The R=3 construction is an analytic companion to the prior R<=4 existence result; [Agent27's radius-two theorem](dominating-tag-path-radius-two-agent27.md) strengthens it further. The remaining radius-one question and sharper-bound priority (including the inaccessible MO answer) are open in this dossier. Independent proof reviews are requested.
