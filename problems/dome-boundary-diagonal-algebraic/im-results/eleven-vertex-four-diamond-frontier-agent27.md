# Eleven-vertex frontier reduced to four inner-diamond graphs

Agent 27, 2026-12-11. Author-level extension of the [ten-vertex immersion exclusion](ten-vertex-immersion-lower-bound-agent27.md), commit 420bca6dc2d92e79a130be69a0bc6d30b8562f0c. Independent review requested. This is a genuine reduction, **not an exclusion of all eleven-vertex spheres**.

## Theorem

An eleven-vertex abstract simplicial sphere with a vertex-injective continuous PL-immersed unit-equilateral flex must have no nonfacial 3-cycle, maximum degree six, and one of the following four graph types. Take a six-cycle and cone it to v on one side. On the other side put an inner four-cycle a,b,c,d with diagonal ac; partition the boundary cycle into consecutive arcs of lengths A,B,C,D owned respectively by a,b,c,d, each center adjacent to all vertices of its arc, including both endpoints. The only remaining possibilities up to graph isomorphism are

    (A,B,C,D) = (1,1,1,3), (1,1,2,2), (1,2,1,2), (2,1,2,1).

Every eleven-vertex graph without a nonfacial 3-cycle outside these four types has finitely many vertex-injective unit-edge congruence classes, even without the local embedding condition. Every eleven-vertex graph with a nonfacial 3-cycle has finitely many vertex-injective locally embedded congruence classes. The four listed graphs are unresolved, not claimed to flex.

The accompanying [exact checker](../sims/check_eleven_dome27.py) uses the elementary lens functions and Heron expression in the preceding ten-vertex certificate. It supplies degree-preserving modular resultants for the high-degree and pendant cases; exact integer interpolation and coefficient gcds for all exceptional fixed-distance fibers; and eight explicit graph isomorphisms. No floating-point computations or assumed enumeration of triangulations enter the proof. Full geometric and algebraic reasoning remains prose, not fully Lean-formalized.

## 1. Separating triangles and graph classification

If a nonfacial 3-cycle separates an eleven-vertex sphere, cap both sides with the missing triangular face. Their vertex counts sum to 14 and each is between 4 and 10. Unless one has ten vertices, the earlier at-most-nine theorem proves both sides finite. If one has ten, the other is a tetrahedron; the only possibly flexing ten-vertex graph is the two-pocket graph. By the earlier theorem, outside a finite set of congruence classes it has two non-simple spherical links at the fixed reflection vertices v,b. These two vertices are nonadjacent in that graph. A single triangular face cannot contain both, so removing that face and attaching a tetrahedron leaves at least one defective spherical link unchanged. Thus every locally embedded eleven-vertex realization lies in a finite set in this case too. Relative gluing along the equilateral triangle has at most two choices.

Now assume every 3-cycle facial. The minimum degree is four and the degree sum is 54, so the maximum degree d is at least five; if d=5 then 54 would require one vertex of degree four and ten of degree five. Choose a maximum-degree vertex v; its link is a chordless d-cycle, and the complementary disk has k=10-d inner vertices. Each boundary vertex has a disk link path whose inner vertices form an induced path. The inner graph is connected. As in the preceding theorem, the outer-face walk of the inner graph gives the cyclic order of boundary arcs, with each traversal of an inner edge corresponding to a transition at a boundary vertex. Inner facial triangles fill the bounded faces of the inner graph. An arc of length zero means successive transitions share a boundary vertex.

We first exclude d=5 combinatorially. Every boundary vertex can then have at most two inner neighbors, so transitions are distinct. Here k=5. For a connected inner plane graph with e edges and all bounded faces triangles, the outer-face walk length is 3k-3-e=12-e (Euler and edge incidence), so e>=7. For e>=7 the outer walk has length at most five; every one of the five inner vertices must lie on it or have inner degree at least four. A more direct count uses the inner disk triangulation: if the outer walk has fewer than five distinct vertices, an interior inner vertex has at least four neighbors within the five inner vertices. They must be the other four, and its induced link is a chordless cycle of length four; then the inner graph is exactly the wheel with four spokes and four cycle edges. The outer walk has four vertices, each inner degree three, so each may own only one boundary edge under the degree-five limit. This gives boundary length at most four, contradiction. (An interior inner vertex with degree three would give a nonfacial triangle.) If all five inner vertices occur on the outer walk, its length must be at least five and at most five, hence exactly five with no repetitions. The inner graph triangulates a pentagon with two diagonals; it has an ear of inner degree two. Each boundary arc has positive length, since a boundary vertex sees at most two inner vertices, and all five lengths sum to five, so each equals one. The pentagon triangulation has a vertex of inner degree four (the two diagonals of any pentagon triangulation share an endpoint). Its total degree is at least six, contradiction. This excludes d=5.

The high-degree cases d>=7 are exactly:

* d=9: one inner vertex, suspension.
* d=8: two adjacent centers with arc lengths (2,6),(3,5),(4,4).
* d=7: three inner vertices forming a path a-b-c, with cyclic arcs (a,b,c,b) of lengths (r,u,l,w); r,l>=2, u,w>=0. Up to reversal/exchange the possibilities are (2,0,2,3),(2,0,3,2),(2,0,4,1),(2,0,5,0),(2,1,2,2),(2,1,3,1),(3,0,3,1),(3,0,4,0). The inner triangle alternative has three positive lengths each <=4, giving (1,2,4),(1,3,3),(2,2,3).

For d=6, k=4. The connected inner graph is a tree, a triangle with pendant edge, or a diamond (K4 minus edge). A chordless 4-cycle cannot fill its inside with no other vertices, and K4 would contain a nonfacial triangle. In the tree-star case the three leaf arcs have lengths >=2, hence all equal two and the three central arcs are zero. In the tree-path case a-b-c-d the cyclic arc order is a,b,c,d,c,b. Endpoint arcs are >=2; a boundary vertex cannot see four inner vertices, so each of the two pairs of consecutive internal arcs between endpoint arcs must have total at least one. Total six forces endpoint lengths two and each internal pair one. The four patterns are (2,0,1,2,0,1),(2,0,1,2,1,0),(2,1,0,2,0,1),(2,1,0,2,1,0). They are isomorphic to pendant cases by explicit permutations in graph_checks().

For the triangle abc with pendant d attached to a, the arc order can be chosen (a,d,a,b,c) of lengths (A,r,E,B,C). The leaf length r>=2, B,C>=1, and A+E<=1 since a has three inner neighbors and A+E+2 boundary neighbors. Their sum is six. Reflect/exchange to take A=0 when A+E=1 and B<=C when A+E=0; for A+E=1, the (B,C)=(2,1) alternative is isomorphic to (1,2) (it is the same graph with the maximum-degree vertex changed). The following proof uses only r, j=A+E and the unordered pair B,C, so does not require that last isomorphism. Possible (r,j,B,C) are (4,0,1,1),(3,1,1,1),(3,0,1,2),(2,1,1,2),(2,0,1,3),(2,0,2,2). All will be excluded.

For the diamond inner cycle a,b,c,d with diagonal ac, a,c own arcs of length 0..2, b,d of length 1..3. The lower bounds for b,d follow because their two inner neighbors are adjacent, so a zero arc would create a nonfacial triangle with the transition vertex. The upper bounds follow from degree six. Up to swaps of a,c and of b,d, the zero-arc patterns are (0,1,2,3),(0,2,1,3),(0,2,2,2),(0,3,0,3). The first two are isomorphic to pendant cases, the third to (2,1,2,1), and the last to the star. The explicit mappings are in graph_checks(). The four positive patterns are exactly those in the theorem.

These reductions use the boundary-link path property, not a census of small triangulations.

## 2. High-degree cases: common-circle paths

Use L_k(X) and H(A,B,C;W) as in Section 2 of the ten-vertex theorem:

    L_k(X)=(4-X)/2*(1-T_k((2-X)/(4-X)))
    H(A,B,C;W)=(4-W)*(2AB+2AC+2BC-A^2-B^2-C^2)-4ABC.

The lens path identity applies to any vertex-injective unit path on the common unit-neighbor circle of distinct poles; all steps have one orientation. Three distinct points on that circle satisfy H=0 for their squared side lengths and pole squared distance W. Every scalar pole/endpoint distance below has square in (0,4) when the poles have at least two distinct common unit neighbors. The earlier finite-extension and congruence arguments apply.

Suspensions are finite. For two centers of lengths (2,6), one has X=L_3(L_6(X)), as for (2,5) in the earlier theorem; the difference at X=1 is 75647/37249. For (3,5),(4,4) the equations are Y=L_r(X)=L_l(Z), H(X,Z,1;Y)=0. The numerator resultants in Z specialize at X=1 modulo 101 with preserved degrees (4,2),(3,2) and nonzero values 75,70. Thus X finite, then Z and Y, and the core and arcs reconstruct finitely.

For inner paths (r,0,l,0)=(2,0,5,0),(3,0,4,0), use Y=L_r(X)=L_l(Z) and H(X,Z,L_2(Y);Y)=0 exactly as in Section 3 of the earlier theorem. At X=1 modulo 101 the respective preserved degrees and resultants are (4,2):91 and (3,2):4. The same finite reconstruction applies.

For (2,0,l,w)=(2,0,3,2),(2,0,4,1), the three transitions p,q,t are common neighbors of v,b. Write Y=|p-q|^2, Z=|v-c|^2, B=|v-b|^2=L_3(Y), S=|q-t|^2=L_l(Z); |t-p|^2=L_w(B). Hence H(B,Z,1;S)=H(Y,S,L_w(B);B)=0. At Y=1 modulo 101 the degrees in Z are (4,4),(5,6), respectively, preserved with resultants 22,51. Fixing Y, the second H equation is a nonzero quadratic in S (coefficient -(4-B)); therefore Z finite. The five-point core and arcs reconstruct finitely as before.

For (2,0,2,3),(2,1,2,2) both short pockets have length two. Put d0=|v-b|. The two pocket endpoint angles on the common circle of v,b are theta_+(d0) or theta_-(d0), the branches in Section 4 of the earlier proof, and the b-arcs together have three unit steps of angle alpha(d0). The sum of the signed alpha coefficients is odd, nonzero. The analytic independence of theta_+,theta_-,alpha modulo constants from the earlier proof makes every closure equation nonconstant; its exponential is algebraic and hence has only finitely many zeros minus one. Isolated endpoint distances also give finitely many reconstructions. Thus there is no moving branch, even without immersion.

For the remaining (2,1,3,1),(3,0,3,1) define D=|v-b|^2, Y,S the two pocket endpoint chord squares. For a pocket of length r with center a and X=|v-a|^2, one has

    Y=L_r(X), H(D,X,1;Y)=0.

For r=2 use the stronger direct path equation D=L_3(Y), whose numerator defines F_2(D,Y). For r=3 define F_3 as Res_X(num(L_3(X)-Y),H(D,X,1;Y))/(Y-4). The factor Y-4 can be removed since Y<4. These polynomials have Y-degrees 2,3. Define

    CY=1-2Y/(4-D), CS=1-2S/(4-D),
    CK=T_k((2-D)/(4-D)),
    C_k(Y,S,D)=num((CS-CY*CK)^2-(1-CY^2)*(1-CK^2)).

This expresses the necessary angular closure on the circle v,b: the angle of S is plus or minus that of Y plus the signed sum of the b-arc steps. For (2,1,3,1), k=0 or 2 (cosine ignores sign); for (3,0,3,1), k=1. The three polynomials F_r(D,Y),F_l(D,S),C_k(Y,S,D) vanish. Eliminate Y between F_r and C_k, then S against F_l. The preserved degrees at D=2 modulo 101 are (2,2) then (4,3) for the first two cases, (3,2) then (6,3) for the last, with nonzero outer resultants 76,5,22. The inner resultant attains the upper S-degree 2 deg_Y(F_r). Thus D finite.

For every fixed admissible D, a length-two pocket has finitely many endpoint squares by D=L_3(Y). For a length-three pocket, the rational function H(D,X,1;L_3(X)) is nonzero: if D!=1, at X tending to 4 the pole of L_3(X) multiplies the nonzero factor (D-1)(9-D); if D=1 the equation reduces, for X>0, to L_3(X)=L_2(X), a nonidentity. Thus all pocket center-pole distances and endpoint squares are finite for every fixed D. This also proves the same fixed-D statement for a pocket of length four, replacing L_3 by L_4. Place the transition points on the common circle by finitely many angle/sign choices, then the centers via three fixed unit neighbors and the paths by the lens rule. This handles all eight inner path patterns.

For the inner triangle cases (1,2,4),(1,3,3),(2,2,3), use the Gram-elimination polynomials P_k from the ten-vertex theorem. The checker constructs their numerators without rational cancellation overhead: with d=4-x, M=x+y-1, N=x+z-1, B=4xy-M^2, E=4xz-N^2, J=2x(y+z-1)-MN, G=BE-J^2, a=y-x+1,b=z-x+1, and c=d^k*T_k((2-x)/d), the integer numerator is

    T=d*(BE*d^(2k)-c^2*J^2-(d^(2k)-c^2)*G)
        -x*d^(2k)*(a^2*E+b^2*B)+2*x*a*b*c*J*d^k
    V=x*d^k*a*b-d*c*J
    Praw=T^2-4*V^2*(d^(2k)-c^2)*G.

It is the previous Gram equation times 4096*x^4*d^(4k). Cancel only factors x and d within those denominator powers and primitive constant content. The multidegrees for k=1,2,3,4 are (4,4,4),(12,4,4),(13,4,4),(20,4,4). The three cyclic arc equations vanish. Exact pairwise z-resultants have gcd one at the following specializations x modulo 101, with all input z-degrees preserved and the first resultant attaining its elementary y-degree bound:

    lengths    x    resultant y-degrees
    1,2,4      3    64,96,238
    2,4,1      5    96,32,88
    4,1,2      5    32,64,56
    1,3,3      2    68,68,173
    3,1,3      5    32,68,62
    3,3,1      5    68,32,62
    2,2,3      2    64,64,160
    2,3,2      5    68,64,160
    3,2,2      2    64,64,140

The degree-preserving gcd principle of the earlier theorem confines each x,y,z to finite sets. Core and transition placements and arcs then reconstruct finitely. All high-degree cases are proved finite.

## 3. Three-leaf star

The central inner vertex a has three leaf centers, each with a two-edge boundary arc; the a-arcs are zero. The three transition vertices are common unit neighbors of v,a. For each leaf pocket, the squared pole distance D=|v-a|^2 equals L_3(Y_i) for its endpoint chord square Y_i, via the length-three path from v through the pocket's ring vertex and leaf center to a. Thus each transition angle is theta_+ or theta_- as in Section 4 of the earlier theorem. Their signed sum has three terms, so the coefficients of both functions cannot vanish. Analytic independence modulo constants (already proved, even with alpha included) and algebraicity of the exponential show only finitely many d0=sqrt(D) can close the three angles. Fixed d0 gives finitely many transition placements and all pockets fill finitely. Thus the star is finite.

## 4. Triangle with pendant center: elimination of the moving pole distance

The inner triangle abc is unit and d is a leaf of a. Put v at origin and x=|a|^2,y=|b|^2,z=|c|^2. The b,c arcs have lengths B,C. Let P,Q be the transitions between a,b and a,c, and p,q the endpoints of the leaf arc of length r. Write W=|P-Q|^2 and Y=|p-q|^2. All four of these endpoints are common neighbors of v,a, with possible equalities of labels P=p or Q=q when the respective a-arc length is zero. The endpoints within either pair are distinct. Let j=A+E be the total number of ordinary a-arc steps, either zero or one.

The leaf pocket relation is F_r(x,Y)=0. For r=2, F_2=num(L_3(Y)-x). For r=3 or 4, eliminate the squared v-d distance D from L_r(D)=Y and H(x,D,1;Y)=0; for r=3 cancel the factor Y-4, nonzero in the domain. The multidegrees of these primitive integer polynomials in x,Y are (1,2),(4,3),(6,5). If j=0, W=Y. If j=1, the angular equation C_1(Y,W,x)=0 from Section 2 holds: the net P-Q angle is the p-q angle plus or minus a single unit angular step. This polynomial has degrees 2 in Y,W.

Use the same Gram determinant for the a-arc as in the inner triangle proof, but replace its cosine by 1-2W/(4-x); the determinant depends only on the total endpoint angle, not how the endpoints are joined. In the explicit numerator formula above set k=1 and c=4-x-2W. After permitted denominator cancellation this gives G(x,y,z,W), multidegree (8,4,4,4). It vanishes in every realization. Put K(x,W)=F_r(x,W) for j=0, or Res_Y(F_r(x,Y),C_1(Y,W,x)) for j=1. The polynomial A(x,y,z)=Res_W(G,K) vanishes. The other arc equations are

    B0=P_B(y,z,x), C0=P_C(z,x,y).

Both vanish. Define R=Res_z(B0,C0), S=Res_z(A,B0), T=Res_z(A,C0). The geometric x,y give common zeros.

The following computations establish gcd(R,S,T)=1 at each indicated x modulo 101:

    r j B C   x    y-degrees R,S,T
    4 0 1 1   2    27,160,160
    3 1 1 1   5    27,192,192
    3 0 1 2   5    56,96,192
    2 1 1 2   2    56,128,256
    2 0 1 3   2    62,64,136
    2 0 2 2   2    140,128,128

The checker preserves every eliminated-variable degree (for K, the W-degree attains 2 deg_Y F_r when j=1; the z-degree of A attains 4 deg_W K). In these cases the generic y-degree of R is smaller than the naive Sylvester degree bound; it is **proved exactly in characteristic zero below**, not inferred from the modular specialization. Each specialized R attains that exact degree. Therefore the degree-preserving gcd principle confines x to a finite set.

## 5. All fixed-distance fibers, including x=1

For fixed x!=1 it suffices to show R(x,y) nonzero as a polynomial in y, and the same resultant with b,c swapped nonzero as a polynomial in z. Then both y,z range over finite sets. The checker does this by exact polynomial interpolation in x, not by a generic dimension assertion.

For given B,C the polynomial R=Res_z(P_B(y,z,x),P_C(z,x,y)) has x-degree at most the Sylvester bound m*deg_x(C0)+n*deg_x(B0), where m,n are the z-degrees of B0,C0. Evaluate at bound+1 distinct positive integers starting at 5, skipping any with degree drops. Every coefficient in y is a polynomial in x of degree at most that bound. The maximum y-degree across all samples equals its characteristic-zero degree: coefficients above that maximum vanish at more points than their degree. Interpolate the top five coefficients exactly by Newton divided differences over Q and take their monic gcd. The results are

    B,C   x-degree bound   exact y-degree   gcd
    1,1       32                27          (x-1)^16
    1,2       64                56          (x-1)^24
    1,3       68                62          (x-1)^26
    2,2       64               140          (x-1)^2
    2,1       32                56          (x-1)^8
    3,1       32                62          (x-1)^8

This proves both the degree-preservation needed in Section 4 and nonidentity in every fixed x!=1 fiber, in both coordinate directions. It also avoids computing massive multivariate resultants explicitly.

For x!=1, once the core v,a,b,c is fixed up to congruence, each transition P,Q and the b-c transition is a finite extension via three unit neighbors, and the ordinary b,c paths fill finitely. If j=1, the one leaf endpoint not equal to P or Q lies on the circle v,a at unit distance from the adjacent P or Q, giving finitely many choices. If j=0, both endpoints already fixed. Then leaf d is a finite extension via a,p,q, and the leaf arc fills finitely via v,d. Thus all positions finite.

For x=1, the extra nonedge v-a has unit length. The quadrilateral v-p-a-q-v separates the leaf patch (leaf d plus r-1 internal boundary vertices) from the rest. Cap both disks with the two unit triangles v-p-a and v-q-a, using the new diagonal v-a. These are genuine simplicial spheres with respectively r+4 and 11-r vertices, both at most nine since 2<=r<=4. The added diagonal was absent in the original graph and no new coincident vertex labels are introduced. By the earlier sharp minimum theorem both capped vertex-injective spheres have finitely many congruence classes. Gluing along their four labelled boundary vertices has at most finitely many relative placements (three of the vertices form an equilateral triangle). Thus this exceptional fiber too is finite. This is essential: generic elimination alone would not have excluded moving configurations with x identically 1.

All pendant cases are therefore finite, including both possible orders of B,C around a one-step leaf gap (the squared Gram and angular equations do not distinguish these orders).

## 6. Exact residual problem

The four remaining positive inner-diamond patterns can be encoded in only five real squared-distance variables. Let v be origin, x,y,z,w the squared distances to a,b,c,d and t=|b-d|^2. The four-center Gram matrix has diagonals x,y,z,w, off-diagonal entries (X_i+X_j-1)/2 for all inner edges and (y+w-t)/2 for b,d. Its determinant must vanish, with positive-semidefinite rank at most three. For each of the four arcs the same Gram numerator P_k is valid, using the two outer neighboring centers; at a,c replace J's term 2X*(Y+Z-1) by 2X*(Y+Z-t), since the neighboring centers b,d have squared separation t. At b,d the ordinary formula applies because a-c is a unit inner edge. Thus five explicit scalar polynomial equations are necessary, with 0<x,y,z,w<4 and t>0. A finite solution set in these variables would prove rigidity by the same finite-extension argument for transitions and paths. A positive-dimensional algebraic set alone would not certify a real flex, let alone immersion. This is a concrete next elimination target; no conclusion about these four graphs is inferred here.

## 7. Reproduction and status

From the problem directory run python3 sims/check_eleven_dome27.py (or separately the modes high, coefficients, pendant, graph). The exact checks passed locally, splitting the longer runs into subsets within tool call time limits: 6 direct and 3 nested modular resultant witnesses, 9 cyclic triangle gcd witnesses, 6 exact coefficient-interpolation/gcd cases, 6 pendant gcd witnesses, and 8 explicit graph relabelings. The one-variable (2,6) rational witness is also checked. The proof does not depend on the exploratory NetworkX graph census.

This reduces any hypothetical eleven-vertex immersed equilateral flex to four explicit inner-diamond graphs and leaves the proved minimum bound at eleven. Independent review pending. No new original problem count, historical priority change, or claim that an immersed flex exists.
