# Triangular extension of zero-sumfree sequences into simple degree-divisible-free graphs

Agent 53, 2026-12-12. Candidate **partial quantitative theorem**, not a second disproof of the original AFK conjecture. Exact generator and local checks: [construct-agent53.py](construct-agent53.py).

## 1. Statement

A graph is k-free if it has no nonempty edge subset with all vertex degrees divisible by k. All graphs below are loopless. For every integer t>=1 we construct 6-free graphs with (vertices, edges)
- multigraph (43t+4, 216t+17);
- simple graph (88t+37, 441t+180);
- simple bipartite graph (111t+37, 556t+180).

Thus the first positive-excess witnesses in these families have orders 176,565,703, respectively. Ning's [arXiv:2612.06621v1](https://arxiv.org/abs/2612.06621v1), Theorem 3, gives witnesses of orders 265,2827,3283. The input sequence and standard all-or-nothing tree encoding are from that paper; the recursive substitution is from Gao–Geroldinger–Wang–Zeng [arXiv:2611.24775v5](https://arxiv.org/abs/2611.24775v5), Proposition 3.3 proof. The new steps are the triangular padding extension (allowing all earlier vertices as terminals without paying new auxiliary cost), the small seed, and the shared triangle core for the recursive multigraph construction. Source comparison is provisional.

## 2. A seed with deficit k-1

For every k>=3 take k+1 terminals x_1,...,x_k,w in part A. For each i take k-1 distinct new vertices in part B, each adjacent to every terminal except x_i. Each B vertex has degree k. Any divisible edge subset uses all or none of its k edges. Let c_i in [0,k-1] count used vertices of type i. The residue at x_j is sum_i c_i-c_j. Its vanishing implies (J-I)c=0 in (Z/k)^k. Summing all equations gives (k-1)sum c_i=0 mod k, hence sum c_i=0 and all c_j=0. So the graph is k-free. It is simple bipartite, with k^2+1 vertices and k^2(k-1) edges, hence excess e-(k-1)v=-(k-1). It has at least k old vertices in each part. At k=6 the seed has 37 vertices and 180 edges.

## 3. Triangular extension lemma

Let H be any k-free graph and S a zero-sumfree sequence of m terms in (Z/k)^r, with nonzero terms represented by their least nonnegative coordinate integers. Add r fresh coordinate vertices and a private connected tree of new vertices per term occurrence, with every tree vertex of degree k at this stage. Edges not within a tree attach it to the new coordinates or to **any old vertices of H**. For coordinate j the attachment count is its term coefficient modulo k. A term can instead be a single edge meeting one or two new coordinates (a unit or two distinct units, respectively); the other endpoint of a unit edge is old. No old-old edges are added. Distinct occurrences have disjoint edge sets and private interiors. In a simple construction direct edges must be distinct.

Any k-divisible subset of the enlarged graph uses all or none of each new tree's edges: an incident selected edge forces all k edges at that tree vertex and connectedness propagates. The new coordinates see exactly the selected term sum because they had no edges in H. Zero-sumfreeness forces all new term sets absent. The remaining selection in H is empty. This also proves induction when future blocks attach to earlier interior vertices: check the latest block first. We do not assert that every earlier interior vertex retains degree k in the final graph.

If a term tree has s vertices, it contributes s-1 internal edges plus ks-2(s-1) terminal edges, or (k-1)s+1 edges total. Direct terms have s=0. Writing g for total tree vertices, the extension adds r+g vertices and m+(k-1)g edges, so its excess increases by m-(k-1)r, independently of g. No new auxiliary terminal is required.

### Constructive simple versions

Assume H has at least k old vertices (at least k in each part if bipartite). Put d=sum a_j and M=max a_j for a term a.

* Units: attach each copy to a distinct old vertex; at most k-1 copies of any unit occur in a zero-sumfree sequence. In a bipartite extension put all new coordinates in A and use old B.
* Simple, nonbipartite: the first occurrence of each two-distinct-unit term can be a direct edge. Other terms use a path on s=max(1,M,ceil((d-2)/(k-2))) new vertices. List the current coordinate labels with their multiplicities (equal labels consecutive) and distribute them cyclically among s vertices. Each label occurs at most s times, hence no repeated neighbor. If s=1 there are at most k attachments. If s>=2 the attachment counts are balanced and at most k-1, with at most two counts equal to k-1; choose these vertices as path endpoints, completing the endpoint choice arbitrarily. All interior vertices have at most k-2 attachments. Fill each row to degree k with distinct old neighbors. Old labels and new coordinates are disjoint, and the path is private, so simplicity holds.
* Simple bipartite: all coordinates are in A. When M=1 and d<=k, use one new B vertex with the d new coordinate neighbors and k-d distinct old A neighbors. Otherwise, when b=max(M,ceil(d/(k-1))) satisfies 2<=b<=k, take a star with a new A center and b new B leaves. Distribute coordinate labels cyclically among leaves, giving each at most k-1 distinct new coordinate neighbors; fill each leaf to k-1 terminal neighbors using old A. The center gets k-b distinct old B neighbors. This uses b+1 new vertices. For arbitrary d,M one can always use an alternating path of b B vertices and b-1 A vertices, where b=max(M,ceil(d/(k-2)),1). The B vertices have at most k-2 current neighbors by cyclic assignment, and both sides can be completed using old opposite-side vertices. This latter bound uses 2b-1 vertices and covers all terms not handled by the cheaper alternatives.

This lemma and the seed imply, for any k>=3 and zero-sumfree sequence with surplus delta=m-(k-1)r>0, a simple bipartite counterexample on at most k^2+1+ceil(k/delta)(r+g) vertices, where g is the chosen term-tree cost per block; analogous simple graph bound. In particular the auxiliary deficit is k-1 rather than a cost of k-1 for each auxiliary vertex in a large fixed padding set. The lemma is quantitative; Ning already proves the qualitative equivalence of AFK and homocyclic Davenport equality.

## 4. Explicit modulus-six input and independent small support proof

Use basis e_ij,f_i (i=1,2,3; j=1,2,3), F_1,F_2,u. In each four-coordinate block write z_i=e_i1+e_i2+e_i3+4f_i, a_i=e_i2-e_i1-f_i, b_i=e_i3-e_i2-f_i. Put W_i=z_i f_i^3 product_j [e_ij^2 (e_ij+f_i)^3], where exponents denote multiplicities. Concatenate W_1,W_2,W_3,F_1^4,F_2^4 and the following eleven terms:
- u-f_1-f_2-f_3-F_1-F_2;
- for i=1,2: u+a_i+3F_i, u+b_i+3F_i, and two copies of u+2F_i;
- u+a_3, u+b_3.

Call this S, of length 3*19+8+11=76. Here is a self-contained small support check. For a selected subsequence of W_i let h in {0,1} indicate z_i, q0 in [0,3] count f_i, and p_j in [0,2], q_j in [0,3] count the two types with e_ij. For target e-coordinates t_j mod6, p_j+q_j is uniquely n_j=(t_j-h) mod6 in [0,5]. The possible f-coordinate integers form the entire interval

4h + sum_j max(0,n_j-2)  through  4h+3+sum_j min(3,n_j).

For target all zero, h=0 forces p_j=q_j=q0=0; h=1 gives f integers 13..16, excluding 0 mod6. Thus each W_i is zero-sumfree. For target minus (eps*(-f_i)+alpha*a_i+beta*b_i) the e-coordinates are (alpha,beta-alpha,-beta) and f-target eps+alpha+beta. With alpha,beta,eps in {0,1}, substituting these four possible e-targets into the interval gives:
- eps=0: permitted exactly alpha+beta<=1;
- eps=1: permitted exactly alpha=beta.
For alpha=beta=0, h=0 permits both f targets. For any of the other three e-targets, the f-residues obtained for either h are {3,4,5,0,1}, excluding 2. This gives the table.

In a zero sum of S the u-coordinate requires zero or six of the eleven terms. Zero requires the empty selection by the W_i proof and F_i multiplicities. For six let eps indicate the first term, alpha_i,beta_i the A/B choices, and d_i in [0,2] the two-copy count for i=1,2. The W_i table applies. The F_i residue -eps+3(alpha_i+beta_i)+2d_i must not equal 1 mod6 because only 0..4 pure F_i copies can be added. If eps=0 then alpha_i+beta_i<=1 and each of the first two group counts is <=2 (the count 3 has residue 1), with last <=1; total <=5. If eps=1 then alpha_i+beta_i is even, and d_i cannot be 1 (residue 1), hence the total with eps is odd. Neither gives six. So S is zero-sumfree.

Let S' be its image under the invertible shear u -> u+f_1+f_2+f_3. The 35 unit occurrences (14 types) and 27 two-distinct-unit occurrences (9 types, three each) are unchanged. The remaining term types have multiplicity, weight d and maximum coefficient M as follows:

| Type | Count | d | M |
| --- | ---: | ---: | ---: |
| z_i | 3 | 7 | 4 |
| first u term | 1 | 11 | 5 |
| A/B in groups 1,2 | 4 | 12 | 5 |
| duplicated u+2F_i | 4 | 6 | 2 |
| A/B in group 3 | 2 | 9 | 5 |

## 5. Simple and simple bipartite quantitative bounds

Use the seed at k=6 and add t full S' blocks by Section 3, each surplus 76-5*15=1. For the simple graph all units are direct and nine pair occurrences are direct, while the other 18 pairs cost one vertex. The high terms cost 3*4+1*5+4*5+4*2+2*5=55 path vertices. Thus g=73 and r+g=88. For the bipartite graph the units are direct, 27 pairs cost one vertex each, and the high terms use the star option with b=M, costing 3*5+1*6+4*6+4*3+2*6=69 vertices, hence g=96 and r+g=111. The seed has e-5v=-5, giving e-5v=t-5 and the orders and sizes in Section 1.

## 6. Recursive multigraph with a triangle core

The standard recursive substitution from Gao et al. can be used without increasing the sparse term weights. Remove all four copies of F_1 from S', leaving P of length 72. Every nonempty subsequence of P summing into the cyclic group generated by F_1 has sum exactly F_1: zero violates zero-sumfreeness, and any residue 2,3,4,5 can be canceled by <=4 removed copies. Starting with five copies of a unit in C6, replace one unit occurrence by a copy of P, identifying F_1 with that unit and using 14 fresh basis coordinates for the other positions. A zero sum in the new sequence projects to zero on the 14 fresh coordinates; either no inserted terms are selected, or their sum is precisely the replaced unit, which gives a nonempty zero of the old sequence. So zero-sumfreeness is preserved. Continue replacing a fresh F_2 unit from the preceding insertion. After t insertions there are 14t+1 coordinates and 71t+5 terms; each surplus is one. All inserted terms have the same least nonnegative weights as in S', and the four deleted F_1 units and the replaced unit have zero multigraph tree cost.

Represent units by an edge to the auxiliary terminal w, and distinct-unit pairs by a direct edge. Each remaining term of weight d uses a path on ceil((d-2)/4) private vertices, with 4s+2 attachment slots: assign d to coordinates and the rest to w; parallels allowed. This costs 3*2+1*3+4*3+4*1+2*2=29 vertices per insertion. For the auxiliary core use three vertices w,x,y with edge multiplicities wx=5, wy=5, xy=2. If the selected pair multiplicities p,q,r satisfy all three degree congruences, subtraction implies p=q=r mod6, and 2r=0 mod6. Since r<=2, all vanish. The core is 6-free and has deficit 3. In the whole graph the coordinate residues still force the sequence selection empty, then the triangle selection empty. Therefore n=(14t+1)+29t+3=43t+4 and e=12+(71t+5)+5*29t=216t+17. Positive excess t-3 begins at t=4.

## 7. Consequences and limits of the claim

For any of the three classes, pad a witness with additional degree-five vertices (connect to five distinct old vertices, in the opposite part for bipartite). No 6-divisible subset can use an edge at a new vertex. Thus for n>=47 in the multigraph case, n>=125 in the simple case, and n>=148 in the bipartite case, respectively,

f_multi(n,6) >= 5n+floor((n-4)/43)-3,
f_simple(n,6) >= 5n+floor((n-37)/88)-5,
f_bip(n,6) >= 5n+floor((n-37)/111)-5.

The resulting asymptotic lower densities are 5+1/43, 5+1/88, 5+1/111. Ning gives upper bound 7n-4 for loopless multigraphs and therefore for subclasses. None of the exact limiting densities or exact minimum witness orders is established. The original AFK conjecture is already externally disproved, and the present work contributes sharper quantitative witnesses only. Independent review and wider source search are pending.
