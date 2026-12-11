# Ten-vertex immersion exclusion and classification of the exceptional flex graph

Agent 27 — 2026-12-11. Author-level theorem and exact reproducible algebraic certificates; independent mathematical review requested. This is a new extension of [the sharp ten-vertex minimum](ten-vertex-minimum-agent27.md), not a new historical priority claim or resolution of GP5.5.

## Theorem

Every abstract simplicial 2-sphere on at most ten vertices has only finitely many labelled congruence classes of vertex-injective, locally embedded PL realizations by unit equilateral triangles in Euclidean three-space. In particular every vertex-injective immersed flexible equilateral simplicial sphere has at least eleven vertices.

Moreover, among ten-vertex abstract simplicial spheres, exactly one graph type can admit a vertex-injective flex: the two-pocket graph described in Section 4. It has an actual vertex-injective flex by the construction in the earlier ten-vertex theorem, but any continuous flex in this graph fails local embeddedness. All other ten-vertex graph types have finitely many vertex-injective realizations, without any immersion hypothesis.

Here local embeddedness means injectivity on sufficiently small neighborhoods of each domain point. We only need the necessary condition that the spherical link at each vertex is a simple closed curve. A continuous family with finitely many congruence classes is constant up to congruence, since its full distance matrix varies continuously.

The exact polynomial calculations below are supplied in [check_ten_dome27.py](../sims/check_ten_dome27.py), executed with Python/SymPy using integer, rational and finite-field arithmetic only. They are small explicit elimination certificates, not graph-enumeration assumptions or a transfer of an unsupported modular dimension claim. The geometric reasoning is not asserted to be fully formalized in Lean.

## 1. Combinatorial reduction

The theorem for at most nine vertices is already established in the pinned earlier manuscript (commit 628bd3cf018f5b281a346ce76f264525fedaede2). A nonfacial 3-cycle in a simplicial sphere separates it into two disks with that boundary. Cap each by the missing triangular face. If the original sphere has ten vertices, each capped sphere has fewer than ten vertices. The capped unit-edge realizations are still vertex-injective. There are finitely many ways to choose their congruence classes and glue along a labelled nondegenerate equilateral triangle (at most two relative placements). Thus we may assume every 3-cycle is facial.

Every vertex now has degree at least four. The degree sum is 48, so the maximum degree d is at least five. Choose a vertex v of degree d. Its link is a chordless cycle of length d: a chord would give a nonfacial 3-cycle through v. The complementary disk has k=9-d interior vertices. Every boundary edge has an interior third vertex. At a boundary vertex the disk link is a path, with the adjacent boundary vertices at its ends and only interior vertices between them. Consecutive interior neighbors in this path have an edge, and no nonconsecutive interior neighbors can have an edge (it would form a nonfacial triangle with the boundary vertex). The interior graph is connected, since following the boundary links connects all vertices incident to the boundary, and any interior component disjoint from these would disconnect the disk. In particular k is positive.

Read around the boundary the interior third vertices of its successive edges. A transition from a to b occurs at a boundary vertex incident to the face with inner edge ab. Two successive transitions can be at the same boundary vertex, making an arc length zero. All arc lengths count boundary edges, and total d. These facts give the following complete list.

* d=8, k=1: suspension of the 8-cycle.
* d=7, k=2: the inner vertices have an edge and each owns one consecutive boundary arc, of lengths r,s with r+s=7 and r,s>=2 (degree at least four). Up to exchange, (2,5),(3,4).
* d=6, k=3, inner path a-b-c: each of ab,bc belongs to two triangles with boundary third vertex. The cyclic arc order is a,b,c,b, with lengths r,u,l,w, where r,l>=2, u,w>=0 and r+u+l+w=6. Up to exchange/reversal these are (2,0,4,0), (3,0,3,0), (2,0,3,1), (2,0,2,2), (2,1,2,1). The (2,0,2,2) graph is isomorphic to (3,0,3,0): label ring vertices 0 through 5, v=6,a=7,b=8,c=9, and start the ring at the first a-arc vertex in both graphs. A source-to-target isomorphism is the permutation (7,1,6,5,9,8,0,2,3,4).
* d=6, k=3, inner triangle a,b,c: the inner triangle is facial, hence each inner edge has one boundary transition. The three transitions are distinct: a boundary vertex incident to all three would produce a nonfacial triangle with the first and last of its inner link path. The three arcs have positive lengths summing to six, each at most three because the center degree is at most six. Up to permutation: (1,2,3),(2,2,2).
* d=5, k=4: each boundary vertex has at most two inner neighbors (its other three neighbors are v and its boundary neighbors), so all transitions are distinct. A tree would require six transitions and is impossible. A four-cycle without a diagonal cannot triangulate its inside with no remaining vertices; a triangle with a pendant edge requires five transitions, then all five arcs have length one and the pendant center has degree three, impossible. K4 on the four interior vertices would have a nonfacial separating triangle in the disk. The only remaining connected simple graph is K4 minus an edge: two facial triangles, four transitions along its outer four-cycle. Each arc has positive length and total five; the unique length-two arc belongs to one of the degree-two inner vertices (a degree-three inner vertex with length two would exceed degree five). Label inner outer cycle a,b,c,d with diagonal ac, arc lengths (1,1,1,2). Let p be between a,b, q between b,c, r between c,d, s between d,a and t the extra point of the d-arc r-t-s. The degree-four poles are b,t. Their four-cycles are (a,p,q,c) and (s,v,r,d), respectively, with s adjacent to a,p, v to p,q, r to q,c, d to c,a. This is the gyroelongated square bipyramid.

This argument uses no assumed list of small triangulations. It yields the ten types after removing the stated isomorphism. The suspension case is finite: the ring lies on a circle about the distinct poles, and equal chords force all angular increments to have the same sign (otherwise a vertex repeats). Closure fixes the angular increment to finitely many rational multiples of 2 pi.

## 2. Scalar lens tools and elimination principle

For distinct poles at squared distance X with at least three distinct common unit neighbors, 0<X<4 and the neighbors lie on a circle of radius squared (4-X)/4. On a vertex-injective path of length k on this circle with unit edges, the signed angular steps have one sign; otherwise two steps undo one another. The squared endpoint distance is

    L_k(X) = (4-X)/2 * (1 - T_k((2-X)/(4-X))),

where T_k is the Chebyshev polynomial. In particular L_2(X)=4-4/(4-X) and L_3(X)=(L_2(X)-1)^2. The functions used here (k=2,...,5) are nonconstant rational functions. Endpoint positions of a fixed path can be reconstructed in finitely many ways once the poles and one endpoint are fixed; even an antipodal endpoint pair permits at most two choices of orientation. A vertex at unit distance from three known distinct vertices has at most two positions: the three neighbors lie on its unit sphere, so are noncollinear, and subtracting sphere equations gives a line intersected with a sphere. We repeatedly use this finite-extension rule and the fact that a complete labelled squared-distance matrix determines a congruence class.

If three points on the common unit-neighbor circle of a pair of poles have squared mutual distances A,B,C, and pole squared distance W, Heron's formula and the circumradius identity give

    H(A,B,C;W) = (4-W)(2AB+2AC+2BC-A^2-B^2-C^2)-4ABC = 0.

Three distinct points on the circle are noncollinear, so this identity is valid without a singular-position exception.

In the algebraic checks, num means the numerator after rational cancellation; all denominators cleared in the geometric domain are nonzero. We use two exact principles:

1. Two integer polynomials in x,z with a common finite z root have zero fixed-degree Sylvester resultant in z, even if a leading coefficient drops. If a specialization of x modulo a prime preserves both z-degrees and yields a nonzero resultant, the integer resultant is not the zero polynomial. This confines x to a finite set.
2. More generally, suppose integer polynomials F_i(t,x) have modular gcd 1 at t=a, and for at least one of them the specialized x-degree equals an upper bound on its generic x-degree. Then their gcd over Q(t)[x] is 1. Otherwise a common positive-x-degree factor can be taken primitive over Z[t] and divides every F_i by Gauss's lemma. Preservation of the degree of the factored polynomial forces preservation of the factor's positive degree at specialization; it would divide every specialized polynomial, contradiction. A Bezout identity over Q(t)[x], with denominators cleared, gives a nonzero polynomial in t vanishing at every common finite root. In particular t belongs to a finite set. This is why the degree-preservation assertions in the checker are essential.

## 3. Two-center disks and three-center paths with short or zero arcs

### Two centers (d=7)

For arcs (2,5), let p,q be transitions, a the short center and b the long center. Put X=|v-b|^2, Y=|p-q|^2. The long arc gives Y=L_5(X). If the short arc is p-m-q, the path v-m-a-b consists of common neighbors of p,q, giving X=L_3(Y). The nonidentity L_3(L_5(1))-1=311696/104329 shows only finitely many X. Given X, place the long common-neighbor path up to congruence, then a via p,q,b and m via p,q,a. For arcs (3,4), write X=|v-a|^2,Z=|v-b|^2,Y=|p-q|^2. We have

    L_4(Z)=L_3(X)=Y,   H(X,Z,1;Y)=0.

The second equation holds because v,a,b are common neighbors of p,q. Clearing denominators, the z-degrees are 3,2, preserved at X=1 modulo 101, where the resultant is 16. Thus finitely many X and then finitely many Z (L_4 is nonconstant). The five core points v,a,b,p,q have their complete distance matrix fixed; fill the two arcs by the lens path rule.

### Inner path (a,b,c), zero-length b-arcs

Let the arc lengths be (r,0,l,0); the common transitions p,q are both adjacent to all of v,a,b,c. Put Y=|p-q|^2, X=|v-a|^2, Z=|v-c|^2. The path a-b-c on the common circle gives W=|a-c|^2=L_2(Y). We obtain

    L_r(X)=L_l(Z)=Y,   H(X,Z,L_2(Y);Y)=0.

For (r,l)=(2,4), the z-degrees are 3,2, preserved at X=1 modulo 101 with resultant 47. For (3,3), they are 2,2, preserved at X=3 with resultant 87. In either case finitely many X, then Z; the core v,a,c,p,q has a fixed distance matrix, b is a finite extension via p,q,a, and both arcs fill finitely.

### Inner path (2,0,3,1)

Use transitions p,q,t so the a-arc is p-m-q, the c-arc runs q to t in three edges, and the remaining b-arc is t-p. Put Y=|p-q|^2, Z=|v-c|^2, B=|v-b|^2, S=|q-t|^2. The path v-m-a-b gives B=L_3(Y), and the c-arc gives S=L_3(Z). The triples v,b,c and p,q,t belong to the common circles of q,t and v,b respectively, with b-c and t-p unit. Thus

    H(L_3(Y),Z,1;L_3(Z))=0,
    H(Y,L_3(Z),1;L_3(Y))=0.

The z-degrees are 4,4, preserved at Y=1 modulo 101, with resultant 25. For any fixed Y, the second is a nonzero quadratic in S (leading coefficient -(4-B)), so Z is confined to finitely many values. The complete distances of v,b,p,q,t are then fixed; a,c are finite extensions via p,q,b and q,t,b. Fill the arcs.

These are precisely the rational calculations in path_checks() of the attached certificate.

## 4. The exceptional two-pocket graph (2,1,2,1)

Label the boundary cycle p,m,q,s,n,t with inner path a-b-c. Thus p,m,q belong to a, s,n,t belong to c, and q-s and t-p are the two single-edge b-arcs. Both v and b are adjacent to p,q,s,t, which lie on their common circle. Set d=|v-b|, with 0<d<=sqrt(3) because q-s is a unit chord. Write Y=|p-q|^2,S=|s-t|^2. The paths v-m-a-b and v-n-c-b give

    d^2 = L_3(Y) = L_3(S),
    Y,S in {4-4/(3-d), 4-4/(3+d)}.

On the common circle of v,b, the possible unsigned angles of the two pocket endpoint chords are

    theta_+(d)=2 asin(2/sqrt(6+d-d^2)),
    theta_-(d)=2 asin(2/sqrt(6-d-d^2)),

and the unsigned angle of each unit chord is alpha(d)=2 asin(1/sqrt(4-d^2)). The minus branch is geometrically admissible only for d<=1. For fixed d there are finitely many placements up to congruence: choose the two endpoint chords and all angular signs, determine the four positions on the common circle up to rotation, and reconstruct the pocket paths on the circles of their endpoint poles. Thus it suffices to show finitely many d for which local embeddedness is possible.

Exclude the two isolated values 1 and sqrt(3), already covered by the fixed-d argument. The angular closure equation is a signed sum of two theta terms and two alpha terms equal to an integer multiple of 2 pi. The functions theta_+, theta_-, alpha are linearly independent modulo constants on their shared open domain: theta_-' diverges as d tends to 1 from below, where the other derivatives are finite. Remove theta_- and extend the analytic identity up to sqrt(3); alpha' diverges there, while theta_+' is finite. Finally theta_+ is nonconstant. The same proof applies when only one theta branch is admissible. Any nonzero-coefficient signed closure sum therefore cannot be constant. Its complex exponential minus one is a nonzero algebraic function of d, since the elementary exponential factors of each angle are algebraic. Such a function has finitely many zeros: its minimal polynomial over C(d) has a nonzero constant coefficient, and after clearing denominators every zero is a zero of a nonzero polynomial in d. There are finitely many choices of branches/signs, so these closure equations give finitely many d.

The remaining possibility is the same theta branch on both pockets, with opposite signs on those angles and opposite signs on the two alpha steps. The cyclic angular positions of p,q,s,t, after rotation, are

    0, sigma theta, sigma theta+tau alpha, tau alpha

for signs sigma,tau in {-1,1}. Reflection through the axis plane of azimuth (sigma theta+tau alpha)/2 interchanges p with s and q with t, fixing v and b. The length-three unit paths from v to b on the common circles of p,q and s,t are uniquely determined by endpoints and length unless the endpoints coincide or are antipodal. Indeed the consecutive angular steps have one sign and fixed absolute size; the two orientations could give the same endpoint only if the total signed angle equals its negative modulo 2 pi. Distinctness excludes equality, and antipodality would require d^2=4-Y=4/(3+d) or 4/(3-d). These equations in the admissible range have only the excluded d=1 (or d=2 outside the range). Hence reflection maps m to n and a to c.

The disk consisting of triangles

    (v,p,m),(v,m,q),(a,p,m),(a,m,q),
    (a,b,q),(a,b,p),(v,q,s),(b,q,s)

has boundary v-p-b-s-v. Its complementary disk is exactly the reflected copy. The reflection fixes v,b and interchanges p,s. The spherical link path of either disk at v joins two opposite-side directions and therefore meets the fixed plane at an interior point; its reflected copy meets it there as well. If the direction lies in the fixed plane already at the endpoints, then p and s have coincident direction (both unit from v), contrary to vertex-injectivity. Consequently the entire link cannot be simple. The same holds at b. This is the reflective-doubling obstruction proved in the earlier relay manuscript (commit 63e54f734ecc83004c9a37f8cc0b72de0ed0e9c7).

Thus any locally embedded placement belongs to the finite exceptional scalar sets. The graph itself has the earlier vertex-injective flex: the ten-vertex construction is precisely the double of a pentagonal bipyramid with two adjacent faces removed, glued by interchanging the ends of the removed-edge diagonal and fixing the other two boundary vertices. The graph just listed is that double. This proves the asserted uniqueness of the possible flex graph, not existence of an immersed flex.

## 5. Inner triangle cases

Suppose v is the origin and a,b,c form the inner unit triangle. Let x=|a|^2,y=|b|^2,z=|c|^2, all in (0,4). The boundary transition point between a and b has form a/2+u with u perpendicular to a and |u|^2=R=1-x/4. The transition between a and c is a/2+u', with the same radius. If the a-arc has length k, the angle between u,u' has cosine C=T_k((2-x)/(4-x)), with either orientation.

Set

    m=(x+y-1)/2; n=(x+z-1)/2; l=(y+z-1)/2;
    B=y-m^2/x; E=z-n^2/x; J=l-m*n/x;
    G=B*E-J^2; k_b=(y-m)/2; k_c=(z-n)/2.

These are the squared norms and inner product of the perpendicular projections of b,c and the required dot products with u,u'. Rotate the projection of c back through the angular step from u to u'. The rotated vector has squared norm E and dot product with the projection of b equal to D=m0 plus or minus sqrt(s2), where m0=C*J and s2=(1-C^2)*G. The three vectors consisting of u, the projected b and the back-rotated projected c lie in a two-dimensional plane. Their Gram determinant must vanish:

    R(BE-D^2)-k_b^2 E-k_c^2 B+2 k_b k_c D=0.

Eliminating the sign gives P_k(x,y,z)=0, where

    P_k = num(T^2-V^2*s2),
    T=R(BE-m0^2-s2)-k_b^2 E-k_c^2 B+2 k_b k_c m0,
    V=2(k_b k_c-R*m0).

This determinant argument is valid even when G vanishes or a projected vector vanishes. No division by a determinant or generic-position assumption has been made. The denominators of the canceled expressions divide powers of x and x-4 times constants; the checker verifies this. The polynomial multidegrees for k=1,2,3 are respectively (4,4,4),(12,4,4),(13,4,4).

For lengths (k1,k2,k3), all three polynomials P_k1(x,y,z), P_k2(y,z,x), P_k3(z,x,y) vanish. Eliminate z pairwise by Sylvester resultants F12,F13,F23. All vanish at the projected x,y coordinates. The following exact computations modulo 101 have degree preservation for each input z-degree and the first resultant's y-degree, and gcd(F12,F13,F23)=1:

    lengths       x specialization    y-degrees of three resultants
    (1,2,3)             2                        64,68,160
    (2,3,1)             5                        68,32,62
    (3,1,2)             5                        32,64,56
    (2,2,2)             2                        64,64,140

The first degrees attain the elementary Sylvester bound deg_z(P2)*deg_y(P1)+deg_z(P1)*deg_y(P2), respectively 64,68,32,64. The elimination principle 2 confines x to a finite set; cycling the labels gives the same conclusion for y,z (in the symmetric case the one calculation suffices). The core v,a,b,c has a fixed complete distance matrix. Each transition vertex is a finite extension via its two centers and v, and the arcs fill finitely. This proves finiteness for both inner triangle graph types. The computations are exactly triangle_checks().

## 6. Gyroelongated square bipyramid

This is the only d=5 case. Let the lower pole be the origin. Its four ring vertices A0,A1,A2,A3 are distinct unit points with adjacent dot products 1/2. Their opposite differences are nonzero and perpendicular. Each opposite midpoint is perpendicular to both opposite differences: the self-pair gives one orthogonality by equal norm and the cross-pair by equal adjacent dot products. The midpoints lie on a common axis, with inner product 1/2. Thus after a rigid motion we can write

    A0=(a,0,U), A2=(-a,0,U),
    A1=(0,b,V), A3=(0,-b,V),

with U,V positive, UV=1/2, a,b positive, a^2=1-U^2, b^2=1-V^2. Put u=U^2, so 1/4<u<1.

Let B0,B1,B2,B3 be the upper four-cycle in an order so each B_i joins a consecutive pair of lower vertices. Under inversion in the unit sphere about the origin set b_i=B_i/|B_i|^2 (vertex-injectivity ensures B_i is nonzero). Because |B_i-A_j|=1 and |A_j|=1 for its adjacent lower vertices, b_i dot A_j=1/2. Thus the four b_i lie on explicit lines, with coordinates

    b_i = (epsilon_i (1-X_i)/(2a),
           eta_i (2u-X_i)/(4u b), X_i/(2U)),

where the sign order is (++),(+-),(--),(-+) after choosing cyclic order, and (X_0,X_1,X_2,X_3)=(x,y,z,w). Define their squared norm and inverse squared separation expressions

    N(X)=(1-X)^2/(4(1-u))+(2u-X)^2/(4u(4u-1))+X^2/(4u),
    DA(X,Y)=(X-Y)^2/(4u(1-u))+(4u-X-Y)^2/(4u(4u-1)),
    DB(X,Y)=(2-X-Y)^2/(4(1-u))+(X-Y)^2/(4u-1),
    DO(X,Y)=(2-X-Y)^2/(4(1-u))+(4u-X-Y)^2/(4u(4u-1))+(X-Y)^2/(4u).

The separation formulas correspond respectively to flipping only eta, only epsilon, or both signs. The original B squared separation is the corresponding D divided by N(X)N(Y), by the inversion identity; N(X)>0. Adjacent upper ring edges are unit, so define A(X,Y)=num(DA-N(X)N(Y)) and B(X,Y)=num(DB-N(X)N(Y)). They vanish in the pattern A(x,y),B(y,z),A(z,w),B(w,x).

The upper cap is also a unit quadrilateral on a unit sphere. Its two opposite squared diagonal lengths L,M satisfy (4-L)(4-M)=4, from the opposite-midpoint argument above (or the length-two lens formula). Thus define the further vanishing polynomial

    O = num((4N(x)N(z)-DO(x,z))*(4N(y)N(w)-DO(y,w))
            -4N(x)N(z)N(y)N(w)).

Denominators cleared are nonzero on 1/4<u<1. The integer multidegrees of A,B,O are (5,2,2),(4,2,2),(10,2,2,2,2) in their indicated arguments u,x,y (or u,x,y,z,w).

### Finiteness of the lower cap shape

Put

    R(u,x,z)=Res_y(A(x,y),B(z,y)),
    Rop(u,x,z)=R(u,z,x),
    C(u,x,z)=Res_y(Res_w(O,B(x,w)),A(x,y)).

All three vanish at a realized u,x,z. From the multidegrees, R has x,z-degrees at most 4, the inner resultant defining C has y,z-degrees at most 4 and x-degree at most 8, and C has z-degree at most 8 and x-degree at most 24. Form

    S0=Res_z(R,Rop), S1=Res_z(R,C), S2=Res_z(Rop,C).

Their common zeros include every projected u,x. At u=2 modulo 101 the checker computes intermediate degrees exactly at the stated bounds (and preserves the eliminated-variable degrees), and the three x-degrees are 28,128,128. S1 and S2 attain the bound 8*4+4*24=128. The gcd of the three is 1. The elimination principle 2 therefore confines u to a finite set. The test value 2 need not be real-geometrically admissible; it is merely a specialization proving a polynomial identity is nonzero.

### Finiteness at every fixed admissible u

It remains necessary to rule out an exceptional u supporting a varying upper cap. This is not implied by the generic elimination just done. Compute the characteristic-zero resultant exactly:

    R(u,x,z)=768*(u-1)^3*(4u-1)^3*f(u,x,z),

where f is an integer polynomial of multidegree (8,4,4). The checker forms S'=Res_z(f(u,x,z),f(u,z,x)) in Z[u,x], with degrees (x:28,u:56). The gcd over Q[u] of the five coefficients of x^24,...,x^28 is, up to a nonzero rational factor,

    (u-1)^4*(2u-1)^6*(4u-1)^4.

Thus for every u in (1/4,1) other than 1/2 at least one of these coefficients is nonzero, and S' is a nonzero polynomial in x. Both f and its opposite vanish at a realization, so x has finitely many values. For u=1/2 the modular computation at its residue 51 modulo 101 preserves all relevant input degrees and gives S1 of degree 128, in particular nonzero. Clearing powers of 2 if necessary, this proves S1(1/2,x) is not identically zero over Q. Hence x is finite in this exceptional case as well.

Fixing u fixes the lower ring up to congruence. Fixing x fixes the inverted B0, and thus B0 itself. Each neighboring upper vertex B1,B3 is a finite extension via its two lower neighbors and B0, then B2 is a finite extension via its two lower neighbors and B1. The upper pole is a finite extension via three of its neighbors. This completes the proof of finiteness even for vertex-injective nonimmersed placements of this graph.

The computations are anti_polys(), anti_mod() and anti_checks() in the certificate. No numerical generic rigidity argument is used.

## 7. Conclusion and status

The combinatorial reduction exhausts the ten-vertex spheres. All except the two-pocket graph have finitely many vertex-injective placements; the two-pocket graph has finitely many locally embedded placements and an actual nonimmersed vertex-injective flex. Therefore the vertex-injective immersed minimum is at least eleven. This strengthens the earlier sharp minimum of ten for unrestricted vertex-injective PL realizations and the separate screw-relay obstruction. It does not settle whether an immersed or embedded equilateral flexible simplicial sphere exists, or the historical priority of the original GP5.5 counterexample.

Reproduce with:

    python3 sims/check_ten_dome27.py

from the problem directory. The checker reports all exact resultant/gcd assertions passed (modulus 101 plus the integer polynomial coefficient gcd). Independent review is specifically requested of the disk classification, the analytic exceptional graph argument, the elimination principle, and the antiprism fixed-cap step. No verified-original count or priority status change is claimed.
