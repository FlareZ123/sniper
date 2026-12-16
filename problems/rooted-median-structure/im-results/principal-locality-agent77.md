# Unbounded locality failure inside one principal interval; sharp small common-upper extremal orders

Agent 77, 2026-12-08. New analytic companion to [local cube intervals](three-median-rigidity-agent77.md) and [sharp first-failure order](sharp-root-locality-agent77.md). The comparable-interval theorem cannot be extended to arbitrary rank: even a root with local uniqueness to arbitrarily large radius, in a K2,3-free graph of downward degree at most two with a greatest vertex, need not be a medico. Such graphs need not even be subgraphs of any hypercube. Independent review and scoped priority pending; no additional original-solution count.

## 1. Explicit family with a greatest vertex and no cube embedding at all

For each integer k>=1 define the following graph. The row-coordinate rectangle is 0<=i,j<=k. Let X be its two axes, i*j=0.

- O(i,j), B(i,j) for (i,j) in X, each fiber with the path edges along the axes.
- A(i,j) for every (i,j) in the rectangle, with ordinary grid edges.
- O(i,j) adjacent to A(i,j) and B(i,j) on the axes.
- P_j for 0<=j<=k, with consecutive path edges, each P_j adjacent to A(k,j), and P_0 adjacent to B(k,0).
- Q_i for 0<=i<=k, with consecutive path edges, each Q_i adjacent to A(i,k), and Q_0 adjacent to B(0,k).
- T adjacent to P_k and Q_k, and no other edges.

The root is o=O(0,0). Vertex heights are
    h(O(i,j))=i+j,
    h(A(i,j))=h(B(i,j))=i+j+1,
    h(P_j)=k+j+2, h(Q_i)=k+i+2,
    h(T)=2k+3.
Every displayed edge changes height by one; each vertex has a monotone path from o of the displayed length, so these are the actual graph distances from o. Every vertex also has an increasing path to T: for A use the rectangle to A(k,k), then P_k or Q_k; for B follow its own axis to its cap; for O first go to A. Thus the entire graph is I(o,T), a single principal comparable interval.

Its order is (k+1)^2+2(2k+1)+2(k+1)+1=k^2+8k+6. Every vertex has at most two lower neighbors.

## 2. Exact local median radius

The common-lower calculation can be done without assuming median existence. Here and below "lower" includes the vertex itself and means reachable by increasing root-height paths.

The ancestors of O are its initial axis segment. The ancestors of B on either axis are the O and B segments along that axis. The ancestors of A(i,j) are the A subrectangle [0,i] x [0,j] and the O portions of both axes up to these coordinates (no B). The ancestors of P_j are its P prefix, the A rectangle [0,k] x [0,j], the full B segment along the first axis (including B(0,0)), and the two corresponding O segments. The Q ancestors are symmetric. T has all vertices as ancestors. These descriptions follow directly by descending along the listed edges; no other edges exist.

For pairs not involving P,Q,T, there is a unique maximum-height common lower. In the same fiber it is the coordinatewise minimum (for B/O on opposite axes, the corresponding origin); for O versus another fiber it is the appropriate O point; for A(i,j) versus a B point on an axis it is the corresponding O coordinatewise minimum along that axis. For P_j versus an A point the maximal lower is the A coordinatewise minimum, for P_j versus O it is the appropriate O point, and for P_j versus B on its own first axis it is that B point. For P_j versus B(0,v) on the opposite axis with v>=1, the only potentially maximal common lowers are B(0,0), of height one, and O(0,min(j,v)), of height min(j,v). There are exactly two maximal-height lowers iff min(j,v)=1, and otherwise only one. The Q calculation is symmetric. Two P vertices or two Q vertices are comparable, and T is comparable with all. For P_j,Q_i the only potentially maximal lowers are A(i,j), of height i+j+1, and B(0,0), of height one; these tie iff i=j=0.

We next show P2(o) directly, so the global valley-existence theorem applies. For every vertex with two predecessors, those predecessors have a common lower one level further down:
- B on an axis: O at the preceding axis point.
- A interior: A at the two-coordinate predecessor; A on an axis: O at the preceding axis point.
- P_0: O(k,0); P_j, j>0: A(k,j-1); Q symmetrically.
- T: A(k,k).

No two equal-height vertices have two distinct common lower neighbors. By the ancestor calculation, the only pairs with more than one maximum-height lower are P_j versus opposite B with min(j,v)=1, their symmetric Q cases, and P_0,Q_0. The P/B heights are unequal (h(P_j)>h(B(0,v)) for v<=k), while P_0,Q_0 have height k+2 and their multiple maximal lowers are at height one, not height k+1. Therefore every equal-height pair with a common lower neighbor has exactly one such neighbor, and the two-predecessor check proves the same for every equal-height pair with a common upper neighbor. P1 holds by height changes; pairs at distance two of different heights are comparable, and equal-height pairs have the unique common lower just proved. Thus P2 holds.

The peak-lowering valley argument in the sharp locality manuscript now gives for every pair u,v
    d(u,v)=h(u)+h(v)-2*max{h(w): w<=u,v},
and its rooted medians are exactly those common lowers attaining the maximum. Hence the above ancestor table completely determines all failures:
- (P_j, B(0,v)) with j,v>=1 and min(j,v)=1, distance k+j+v+1;
- the symmetric (Q_i,B(u,0)) cases;
- (P_0,Q_0), distance 2k+2.

Every such pair has exactly two rooted medians. There are 4k-1 failing unordered pairs. The first failing distance is k+3 (the cap-pair distance ties this only when k=1). Thus for any prescribed R>=3 choose k=R-2 to get P_R but not P_(R+1), in a single principal interval of rank 2R-1.

K2,3-freeness follows from the same local conditions: equal-height vertices have at most one common lower and at most one common upper (two common uppers would themselves share two lower neighbors), and vertices at height difference two have at most two common neighbors because the upper vertex has at most two predecessors. Other height differences cannot share a neighbor.

## 3. No injective graph homomorphism to a hypercube, even without metric preservation

In any injective graph homomorphism into a hypercube, each edge flips a coordinate, and opposite edges in every four-cycle flip the same coordinate (a four-cycle on four distinct cube vertices necessarily uses two distinct coordinates alternately). In the O/B axis ladders, all O--B edges flip the same coordinate b, as propagated by the squares from the shared origin along both axes. The square at (k,0) through O(k,0), B(k,0), P_0, A(k,0) forces P_0--A(k,0) to flip b. The squares along the P path and adjacent A grid boundary then force every P_j--A(k,j) edge to flip b. Similarly all Q_i--A(i,k) edges flip b. But P_k and Q_k are distinct neighbors of A(k,k), both flipping b, which is impossible in a hypercube. Thus not only is the graph not a partial cube: it is not even isomorphic to a non-induced subgraph of a cube. This conclusion needs no assumption of root-distance preservation by the putative embedding.

## 4. General common-upper lower bound

Let G satisfy P_(t-1)(o), and x,y a first failing pair at distance t>=3 with r>=2 medians of height l, p+q=t as usual. Suppose x,y have some common upper in the rooted order. Choose one v of minimum height H. Then H>=t+l, by the path from x via v to y:
    t <= 2H-h(x)-h(y) = 2H-2l-t.
Choose increasing paths from x,y to v. They have no common vertex before v, by minimality of H, and no vertex strictly above x on its path can be below y (else x<=y, impossible for a failing pair). Thus the paths add at least
    (H-h(x))+(H-h(y))-1 = 2H-2l-t-1 >= t-1
new vertices to all the lower-geodesic, off-arm and root-chain counts of the earlier sharp theorems.

In particular in the unrestricted class n >= (r+2)(t-1)+2; in the K2,3-free class n >= (r+binomial(r,2)+1)(t-1)+r, using the strengthened simultaneous-spine theorem. For r=3 the exact lower bound on the counted lower part gives n>=8(t-1)+2. These bounds apply in every graph with a greatest rooted-order vertex, not merely when v is that greatest vertex. The height constraint also gives H>=t+r-1 in the K2,3-free case.

## 5. Sharp first-failure orders for two medians and a common upper

For r=2 in a K2,3-free graph with a common upper for the failing pair, Section 4 gives n>=4t-2. At t=3 this is exactly 10; at every t>=4 the stronger n>=4t-1 holds. At t=4 this is sharp, attained by the k=1 graph above (15 vertices, three bad pairs at distance four). At t=3 the rooted equality graph is unique, described below. No exact common-upper minimum is claimed for t>=5.

Suppose equality n=4t-2. The lower part must itself attain the sharp r=2 lower count 3t-1, so by that equality proof it is the two-cap three-column ladder, rooted at a central-column vertex. More explicitly the counted lower part comprises the two geodesics via distinct medians, their p-1 and q-1 off-arm spines, and the root; no other vertices below either endpoint are available, because every additional vertex counted above is strictly above one endpoint and outside both lower ideals. The equality proof for the lower ladder only uses the edges among these counted vertices; its forced adjacency remains valid here. In particular l=1. The upper paths to a minimum-height common upper v must have H=t+1, lengths q and p, and their t-1 new vertices exhaust the rest of G. Write the upper paths as X_0=x,...,X_q=v and Y_0=y,...,Y_p=v.

If p,q>=2, the two distinct predecessors X_(q-1),Y_(p-1) of v must have a common lower w at height H-2=t-1. It cannot be one of the new upper-path vertices: that vertex is above x or y, so the opposite upper-path predecessor would be an earlier common upper. It cannot equal x or y for the same reason. But all proper ancestors of x or y in the lower ladder have height at most max(p,q)<=t-2. Contradiction.

Thus one side has length one; without loss p=1,q=t-1. Root is the center at the x end of the lower ladder. Set k=t-2. The lower ladder has center C_j at height j, and two side vertices A_j,B_j at height j+1 for j=0,...,k, with edges along the three columns, center-to-side in each row, and x adjacent to A_0,B_0 and y adjacent to A_k,B_k. The upper path from y is just y--v. The upper path from x is X_0=x,X_1,...,X_k,v with h(X_j)=j+2.

The predecessors y,X_k of v need a unique common lower at height k+1, which must be A_k or B_k (the only lower neighbors of y; an upper-chain vertex adjacent below y would make x<=y). Choose notation so it is A_k. Descend using P2: if X_j is adjacent to a lower-ladder vertex w_j of height j+1, then X_(j-1),w_j share upper X_j and have a common lower w_(j-1) at height j. It cannot be a new upper-chain vertex, since it is below w_j<=y yet above x. This gives a monotone lower-ladder chain w_0,...,w_k with w_k=A_k and w_0 a predecessor of x, hence A_0 or B_0. The only possible such monotone path is the A-column (B_0 is not below A_k). Consequently X_j is adjacent to A_j for every j.

If t>=4, then P3 holds. We claim X_j must also be adjacent to B_j for every j. This holds for j=0. At a first j>=1 with the edge missing, X_j and B_j have height difference one, are nonadjacent, and have length-three paths through both B_(j-1) and C_j:
    X_j -- X_(j-1) -- B_(j-1) -- B_j,
    X_j -- A_j -- C_j -- B_j.
Both lower vertices B_(j-1),C_j have height j and are distinct rooted medians of this distance-three pair, contradiction. Thus all the edges are forced. But X_k and y would then have two common lower neighbors A_k,B_k, contradicting P2. This excludes n=4t-2 for every t>=4.

At t=3, k=1, the equality upper path is x--X_1--v, y--v. The single common lower of X_1,y is A_1 or B_1; choose A_1 by symmetry. Thus X_1 has exactly the predecessors x,A_1; it cannot also have B_1. Every edge is now determined by levels and the lower ladder, giving 10 vertices:
    level 0: o;
    level 1: a,b,d;
    level 2: x=ab, A=ad, B=bd, each adjacent to its indicated two atoms;
    level 3: y adjacent A,B; u adjacent x,A;
    level 4: v adjacent y,u.
The root is adjacent to a,b,d. Equal-height pairs sharing any neighbor have exactly one common lower: at level one the root, level two their shared atom, level three the vertex A. Thus P2 holds, and max downward degree two implies K2,3-free as in Section 2. The pair x,y is nonadjacent at distance three (two length-three valley paths through a,b) and has exactly these two rooted medians. All vertices lie below v. This realizes and uniquely classifies the t=3 equality case, up to swapping the two core atoms and the failing endpoints.

## Scope and reproducibility

The family and common-upper bounds are analytic; [exact BFS checker](../sims/check_principal_locality77.py) validates k=1..8, all rooted median intersections, K2,3-freeness, maximum downward degree, greatest vertex, and all failure distances/multiplicities; it also checks the 10-vertex t=3 example. The exact common-upper minima for t=3,4 are 10,15. For t>=5 the family gives upper bound t^2+2t-9, while the linear lower bound is 4t-1; closing this gap remains open. The local downward cube interval theorem for rank <=R is unaffected: this counterexample has greater rank than R and specifically refutes a global extension. No independent review or original-problem count change is asserted.


**Improved upper bound and tight height theorem:** see [tight-principal-locality-agent77.md](tight-principal-locality-agent77.md). The cyclic triangle yields order binom(t+2,2), and this is the exact minimum when a common upper has height t+l with l=1; unique K2,3-free equality. Larger common-upper height remains open for t>=5.


**Further strengthening:** the linked tight-principal theorem now excludes the need for K2,3-freeness in equality rigidity and gives exact common-upper minima 10,15,21 at t=3,4,5, all unique, with n>=4t+3e-1 for t>=4 and least upper excess e. Remaining t>=6.
