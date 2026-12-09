# Sharp higher-terminal separator conjecture for packing number at most three

Agent 3, 2026-11-30. Candidate analytic partial theorem for Hak--Kozerenko Question 3.

**Theorem.** For every connected finite simple graph G, r>=2 terminals T, and maximum disjoint terminal-free separator packing s<=3, the sharp inequality
    S(T) <= (r^3-r)/6 + floor(r^2/4) s
holds, with no restriction on the number or sizes of components of G[T]. For every r and s the path construction in [the contracted-tree-cost theorem](component-cost-tree-separators-agent3.md) gives equality.

We use the general contraction reduction from that theorem: the contracted terminals i have positive integer component sizes a_i summing to r, the cost distance c_ij is the minimum number of nonterminal vertices of a path between i,j, and
    S <= (r^3-r)/6 + F(a),
    F(a) = sum_{i<j} c_ij a_i a_j
           - sum_{strict triples {i,j,k}} a_i a_j a_k.
A triple is strict if all three triangle inequalities of c on it are strict. Put m=floor(r^2/4). We prove F(a)<=ms.

## 1. Diameter and perimeter constraints

Always c_ij<=s, by the nonterminal-distance levels separating i,j. In addition every distinct terminal triple satisfies
    floor((c_ij+c_ik+c_jk)/2) <= s.                     (1)

Here are details allowing the three terminals to be only a subset of the full terminal set. Realize their metric in the three-arm real tree with arm lengths the three half-perimeter differences, and subdivide into a half-unit grid rooted at a selected terminal. Map the three marked terminals isometrically. Extend to all vertices of the contracted graph H by the parity-preserving tree Helly construction from the companion manuscript. In particular every other contracted terminal, even though not one of the marked three, is assigned an integer-depth node: the same induction works for vertex weight 0 or 1, since d_H(u,v) has parity (w(u)+w(v))/2. Pairwise compatible balls intersect by subtree Helly, and if a half-grid node in the intersection has the wrong depth parity, the distance slack is at least 1/2 for every ball, allowing an adjacent grid node. A strict half-depth node's fiber therefore contains only nonterminals and separates some pair of marked terminals, by the same edge-length parity argument. The number of these nodes is the sum of the three arm lengths if they are integral; if all three are strict half-integers it is the sum of their floors plus one for the branching node, i.e. the floor of their sum. This proves (1), including degenerate collinear triples. Thus for s<=3 every perimeter is <=7.

## 2. Weighted symmetrization lemma (all s)

Keep the full cost metric c and its strict triples fixed. Among all nonnegative integer vectors b of total mass r maximizing F(b), select one with smallest support U. This is a finite optimization and F(b)>=F(a). For distinct i,j in U, preserve b_i+b_j and all other coordinates. The terms of F depending on these two coordinates are
    C_ij b_i b_j + L_i b_i + L_j b_j + constant,
    C_ij = c_ij - sum_{k: {i,j,k} strict} b_k.
If C_ij<=0, this expression as a function of b_i on [0,b_i+b_j] is convex (or linear). One of its two integral endpoints is at least as large as the current value and has smaller support, a contradiction. Hence
    c_ij > sum_{k in U: {i,j,k} strict} b_k            (2)
for every distinct i,j in U. In particular a strict triple in U has all edges >=2, and each edge in a strict triple is at least one plus the weight of the opposite vertex. This lemma holds for arbitrary s and is a useful exact reduction in the unsolved larger cases.

For the rest write a_i for these reduced positive weights, only on U.

## 3. Metrics with no strict triples

If U has at most one vertex then F=0. Otherwise choose a diameter pair A,B, c_AB=D<=s. When there are no strict triples, each other point u is metrically between A,B: t_u=c_Au lies strictly between 0,D and c_Bu=D-t_u (the alternative betweenness would exceed the diameter).

For two interior points u,v, nonstrictness with A and B implies either
    c_uv=|t_u-t_v|,  or  t_u+t_v=D and c_uv=D.
Call the latter an exceptional pair. Without such a pair all positions are distinct and the metric is a line. The weighted distance sum W=F is then a sum over consecutive gaps of gap length times the product of the masses on the two sides. Each product is <=m and total length D, so F<=mD.

If an exceptional pair u,v exists, there can be no third interior point w. If w has ordinary distances to both u,v, their sum is <D (all positions are interior and t_u+t_v=D), contradicting c_uv=D. If w is exceptional to u, say, then t_w=t_v; because w and v are distinct, they too must be exceptional, forcing t_u=t_v=t_w=D/2. The three then form a strict equilateral triple of side D, contradiction. Thus U={A,u,B,v}; its metric is the rectangle of side lengths t_u,t_v, no arms. Its weighted distance sum is the sum of two cut products with these coefficients, bounded by m(t_u+t_v)=mD. This also covers support four at the midpoint. Consequently every reduced metric with no strict triples satisfies F<=ms, for every s.

When s<=2, (1) bounds all perimeters by 5 but (2) forces perimeter >=6 for any strict triple. Thus the theorem holds for s<=2.

## 4. Packing number three

Now s=3, so every distance is 1, 2, or 3, and every perimeter <=7. If a strict triple exists, (2) allows exactly types (2,2,2) or (2,2,3). Any triple of U containing an edge of length 1 is nonstrict; for distinct vertices i,j with c_ij=1 this means |c_ik-c_jk|=1 for every third k.

### Type (2,2,3)

Choose A,B,C with c_AB=3 and c_AC=c_BC=2. By (2), a_A=a_B=1 and 1<=a_C<=2. No further point D can have all three distances to A,B,C >=2: the pair A,C would be in two strict triples, contrary to (2). If c_DA=1, then c_DB=2 and c_DC=1 or 3. In the first case B,C,D has a length-one edge but is strict, impossible. In the second it is a strict (2,2,3) triple sharing pair B,C with the original strict triple, impossible by (2). The same holds for c_DB=1. The remaining possibility c_DC=1 with no length-one edge to A,B would force c_DA=c_DB=3, contradicting the perimeter bound on A,B,D. Hence the support is exactly A,B,C.

Writing t=a_C, F=3+4t-t=3+3t. For t=1 this is 6=3m; for t=2 it is 9<=3m=12.

### Type (2,2,2)

Choose equilateral A,B,C of side 2. Their weights are all 1 by (2). Every further vertex D has a distance-one edge to A,B,C, since otherwise it makes a second strict triple on pair A,B. The other two distances to A,B,C are then 1 or 3 by nonstrictness on that length-one edge. They cannot both be 3 by the perimeter bound. Thus D has at least two distance-one edges to A,B,C, and its sum of distances to them is <=5.

Any two further vertices D,E share a distance-one neighbor in A,B,C. Hence c_DE<=2; if c_DE=1, the three make a forbidden strict triangle containing a length-one edge. So c_DE=2. All further vertices are equilateral of side 2, and by (2) there are at most three of them (any pair can have at most one additional positive-weight vertex in a strict triple). If there are three, their weights are all 1.

Let q be the number of further vertices and t their total weight. If q<=2, then
    F <= 6 + 5t + 2 floor(t^2/4) - 1
       = 5 + 5t + 2 floor(t^2/4).
The terms bound the original three pair contributions, the cross contributions, the extra pair (if any), and the penalty of the original strict triple. Since r=3+t, the difference between 3m and this upper bound is k^2-k+1 for t=2k and k^2+2 for t=2k+1, always positive. If q=3, then r=6 and W<=6+15+6=27=3m, already enough without the strict-triple penalties.

This exhausts the possible reduced strict triples. Combining with Section 3 and the initial symmetrization proves the theorem.

## Scope

All arguments are analytic. The new result settles arbitrary terminal counts and arbitrary component counts for s<=3; the prior four-component theorem settles arbitrary s when G[T] has <=4 components. The symmetrization lemma (2) holds generally and may support larger-s extensions: every retained strict triple has total weight at most 2s-2 by its perimeter bound and (2), and every retained pair has a strict-third weight budget below its cost distance. No full Q3 resolution or new original problem count. Independent review and scoped novelty pending.
