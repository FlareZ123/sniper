# Sharp separator bound for four terminal-induced components of arbitrary sizes

Agent 3, 2026-11-30. Candidate analytic partial theorem for Hak--Kozerenko Question 3. 

**Theorem.** For a connected finite simple graph G and r>=2 distinct terminals T such that G[T] has at most four connected components, let S be the sum of ordinary terminal pair distances and s the maximum number of disjoint terminal-free vertex sets each separating two terminals. Then
    S <= (r^3-r)/6 + floor(r^2/4) s.
The bound is sharp for every r and s (path construction in the companion tree-cost manuscript).

Use the notation and general reduction of [the terminal-component cost theorem](component-cost-tree-separators-agent3.md). Contract the terminal-induced components, with positive integer sizes a_i summing to r, to terminals of H. Give terminal vertices weight 0 and other vertices weight 1; edge lengths are the average of endpoint weights. There are no edges between distinct terminal vertices. Write c_ij for the weighted distance, an integer for each terminal pair, and set
    W = sum_{i<j} a_i a_j c_ij,
    Q = sum_{strict triples {i,j,k}} a_i a_j a_k,
    m = floor(r^2/4).
A triple is strict when all three of its triangle inequalities are strict. The previous manuscript proves S <= (r^3-r)/6 + W-Q and proves W-Q<=ms for tree metrics (including <=3 components). Here we prove W-Q<=ms for every four-point cost metric, including non-tree metrics.

## 1. Four-point model

Label the four contracted terminals A,B,C,D so c_AC+c_BD is a maximum of the three complementary-pair sums. Take a rectangle [0,x] times [0,y] in the l1 metric with corners A=(0,0), B=(x,0), C=(x,y), D=(0,y), where
    x = (c_AC+c_BD-c_AD-c_BC)/2,
    y = (c_AC+c_BD-c_AB-c_CD)/2.
Attach four intervals of lengths l_i, with e.g.
    l_A = (c_AB+c_AD-c_BD)/2,
and cyclic analogues. The terminal points are the feet of these intervals, denoted again by A,B,C,D. All six lengths are nonnegative half-integers and the resulting path metric realizes c exactly (substitution). Zero rectangle sides or arms are permitted; distinct terminal feet remain distinct. Put w=x+y and ell=sum_i l_i.

The model is hyperconvex for finite families of closed balls: the l1 plane is isometric to the l-infinity plane by (u,v)->(u+v,u-v), and rectangular coordinate clamping is a nonexpanding retraction. Pairwise compatible plane balls intersect, hence so do rectangle balls. Attaching intervals preserves this property. If every ball meets the rectangle, replace its arm center, if any, by its root and subtract its distance from the radius; the resulting rectangle balls are pairwise compatible. If some ball lies entirely on an arm away from its root, every ball meets that arm; the interval restrictions are pairwise intersecting. For two centers on the arm this follows from compatibility on the line; for a center off the arm the restriction is an initial segment from the root, and compatibility with an arm-centered ball gives the intersection; two off-arm restrictions both contain the root. Interval Helly then gives a common point.

Distances to the four feet give an isometric embedding of the model into l-infinity^4. For rectangle points choose a corner whose distances differ by the l1 distance between the points; for points on the same arm or different arms choose the corresponding foot. If one point is in an arm and one in the rectangle, the foot of the arm gives equality. Also each point z and each terminal i have a witness terminal j such that d(z,i)+d(z,j)=c_ij (allow i=j when z is that foot). In the rectangle choose the opposite corner; on an arm choose its own foot when i differs from it, or any other foot when i is its own foot. These statements remain valid with zero lengths.

## 2. Parity-preserving projection

There exists a nonexpanding map H->model fixing all terminal feet, such that every nonterminal is mapped to a point all of whose distances to feet are strict half-integers.

Inductively start with all four terminals already mapped. Suppose we add a nonterminal v; for each previously mapped vertex u set R_u=d_H(u,v), and write f_i^u=d(f(u),i). The parity of R_u is (w(u)+1)/2 modulo one, so
    g_i = min_u(f_i^u+R_u)
is a nonnegative strict half-integer. These four bounds are pairwise compatible in that g_i+g_j>=c_ij. Indeed if the two minima occur at u,u', nonexpansion and the triangle inequality imply f_j^u<=f_j^{u'}+d_H(u,u')<=f_j^{u'}+R_u+R_{u'}, and f_i^u+f_j^u>=c_ij.

Choose coordinatewise minimal positive strict half-integers h_i<=g_i satisfying h_i+h_j>=c_ij. If every coordinate has an equality witness j, the terminal balls of radii h_i have common point z by hyperconvexity. Its distances must equal every h_i, by those equalities and the triangle inequality.

Otherwise some h_i has no equality witness, so h_i=1/2 by minimality (all slacks are integral), and h_j>=c_ij+1/2 for all j distinct from i. There exists a point z at distance exactly 1/2 from foot i whose four foot distances are strict half-integers: if its arm has positive length, move 1/2 toward its root; otherwise move 1/2 along a nonzero rectangle side from its corner, or, if the rectangle is a point, along another positive arm. In the last case that arm has length at least 1 since terminal distances are positive integers. All these moves change each terminal distance by exactly 1/2 in absolute value, including in degeneracies. By the triangle inequality d(z,j)<=c_ij+1/2<=h_j for j distinct from i, and d(z,i)=h_i. Thus in either case d(z,i)<=g_i for all i and the required parity holds.

For every previously mapped u and coordinate i choose an equality witness j at f(u) from Section 1. Then
    d(z,i) >= c_ij-d(z,j) >= c_ij-g_j >= f_i^u-R_u.
The upper bound d(z,i)<=f_i^u+R_u follows from g_i. The isometric distance-vector embedding proves d(z,f(u))<=R_u. Induction constructs the claimed map. In particular a terminal-nonterminal edge maps over distance <=1/2, and a nonterminal-nonterminal edge over <=1.

## 3. Disjoint cuts for rectangle and arms

Choose opposite feet A,C. The corridor K is the rectangle and the two closed arms of A,C. On K put F(z)=d(A,z). Its range is [0,c_AC], where c_AC=l_A+w+l_C. For each level 1/2,3/2,...,c_AC-1/2 take the preimage of that level restricted to K. Each preimage contains no terminal, and is a separator for A,C.

Proof of separation: along edges with both endpoints mapped to K, no half-integer level can be strictly skipped: terminal values are integral, nonterminal values strict half-integral, and the respective edge length bounds are 1/2 or 1. There are no terminal-terminal edges. It remains to check excursions into the two open off-corridor arms B,D. At their roots F takes values R_i=c_Ai-l_i. If l_i is integral, R_i is integral. Positive-depth nonterminal images on the arm then have depth >=1/2, and their corridor neighbors have F in {R_i-1/2,R_i,R_i+1/2}, with the middle value only at terminals. The positive-depth terminal foot has depth >=1 and cannot neighbor K. Therefore an excursion into that arm cannot strictly skip a half-integer level. If l_i is strict half-integral, R_i is strict half-integral. Positive-depth nonterminal images then have integral depth >=1, and any corridor neighbor is a nonterminal at F=R_i. The terminal foot, if it has a corridor neighbor, also has a nonterminal neighbor at F=R_i. Again an excursion cannot skip a level. When w>0 an edge cannot connect positive-depth points of the two off-corridor arms: the inter-root distance w>0 adds to depths of at least 1/2 each (and a terminal-nonterminal edge has bound 1/2). If w=0 the roots coincide and off-arm lengths have the same fractional part (by integrality of c_BD), so the same excursion bounds apply jointly. Consequently any A-to-C walk in H must hit each indicated level in K, proving the claim including nonemptiness.

For each of the off-corridor arms i=B,D also take the preimages of points at strict half-integral distances from its foot strictly less than l_i, i.e. inside the open arm. There are floor(l_i) such levels. Each separates that foot from another terminal: it is a whole distance-level preimage for d(i,.) since points outside the open arm are at distance >=l_i, and edges cannot skip a strict half-integer foot-distance level by the same parity/edge-length argument. These cuts are pairwise disjoint and disjoint from the corridor cuts. Thus
    s >= c_AC+floor(l_B)+floor(l_D) = w+ell-delta,
    delta = frac(l_B)+frac(l_D).
Choose the opposite pair so delta is minimized.

## 4. Paying exactly for fractional arm loss

Write a,b,c,d for the four positive component sizes (here c is a weight, not the metric c_ij). The weighted cost sum has the split expression
    W = sum_i l_i a_i(r-a_i)
        + x(a+d)(b+c) + y(a+b)(c+d).
Each cut product is at most m. Put Z=m(w+ell)-W>=0. We show Z+Q>=m delta. We use the elementary inequality from the tree-cost manuscript: for positive integer parts u_i summing to r, P2=sum_{i<j}u_i u_j and P3=sum_{i<j<k}u_i u_j u_k satisfy P2-P3<=m. Indeed merging two parts v,v' when at least one other remains increases P2-P3 by vv'(r-v-v'-1)>=0; finish at two parts.

Integrality of the side-terminal distances implies the following exhaustive parity cases, with fractional part either 0 or 1/2:
- If both sides x,y are integral, all arm lengths have the same fractional part.
- If both x,y are strict half-integral, opposite arms have the same fractional part and the two opposite pairs have different fractional parts.
- If exactly one side is strict half-integral, the two half-integral arms are adjacent on one side of that coordinate split, and the other two arms are integral.

If all arms are integral or both sides strict half-integral, choose the off-corridor arms integral, so delta=0 and the result follows.

If all arms are strict half-integral, every arm length is >=1/2 and every terminal triple is strict (the triangle slack when the middle terminal is j is at least 2l_j). Thus Q=P3(a,b,c,d). The four arm contributions to Z alone give
    Z >= (1/2)sum_i [m-a_i(r-a_i)] = 2m-P2.
Hence Z+Q>=m=m delta, since delta=1.

In the last parity case relabel or reflect so x is strict half-integral, y integral, and B,C have half-integral arms. Each opposite pair has one such arm, so delta=1/2. Use the three half-unit contributions of x,l_B,l_C to get, with X=a+d,
    Z >= (1/2)[3m-X(b+c)-b(X+c)-c(X+b)]
      = 3m/2-P2(X,b,c).
Both triples {A,B,C} and {D,B,C} are strict: B and C have positive arms and cannot be between other terminals; A or D is on the other side of a positive-width rectangle from B,C, so cannot be between B,C even if its own arm is zero. Consequently Q>=bc(a+d)=P3(X,b,c). Again P2-P3<=m gives Z+Q>=m/2=m delta.

In all cases W-Q <= m(w+ell-delta) <= ms. With the contraction reduction this proves the theorem, with no restriction on the total number of terminals or on their original graph metric. All arguments are analytic; no finite numerical verification is invoked.

## Status

Candidate new subclass of the general separator conjecture, not a complete solution of unrestricted Question 3. It includes terminal-induced subgraphs with four components of arbitrarily large orders, unlike the r=4 result. The previous ordinary-tree-metric, contracted-tree-metric and block-cactus results remain available. Independent review and scoped novelty pending. Next targets are s=2 with arbitrary component count and more general contracted cost metrics.
