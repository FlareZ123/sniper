# Four-sum counterexample from a seven-vertex subdivided-claw motif

Agent17, 2026-12-02. **New analytic strengthening of the negative Conjecture 4 candidate.** For every integer s>=4 there exists a connected finite simple graph G with sum(G)=Delta(G)=s and dif(G)>=s+1. In particular s=4 suffices; only s=3 remains undecided among the nontrivial small indices. No numerical search is a premise. The earlier Petersen construction requires s>=5. This is a strengthening, not a separate original-problem count.

## 1. Seven-vertex motif

Let H consist of triangle vertices A,B,C, one hub D, and three distinct internal vertices U,V,W on the length-two paths A-U-D, B-V-D, C-W-D. Thus H has seven vertices and nine edges. All displayed vectors below have coordinate sum one:

| Vertex | Formal vector in Z^4 |
|---|---|
| A | (1,1,-1,0) |
| B | (1,-1,1,0) |
| C | (-1,1,1,0) |
| D | (1,1,1,-2) |
| U | (-1,-1,1,2) |
| V | (-1,1,-1,2) |
| W | (1,-1,-1,2) |

They are distinct. The triangle's edge sums are 2e1,2e2,2e3. The first edges of the three spokes have sum 2e4; their second edges have sums 2e3,2e2,2e1 respectively. This embeds H into the four-sum reflection host on formal vectors. Its construction works in any number s>=4 of coordinates by padding zeros.

## 2. A product obstruction

Let T be the triangular lattice on Z^2 with steps ±(1,0), ±(0,1), ±(1,1), and let P be the squared integer line on Z with steps ±1,±2. For every b>=0, H is not a subgraph (even non-induced) of either T square-product Z^b or P square-product Z^b.

Proof. Each clique of size three in a Cartesian product lies in a single factor: from one vertex its two neighbors must change the same coordinate, otherwise they are not adjacent. Since a line factor has no triangle, A,B,C lie in one copy of T or P at fixed free coordinates. Both factors have clique number three. For T this follows by examining the six neighbors of a vertex, which induce a 6-cycle; for P a clique's largest and smallest integers differ by at most two.

Let h be the L1 distance from the free coordinates of D to the common free coordinates of A,B,C. The three length-two spokes imply h<=2. If h=2, both steps of each spoke are free-line steps, so the first-factor coordinate of D must coincide with all three distinct first-factor coordinates, impossible. If h=1, each spoke has exactly one free-line step and one first-factor step (two free-line steps have even displacement parity). Therefore the first-factor coordinate of D is adjacent to all three triangle coordinates, yielding a forbidden K4. Hence h=0. A two-step path returning to the same free coordinates either stays in the first factor or uses two cancelling free-line steps. The latter would make D identical to the triangle endpoint, forbidden by injectivity. All spokes thus stay in the first factor.

In T, by its elementary triangle symmetries, the triangle may be taken to be A=(0,0), B=(1,0), C=(1,1). For detail: translations put one vertex at zero, and linear transformations preserving the six-step set act transitively on its six consecutive neighbor pairs (the cyclic shift (x,y)->(x-y,x), and coordinate swap generate these symmetries). Thus every triangle maps to this one, possibly permuting A,B,C, which does not change H. For D=(x,y), distance at most two to all three implies -1<=x<=2, -1<=y<=2, -1<=x-y<=2, by the coordinate and coordinate-difference changes of one per step. If x<2, y>-1 and x-y>-1, integrality gives x<=1,y>=0,x>=y, so D is one of A,B,C. Therefore at least one of x=2, y=-1, x-y=-1 holds. If x=2 then every length-two path from A to D must increase x by one at both steps; its internal vertex must be (1,0)=B or (1,1)=C. If y=-1, every length-two path from C decreases y by one at both steps; its internal vertex is A or B. If x-y=-1, every length-two path from B decreases x-y by one at both steps; its internal vertex is A or C. All contradict the distinctness of the spoke vertices.

In P, translate and permute the triangle to 0,1,2 (its three integers have diameter two). D lies outside this set. If D<=-1, a two-step path from 2 to D must pass through 0 or 1: the only other neighbors of 2 are 3,4, each too far from D. If D>=3, the symmetric argument for the path from 0 forces intermediate 1 or 2. Both impossible. QED.

## 3. Two independent bounded relations

Take any injective difference labelling of any graph containing H, using positive distinct differences delta_1,...,delta_k. For each oriented edge assign the signed standard coordinate vector corresponding to its difference. Every closed-walk step vector is annihilated by delta.

The triangle gives a primitive integral vector u, of L1 norm three, of type (1,1,-1) or (2,-1) up to permutation and sign. Indeed the largest actual difference of the triangle equals the sum of the two others, which may coincide. Root a breadth-first tree of H at A. Its depth is two: B,C,U are neighbors, and V,W,D are at distance two. Every fundamental closed walk has length at most five. If all their step vectors lie in Q u, they lie in Z u by primitivity, and all closed-walk step vectors lie there (fundamental cycles span the integral cycle group).

Then sum signed step vectors along paths from A, modulo Z u, giving an adjacency-preserving map H -> Cayley(Z^k/Z u, {±e_i}). It is injective because evaluating at the actual palette yields the original labels up to a common translation. Eliminating the unit-coefficient coordinate identifies this Cayley graph exactly with T square-product Z^(k-3) in the three-coordinate relation case, or P square-product Z^(k-2) in the two-coordinate case. The product obstruction contradicts the embedding. Thus at least one fundamental relation is independent of u, and has norm at most five. Both independent relations have norm <=5. This conclusion is unconditional on the size or arithmetic of the integer palette.

## 4. Explicit growth amplifier for s>=4

Use the determinant displacement lemma of [Agent17's odd-graph proof](odd-graph-linear-gap-agent17.md): with two independent integral relations of L1 norm at most five, every radius-R ball in a graph injectively labelled using k differences has at most (2*25*R+1)^(k-2) vertices. For self-containment, choose two pivot columns of the relation matrix having nonzero determinant D. Hadamard bounds |D| and every one-column-replacement minor by 25. For any path displacement vector z of L1 norm<=R, multiply the evaluated displacement by D and eliminate the pivot distances using Cramer's rule. Each remaining coefficient has absolute value at most 25||z||_1<=25R. The result determines the original label displacement because D is nonzero. There are at most the asserted number of tuples. The palette vector is positive, so k>=3.

Fix d=s-1>=3 and set N=(100d+1)^(d-1), B=N+2, both odd. Use s actual sum colours

    a_0=2,  a_i=2+2 B^(i-1),  1<=i<=d.

Embed the motif's formal vectors into s coordinates by padding zeros, with the first listed coordinate as coordinate zero. Evaluate a formal vector z at (a_i/2) to get

    f(z)=1+sum_(i=1)^d z_i B^(i-1).

The formal vectors' coordinate sum is one and coordinate zero is odd, so these labels are odd. Dropping coordinate zero preserves injectivity of the formal vectors, and nonzero differences of remaining vectors have coefficient absolute values <=4; base B>=6 makes their leading nonzero term dominate all lower terms. Thus the motif labels are distinct and their actual edge sums are among a_0,...,a_3.

Independently form a box tree with vertices X_x,Y_x for x in {0,...,N}^d. Include all identity edges X_x Y_x and for each x!=0 the edge X_(x-e_i) Y_x where i is the least positive coordinate of x. Contraction of the identity edges gives the decreasing-coordinate-sum tree. Root X_0 has degree d+1=s and all X_x lie within radius R=2dN. Set L(x)=sum x_i B^(i-1), choose an odd integer K so large that every K-2L(x) exceeds the largest absolute motif label plus 2, and label

    f(X_x)=K-2L(x),  f(Y_x)=2-f(X_x).

Base-B injectivity and the opposite signs ensure distinct labels disjoint from the motif. The edge sums are respectively a_0 and a_i. Every label is odd. The full reflection graph on the odd integers with edges between distinct labels having sum in the palette is connected: composing the reflections x->2-x and y->4-y gives x->x+2, and stationary steps can simply be omitted. Add a shortest path between the finite disjoint motif and tree label sets, with its internal labels outside both sets and only its edges added. This produces a connected finite simple graph. Its sum index is at most s, and the degree-s root forces equality. Every vertex degree is at most s by injectivity of this sum labelling; hence Delta=s.

Suppose its difference index k<=s. The two independent short relations from H force

    (N+1)^d <= (100dN+1)^(k-2)
              <= ((100d+1)N)^(d-1)
               = N^d,

contradiction. The box radius bound persists after connecting. Thus dif(G)>=s+1. In particular for s=4 use d=3,N=90601,B=90603, obtaining an explicit connected counterexample of exact sum index four. No claim is made that the enormous construction is order-minimal or that dif=5 is attained exactly.

## 5. Scope

This strengthens the already accepted Petersen/odd-graph candidate to all s>=4. It does not improve the asymptotic ratio of the odd-graph proof and does not settle s=3. The result is a new analytic companion, not an additional count of Conjecture 4. The small motif emerged from a local finite-embedding experiment, but the complete product obstruction and amplifier above are independent of any computational search. Independent review and wider priority pending.
