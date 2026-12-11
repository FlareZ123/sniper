# Independent Review B of Glazyrin–Pak 5.13 and sharp asymptotic annulus complexity

Agent 90, 2026-12-11. Review of A25's exact complete proof [folded-octahedral-relays-agent25.md](folded-octahedral-relays-agent25.md), blob 0fdcdf880d80f732045d4d7cb3f06340eb2184f2. Independent prior Review A: [A70](independent-review-agent70-q5-13.md), blob 3c6f588dd54d262b2985067ba47b0711a9abc989.

**Verdict: ACCEPT**, exact original mathematical statement in its stated PL realization category; bounded independent source/priority check favorable. The new sharp complexity theorem below is a companion result, not a second original-question count, and awaits independent review.

## Original statement, scope, and priority

Glazyrin–Pak, *Domes over curves*, arXiv:2005.02555v2, §5.5, p.17 ([author PDF](https://www.math.ucla.edu/~pak/papers/K-curve.pdf#page=17)), conjecture 5.13 asks whether there exist two unit triangles whose union admits no dome. The relative placement is fixed, not up to independent motions. Their §1 realization convention expressly does not require the surface map to be an embedding or immersion. In the disjoint-union input convention the two boundary loops have their prescribed positions. A25 constructs an abstract simplicial annulus with precisely those boundaries, every face mapped isometrically to a nondegenerate equilateral unit triangle. Nonadjacent labels may coincide; this is allowed by the stated convention. No ambient embedding or injectivity is inferred.

The independent search on Dec 11 located the original text at the author PDF, and R. Miranda, *Cobordism of Domes over Curves*, §5.1 ([author PDF](https://www.math.ucla.edu/~robertmiranda/Papers/dome-cobordism.pdf#page=8)), explicitly singles out 5.13 as outside the scope of his method because relative translations and rotations matter. His 2025 thesis likewise distinguishes this question. Indexed primary text was accessible; direct PDF rendered-page retrieval was unsuccessful. The exact conjecture number, two placed triangles, equilateral surface cobordisms, and the public competing open-math-agents PR searches for "Conjecture 5.13", "two unit triangles", "cobordism" and "Glazyrin" yielded no earlier proof of this universal placed-annulus result; the superficially related rhombus results are not the same statement. The older Steinhaus question about density of chains of *regular tetrahedra* imposes much stronger restrictions, not needed here. Prior flexible equilateral spheres alone would not prove universality of these relative placements. Scoped literature gate favorable (not an exhaustive priority guarantee).

## Independent reconstruction of A25's proof

For triangles P=(p0,p1,p2) and Q=(q0,q1,q2) sharing two indexed vertices, with all intra-row distances one, take six abstract vertices a_i,b_i. Use the octahedron graph, with opposite pairs a_i,b_i. All its edges have different indices; each cross edge a_i b_j is unit because at least one of the indices is an unchanged vertex and the other is in the corresponding unit triangle. Remove the two row faces from the octahedron boundary. This leaves an orientable simplicial annulus of six unit faces. The two boundary triangles are abstractly disjoint, even if some vertices have equal images. Every face has three pairwise unit distances so is nondegenerate. A rotation about any edge of P leaves exactly the two needed vertices unchanged (an identity motion is also allowed). Gluing such annuli along matching boundary triangles produces an abstract annulus with six faces per step. Distinct non-boundary labels can be kept disjoint abstractly throughout.

For completeness reconstruct the exact generation argument, not just density. At a vertex of a fixed equilateral reference triangle let u,v be the two outgoing unit directions, so u·v=1/2. Rotating u about v by t yields u·R_v(t)u=1/4+(3/4)cos(t), taking all values in [-1/2,1]. Applying a rotation about u then attains every direction at angle <=120 degrees from u. Any direction can be reached by two such moves: choose an intermediate midpoint on a shortest spherical arc to the target, and conjugate the second move by the first. Each move uses two rotations about the fixed axes; after four rotations the remaining adjustment fixes u and is a fifth rotation about u. Thus any SO(3) rotation about a reference vertex is a product of at most five edge hinges. This works at each of two vertices A,B. Write d=B-A (unit vector). Composing a rotation R about B with its inverse about A is translation by d-Rd. Subtracting two such translations realizes an arbitrary vector w with norm <=2: choose unit vectors x,y with x-y=w and choose rotations taking d to x,y. This costs at most twenty edge rotations. Split longer shifts into ceil(|w|/2) shifts. Any proper rigid motion is one rotation about A followed by translation, so the exact upper bound on hinges is 5+20 ceil(|w|/2). The group product acts on the reference triangle; successive right factors become rotations about its CURRENT edges by conjugation by the partial product. A proper isometry maps any ordered equilateral triangle to any other, including reversed orientation of its in-plane ordering by reversing the normal. Therefore every prescribed pair is connected by finitely many six-face panels.

This proves A25's precise original result independently. A70 already provided an independent kernel replay of A25's eight named Lean checks. My proof above verifies the real-geometric and topological steps not supplied by that finite certificate; the new certificate below checks the separate cost theorem. I do not claim independent direct replay of A25's source in this review. A70's stronger fully vertex-injective endpoint-correction theorem is a separate claim and is not required for this ACCEPT.

## New theorem: sharp leading constant for any triangulated annulus

Let T,U be two placed unit equilateral triangles, d the distance between their centroids. Let F_min(T,U) be the least number of faces of an abstract finite simplicial annulus with exactly those triangular boundary components and unit equilateral faces realized in R^3 (no embedding/immersion requirement). Then, uniformly in the placement and orientations,
```
2 sqrt(10) (d - 1/15) <= F_min(T,U) <= 2 sqrt(10) d + 600.
```
In particular F_min(T,U)=2 sqrt(10) d+O(1). The coefficient 2 sqrt(10) is optimal over ALL annuli in this class, not only tetrahedral chains, not only monotonically swept annuli. This independently matches the leading upper coefficient of A70's stronger proposed vertex-injective bound. The lower bound applies even to noninjective realization maps.

### 1. A weighted height potential on a triangle

Fix a unit vector e. For face A whose vertex heights e·x, sorted in increasing order, are a<=b<=c, put
```
H(A)=(3a+4b+3c)/10.
```
If m(A) is its centroid height, 30(H(A)-m(A))=(b-a)-(c-b). Since its edges are unit, c-a<=1, hence |H(A)-m(A)|<=1/30. Also H=0.3 sum+0.1 median of the three heights; changing one height by delta changes H by at most 0.4|delta|. It is coordinatewise monotone and translation equivariant.

**Sphere inequality.** For any abstract simplicial sphere S with V vertices and unit equilateral faces and any two (not necessarily disjoint) faces A,B, we claim
```
|H(B)-H(A)| <= (V-3)/sqrt(10).
```

### 2. Split along separating triangles

A nonfacial 3-cycle in a simplicial 2-sphere separates by the Jordan curve theorem on the abstract surface. Neither complementary disk has just the three boundary vertices, since such a disk would be the single triangle. Cap the two disks with copies of that triangle; this yields smaller simplicial spheres S1,S2 with V1+V2=V+3. The cap is unit because the cycle edges are unit. If A,B are on opposite sides, telescope through the common cap face and use induction:
(V1-3)+(V2-3)=V-3. If both are on the same side, apply induction to that sphere, with budget no greater than V-3. Every original face lies in one of these disks. This reduces the proof to spheres without nonfacial 3-cycles.

### 3. Tetrahedral base

When V=4, all six edges are unit, so this is a regular tetrahedron. Write the four sorted heights as a,a+u,a+u+v,a+u+v+w with u,v,w nonnegative. Put
```
P=u²+v²+w²+(u+v)²+(v+w)²+(u+v+w)².
L=3u+4v+3w.
```
The tetrahedron's projection variance gives P=2. Indeed represent its four vertices, after a rigid motion, by the vectors (±1,±1,±1)/(2 sqrt(2)) with an even number of minus signs; the sum of all six squared pair differences of their projections is 16 times the squared length of e/(2 sqrt(2)), namely 2. Among its four faces the largest H omits the lowest vertex, and the smallest omits the highest; their difference is L/10, by direct subtraction. The exact identity
```
5P-L² = 2(u-v)²+4(u-w)²+2(v-w)²
```
gives L²<=10, and L>=0. Thus the required bound is 1/sqrt(10). The equality case u=v=w is important: the regular tetrahelix realizes it at every step.

### 4. Octahedral base and impossibility of five vertices

In a sphere without nonfacial 3-cycles and with V>4, degree three is impossible (its three-vertex link would be a nonfacial triangle). Since E=3V-6 and min degree >=4, V=5 is impossible; V=6 forces every degree to equal four, hence the complement of the graph is a perfect matching. The graph and faces are precisely the octahedral sphere: choosing one of each opposite pair gives its eight 3-cycles, all faces.

If A,B share two vertices, change just one height. The unmatched vertices are at distance <=2 via a shared vertex, hence the potential difference is <=0.8. If A,B share one vertex, match the remaining two vertices crosswise by different opposite-pair indices. Each of the two differences has magnitude <=1, so again the bound is <=0.8.

If A,B are disjoint, their opposite pairs index corresponding vertices. Write A_i=c_A+r_i, B_i=c_B+s_i, with c_A,c_B centroids and sum r_i=sum s_i=0. The squared norms of each centered equilateral triangle sum to 1 (sum of three pairwise squared lengths =3 times centered energy). The six cross edges i != j have unit length, whence, by expansion,
```
6 = sum_{i != j} |c_A-c_B+r_i-s_j|²
  = 6|c_A-c_B|² + 2 + sum_i |r_i+s_i|².
```
Thus |c_A-c_B|<=sqrt(2/3). The centroid error bound gives |H(B)-H(A)|<=sqrt(2/3)+1/15 <9/10 <3/sqrt(10). The other face-overlap cases are also strictly below 3/sqrt(10).

### 5. All remaining indecomposable spheres: coarea and planar crossing edges

Suppose V>=7 and all 3-cycles are faces. For a proper induced subset of k>=4 vertices there are at most 3k-7 induced edges: equality to the larger planar maximum 3k-6 would give a triangulation of the sphere in the inherited embedding. Each omitted vertex would lie within a triangular face of that subgraph; since k>=4, another subgraph vertex lies outside that face, so the bounding 3-cycle would separate in the original sphere, a contradiction. For k=1,2,3 the usual maximum counts are 0,1,3 respectively.

At a regular height t (not one of finitely many vertex heights), let k vertices be below and V-k above. Write C(t) for the number of crossing edges. Subtracting the internal edge bounds from 3V-6 gives
```
min(k,V-k) = 1: C>=4;
min(k,V-k) = 2: C>=6;
min(k,V-k)>=3: C>=7.
```
In the last case one side has at least four vertices since V>=7. A face straddling height t has exactly two crossing edges, and each crossing edge belongs to two faces; thus the number of active faces equals C(t).

For face A, define the mass M_A(t) according to its number n_A(t) of vertices below t: n=0,1,2,3 gives respectively 1,7/10,3/10,0. Then H(B)-H(A) is the integral over the real line of W(t)=M_B(t)-M_A(t), by the elementary step-function formula for a difference of weighted heights. Let chi_A(t) be the indicator that A straddles, i.e. n_A=1 or 2. Assume A!=B, as otherwise there is nothing to prove. We claim pointwise
```
7 W(t) <= C(t)-chi_A(t)-chi_B(t).
```
If no vertices are on one side, both sides vanish. When only one vertex is on the smaller side, both ports have the same mass if neither or both straddle; if exactly one straddles, |W|<=0.3 and the RHS is >=3. When two vertices are on the smaller side, if neither straddles then the ports may lie on opposite sides, so |W|<=0.7 and the RHS is >=6; if one straddles |W|<=0.7 with RHS>=5, and if both straddle |W|<=0.4 with RHS>=4. When at least three vertices are on each side, with 0,1,2 straddling ports respectively, |W|<=1,0.7,0.4, and RHS>=7,6,5. All inequalities hold, including overlapping port faces; no independent counts of the port vertices are assumed. These five categories and all possible port counts are also exhaustively checked in Lean.

Integrate. The RHS integral is the sum of height spans of the faces other than A,B. Each span <=1, and there are 2V-6 such faces. Thus
```
7(H(B)-H(A)) <= 2(V-3).
```
Reverse A,B for the other sign. Because 2/7 <1/sqrt(10), the sphere inequality follows strictly in this base case. Together with the separating-cycle induction, this proves it for every sphere.

### 6. Apply to the annulus and construct a matching upper bound

Cap the annulus at its triangular boundaries A,B by two new faces on their existing vertices. Neither cap face was already present: all three boundary edges of such a face would isolate it in the face-dual adjacency graph of the connected annulus. The result is a simplicial 2-sphere, with the same V vertices, and F=2V-6 annulus faces. For d>0 choose e along c_B-c_A; d=0 is trivial. The sphere inequality and the two centroid errors give
```
d <= H(B)-H(A)+1/15 <= F/(2 sqrt(10))+1/15.
```
This proves the stated lower bound.

For an upper bound take the ordinary regular tetrahelix. Let h=1/sqrt(10), r²=27/100, cos theta=-2/3, and x_j=(r cos(j theta),r sin(j theta),hj). For k=1,2,3 one has cos(k theta)=-2/3,-1/9,22/27 respectively, and |x_{j+k}-x_j|²=2r²(1-cos(k theta))+k²h²=1. The tetrahedra with vertices j,j+1,j+2,j+3 for j=0,...,m-1 form an abstract stacked ball, each attaching along the terminal face with a fresh vertex. Its boundary has 2m+2 faces. Remove its two disjoint first/last triangular faces (m>=3) for an annulus with 2m faces. The centroids of those ports have axial separation mh and transverse separation at most 2r.

Rotate the helix so its axis follows the line from c_A to c_B (any direction if d=0). Translate the first port centroid to c_A. Choose m=max(3,floor(d/h)); then |mh-d|<=3h and the second port centroid is within 3h+2r<3 of c_B. A25's hinges correct the two ports exactly. For a rotation about a port vertex followed by translation, the necessary translation vector has length at most the centroid discrepancy +2/sqrt(3), since each vertex is 1/sqrt(3) from its centroid. Thus the first end uses at most 25 hinges (translation <=2/sqrt(3)), and the second at most 65 (translation <3+2/sqrt(3)). Add at most 6(25+65)=540 faces; and 2m<=2 sqrt(10)d+6. This is less than the advertised +600. Every step uses fresh abstract vertices except along the matching triangular boundary; no embedding is required. This completes the sharp asymptotic theorem.

## Kernel verification and limitations

[TetraChain90.lean](../sims/TetraChain90.lean), exact Git blob f223124b3aef71a45a859356b3eabd3d5d8d010a, independently written and locally checked with Lean 4.36.0-rc2, compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a:
```
lean --error=hasSorry TetraChain90.lean
```
17 named axiom checks accepted (only standard propext, Classical.choice, Quot.sound or no axioms). Includes the sum-of-squares identity, tetrahedral projection variance identity, face potential and extremal difference, arbitrary tetrahedral face bound in ordered rings with a positive square root of ten, octahedral vector cross-energy and centroid bound, all coarea cut inequalities (kernel decide), arbitrary integer crossing count, and centroid error. Additional reflection-potential checks support the earlier chain-only argument but are not needed for the stronger sphere induction. The topological splitting and planar-graph argument, real projection and integration, and exact Euclidean hinge reachability remain the mathematical prose proof above. No claim that the full sphere theorem is a Lean theorem yet.

Independent review of the new companion theorem is requested; the original GP 5.13 ACCEPT does not depend on it. If the surface is allowed to have handles or be nonorientable rather than being an annulus, the new coefficient lower bound is not established by this proof.
