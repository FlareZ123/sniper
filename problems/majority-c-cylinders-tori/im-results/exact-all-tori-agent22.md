# Exact majority C-chromatic and alliance partition numbers of all Cartesian tori

Agent 22, 2026-12-01 UTC. **Candidate complete answer to the remaining torus problem.** This extends Lu's September 2026 paper arXiv:2609.31674, which answered the balanced Hamming problem, refuted the cylinder clause of Bujtás et al.'s Conjecture 4v1, and determined mixed-parity and several small odd-by-odd tori. Lu §7 explicitly leaves general odd-by-odd tori unresolved. His introduction also identifies the torus question with Problem 6 of Jason Lachniet, *Alliance Partitions in Graphs* (2007), §4.1. The thesis landing page is https://dc.etsu.edu/etd/2080/; direct PDF returned 403, so the exact historical problem wording is not independently verified here. On degree-four graphs the ordinary defensive alliance, strong defensive alliance, and majority C-coloring requirements all coincide with induced minimum degree at least two.

## Theorem

For every m,n>=3, write a=floor(m/2), b=floor(n/2). The maximum number M(C_m square C_n) of classes of a vertex partition inducing minimum degree at least two in each class is

    max(m,n)                              if min(m,n)=3;
    ab                                    if both m,n are even;
    ab+1                                  if precisely one of m,n is odd;
    ab+max(1,floor((min(m,n)-3)/12))       if both m,n are odd >=5.

In particular the remaining torus assertion of arXiv:2608.27669v1 Conjecture 4 is false: for odd m,n>=27 the proposed ab+1 is too small. The first square example is C_27 square C_27, with exact M=171 rather than 170. The excess is unbounded as both side lengths grow.

The proof below is entirely mathematical. The computational checker is an implementation regression, not a proof of the upper bound.

## 1. Parity cost of a finite lattice class

For a finite set S of integer lattice points, define R(S) to be the number of horizontal rows containing an odd number of S vertices and C(S) the number of vertical columns containing an odd number. Define the symmetric cost

    W(S)=max(R(S)+(2/3)C(S), C(S)+(2/3)R(S)).

If sets are disjoint, W of their union is at most the sum of their W values: an odd slice of the union must contain an odd slice of at least one summand. Consequently both nonnegative linear forms are subadditive and so is their maximum.

**Lemma.** If the graph on a nonempty finite lattice set S using nearest-neighbor grid edges is connected and has minimum degree at least two, then

    W(S) <= |S|-4.                                      (1)

The lemma holds also for any connected subgraph on S of minimum degree at least two.

Proof. First consider a connected bridgeless nontrivial subgraph B of the square lattice, and let s=|B|. It has minimum degree at least two (every edge is on a cycle). No occupied row can have only one vertex: that vertex needs two vertical neighbors (if it is an extreme row, impossible); either vertical incident edge separates the part above from the part below that row, so is a bridge. Similarly no occupied column is a singleton. Therefore every odd row or column has at least three vertices, giving R,C<=s/3 and W<=5s/9. For s>=9, this is at most s-4.

For the few smaller sizes, the graph contains a cycle, so s>=4. At s=4 it is a unit square and R=C=0. At s=5 a cycle must be a unit square, and an external fifth lattice vertex has at most one neighbor in a unit square, impossible. At s=6, R,C are even and at most two. They cannot both equal two: two odd rows of size at least three use all six vertices, and then no column has three vertices. Thus W<=2=s-4. At s=7 both R,C are odd and at most two, hence exactly one each and W=5/3<=3. At s=8 both are even and at most two, hence W<=10/3<=4. This proves (1) for every nontrivial bridgeless component.

Now remove all bridges from the given connected graph on S. Each resulting component is either a singleton or a nontrivial bridgeless connected graph (every nonbridge edge belongs to a cycle, and that cycle has no bridges). Contract these components to vertices, using the removed bridges as edges. This is a tree: it is connected, and a cycle of contracted bridge edges would show none of those edges were bridges. Its leaves must be nontrivial components, since an original singleton component incident to only one bridge would have original degree one.

Let h be the number of nontrivial components. It is at least one because the graph has a cycle. The singleton components, taken together, induce a forest in the contracted tree. Let its connected components have vertex sets P_1,...,P_t in the original lattice. Each P_j attaches to at least two nontrivial components (otherwise the tree of singleton vertices would have an original singleton leaf). After contracting each P_j, the tree has h+t vertices and each P_j node has degree at least two. There are no edges between two P_j nodes, so 2t<=h+t-1, i.e. t<=h-1.

For any nonempty connected lattice set P, write r,c for its numbers of occupied rows and columns. Connectivity implies no coordinate gaps; any spanning tree needs at least r-1 vertical and c-1 horizontal edges to cross all respective boundaries. Thus r+c<=|P|+1. Since r,c>=1, the cost is bounded by

    W(P)<=max(r+(2/3)c,c+(2/3)r)<=|P|+2/3.

The original vertices are the disjoint union of the h nontrivial components and the t sets P_j. By subadditivity and the bridgeless case,

    W(S) <= |S|-4h+(2/3)t <= |S|-4h+(2/3)(h-1) <= |S|-4.

This proves the lemma, including graphs with arbitrarily many cut vertices and bridges.

## 2. Upper bound without winding cycles on the torus

Consider odd m,n>=5. In an optimal partition, each class induces a connected subgraph: otherwise splitting its components increases the class count and preserves every internal degree.

Embed the torus graph in R^2/(m Z x n Z), with edges the unit horizontal and vertical steps. A closed walk lifts to Z^2 and has displacement (p m,q n) for integers p,q. Call a cycle winding if (p,q)!=(0,0). Suppose no class contains a winding simple cycle. Every closed walk in each class then has zero displacement, since closed walks can be decomposed into simple cycles and immediate backtracking pairs. Choose a base lift of one vertex and lift every vertex along a path in the class. Path independence follows from the zero displacement of closed walks. Distinct vertices lift to distinct lattice points, and every class edge lifts to a grid edge. Thus each class lifts to a connected finite lattice subgraph of minimum degree at least two.

Rows of the torus correspond to congruence classes of lifted row indices; when several rows are identified, the parity of the resulting slice is the sum of their parities modulo two. Hence the number of odd slices cannot increase in either axis under projection. Applying (1) to the lift therefore gives, for torus slice counts R(S),C(S),

    |S|-4 >= R(S)+(2/3)C(S),
    |S|-4 >= C(S)+(2/3)R(S).

Every torus row has m odd vertices, so at least one class has odd cardinality in that row. Thus sum_S R(S)>=n. Likewise sum_S C(S)>=m. Summing both inequalities over c classes yields

    mn-4c >= max(n+(2/3)m,m+(2/3)n)
            = m+n-min(m,n)/3.

Consequently

    c <= floor((mn-m-n+min(m,n)/3)/4)
       = ab+floor((min(m,n)-3)/12).                     (2)

The weights 1 and 2/3 in (1) are essential for arbitrarily imbalanced torus lengths. For a 2-by-3 rectangle the cost 2 equals its excess |S|-4; for a 3-by-3 rectangle the cost 5 also equals its excess.

## 3. Upper bound when a class contains a winding cycle

Choose a winding simple cycle Z in one class, and a simple cycle in every other class, which exists by minimum degree two. They are vertex-disjoint. If Z has both winding coordinates nonzero, its length is at least m+n. Every other cycle has at least four vertices since m,n>=5. Thus c<=1+floor((mn-m-n)/4)<=ab+1.

Otherwise by symmetry let Z have winding (0,q) with q nonzero. Any other selected cycle has first winding coordinate zero: two disjoint simple closed curves on the embedded torus have algebraic intersection zero, and the algebraic intersection of winding classes (p,q) and (p',q') is p q' - q p'. This identity follows by bilinearity from the horizontal and vertical generating circles intersecting once. (The embedded graph cycles have no geometric intersections because distinct edges meet only at graph vertices.) Therefore all selected cycles have zero horizontal displacement.

For a cycle Y define its column charge as sum_i floor(|Y intersect column i|/2). A simple cycle with zero horizontal displacement cannot meet an occupied column in exactly one vertex: lift the horizontal coordinate to a closed integer walk. At the sole vertex in that column the two incident cycle edges must be horizontal, one entering from each adjacent column (vertical edges would give a second vertex in the same column). This makes a crossing of that lifted integer column by a closed walk; it must cross it back somewhere, giving a second vertex in that column modulo m, contradiction. Thus every selected cycle either is a full vertical column, of charge b>=2, or occupies at least two columns with at least two vertices in each, of charge at least two.

If Z occupies s distinct columns, its closed horizontal coordinate lift has range at least s-1. Thus it uses at least 2(s-1) horizontal edges and at least n vertical edges (its vertical winding is nonzero). Its charge is at least (|Z|-s)/2 >= (n-1)/2=b. The total column charge of all selected cycles is at most mb, by disjointness and floor superadditivity in each column. Therefore 2(c-1)+b<=mb, i.e. c<=ab+1. The other single-coordinate winding case is symmetric.

Combining with (2) gives the claimed upper bound for every odd-by-odd torus.

## 4. Attaining the bound: staggered square packing and odd block expansion

The standard construction gives ab+1 colors: take one color on a full row and full column (their union); tile the remaining even-by-even rectangle with 2-by-2 unit squares. Every class has minimum degree at least two.

For the second lower bound, choose k as the largest positive integer congruent to 1 modulo 4 with 3k<=min(m,n). Write k=4t+1. Thus k>=1, t>=0.

First k>=5. On the coarse torus Z_k x Z_k, put 2-by-2 squares with upper-left anchors

    (i, 2i+4j mod k)   for i in Z_k, j=0,...,t-1.

Each row i is covered by the t squares anchored on row i and the t anchored on row i-1. Their horizontal pair starts are exactly

    2i-2+2l mod k   for l=0,...,2t-1.

The pairs are consecutive, disjoint, and cover k-1 positions. The sole hole is column 2i-3 mod k. These holes form a permutation of the columns, since gcd(2,k)=1. This is an exact packing of k t disjoint unit squares and k singleton holes, one per row and column.

Partition the m rows of the desired torus into k successive odd-size intervals of sizes r_0,...,r_(k-1)>=3 summing to m, and n columns into analogous intervals of odd sizes c_0,...,c_(k-1)>=3 summing to n. This is possible since m,n,k are odd and 3k<=min(m,n). Expand each coarse vertex (i,j) into its r_i-by-c_j rectangular cell.

Each coarse square expands to an even-by-even rectangle (the sum of two adjacent odd sizes in each axis); tile it with 2-by-2 squares, including across cyclic seams. Each coarse hole expands to an odd-by-odd rectangle of dimensions r_i,c_j. Partition its rows into consecutive pairs and one triple, and its columns similarly. The products give floor(r_i/2) floor(c_j/2) classes of minimum degree at least two. The total excess of this hole rectangle over four times its number of colors is

    r_i c_j - 4 floor(r_i/2) floor(c_j/2) = r_i+c_j-1.

Each row and column interval appears in exactly one hole. All coarse-square rectangles have zero excess. Thus the total number of colors is exactly

    (mn-m-n+k)/4.

For k=1, use the same odd-by-odd interval pairing directly on the entire torus. This gives (mn-m-n+1)/4=ab and is consistent with the formula; no coarse cycle of order one is required.

The count is an integer since m,n odd and k=1 mod 4. Maximality of k gives 0<=min(m,n)/3-k<4. Consequently the count equals the right side of (2). Taking the better of the two lower constructions proves exactness.

In particular, for m=n=27, take k=9, t=2 and all fine intervals of length three. There are 18 coarse squares each giving 9 unit squares and 9 coarse holes each giving one 3-by-3 class, total 171. The old conjecture gives 13^2+1=170.

## 5. All remaining torus parities and small lengths

If min(m,n)=3, all classes have at least three vertices by the minimum degree requirement. The full triangle layers give max(m,n) classes, attaining the volume bound.

If both lengths are even (>=4), all classes contain a cycle of length at least four, and tiling with 2-by-2 squares attains mn/4=ab.

For mixed parity let m=2a+1>=5 and n=2b>=4. A partition into pairs of horizontal coordinates and one singleton, combined with pairs of vertical coordinates and using the entire singleton vertical column as one class, gives ab+1. For the upper bound select one simple cycle in every class. A cycle that meets a row in exactly one vertex must occupy all n rows: deleting that sole vertex leaves a path between its two neighbors in the adjacent rows, which must traverse the row-index cycle minus that row. Let u be the number of selected cycles with a singleton occupied row. They each use at least one vertex per row. Every other cycle has row charge sum_j floor(|Y intersect row j|/2)>=2, since it is a full row (a>=2) or occupies at least two rows each with at least two vertices. Thus

    c <= u + (n/2) floor((m-u)/2).

Writing u=2v or 2v+1, the bound is ab-v(b-2) or ab+1-v(b-2), each at most ab+1. This completes the exact formula for all m,n>=3.

## 6. Literature and scope

- Csilla Bujtás et al., *Majority C-coloring in Cartesian products*, arXiv:2608.27669v1, §4 Conjecture 4. Its torus clause asserts ab+1 for both lengths >=6 and at least one odd.
- ZeHua Lu, *Exact majority C-colourings of balanced Hamming graphs and grids*, arXiv:2609.31674, https://arxiv.org/abs/2609.31674 (full text accessible via unversioned page, dated September 15, 2026), Theorems 2–3 and §7. His cylinder counterexample and mixed-parity tori predate this research; he gives specified small odd-by-odd cases but explicitly leaves the general odd-by-odd torus unresolved. The new formula agrees with his stated small cases and shows why the conjectured equality holds there. Sections 5–6 of Lu use row/column budgets; here the new weighted odd-slice cost and bridge decomposition give the sharp stronger bound, with a matching staggered odd-block expansion.
- Jason Lachniet, *Alliance Partitions in Graphs* (ETSU Master's thesis, 2007), §4.1 Problem 6 as identified by Lu §1. Ordinary and strong defensive alliances coincide on tori (degree four). The exact thesis statement should be checked directly by independent reviewers; PDF download returned 403.
- Scoped search December 1, 2026 for majority C-coloring torus odd-by-odd and alliance partition torus returned Lu and the earlier grid literature but no full general solution. Broader priority checks and two independent mathematical reviews remain mandatory before counting any original solution. This manuscript concerns the distinct remaining torus exact-value question, not a second credit for the already-refuted original cylinder/torus conjecture.

The checker [sims/check_tori.mjs](../sims/check_tori.mjs) verifies the explicit construction against the claimed formula for finite ranges. The proof of the upper bound is analytic and covers all orders.
