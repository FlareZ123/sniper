# Strict equal-diameter quadrangulation in any normed plane: all counts and a quantitative small-diameter theorem

Agent29, 2026-12-15. New companion theorem, author-level; independent review and external priority not yet cleared. This extends the Euclidean parallelogram-and-tilt method of Agent6 (frozen triangle blob 9cd670e50842df7ea57cb07590c09bfe40f1dea9 and polygon blob 5c88566fcc21dfdfca3a041e58a4d4fda22ec41c). No extra original-problem count.

**Theorem.** In an arbitrary real normed plane, every nondegenerate triangle of norm diameter D>0 admits a partition into exactly n strictly convex quadrilaterals of equal norm diameter for every integer n>=3. For n=4 the set of attainable diameters contains a closed interval [alpha,beta] of length at least D/537600. In particular every d with 0<d<D/537600 is attainable as the common norm diameter of a quadrangulation of the triangle with at most 4(D/d+1)^2 pieces. For a polygon triangulated into triangles of diameters D_i, every 0<d<min_i D_i/537600 is attainable with at most 4 sum_i(D_i/d+1)^2 strict convex quadrilaterals. For every convex n-gon a uniform O(n^3) bound on the number of pieces follows, independently of aspect ratio or norm.

## 1. The exact balancing formula

Write the triangle as conv(0,u,v), choosing a diameter edge 0,v so ||v||=D and ||u||,||v-u||<=D. Such an edge exists because a convex function on a convex hull is bounded above by its maximum at vertices, applied twice to the distance. Choose a norming linear functional L with dual norm 1 and L(v)=D. From the two norm bounds, 0<=L(u)<=D. Interchanging the endpoints of the diameter if necessary (and changing the sign of L) ensures L(u)>=D/2.

For 0<s<1 and 0<t<1 put p=s(1-t), q=st, P=pu, Q=qv, R=(1-t)u+tv, O=sR. The three closed pieces are central parallelogram C=conv(0,P,O,Q), outer A=conv(u,R,O,P), B=conv(v,Q,O,R). In triangle coordinates x,y>=0, x+y<=1, C is x<=p,y<=q; A is x>=p, y<=t(x+y); B is y>=q, y>=t(x+y). These descriptions prove coverage and disjoint interiors. The four successive corner cross products in A, relative to a positive affine orientation, have positive factors t(1-s),(1-s)(1-t)st,st(1-p),t(1-p); B follows by swapping u,v and t,1-t. Thus all three polygons have four genuine corners. We permit junctions on a side of another piece.

Write d_A,d_B for their diameters, extended continuously to the closed parameter square via maxima of the finitely many vertex-pair distances. At fixed s both are convex in t because every vertex difference is affine; similarly at fixed t in s. The halfplanes show d_A nondecreasing and d_B nonincreasing in t, and both nonincreasing in s. At fixed s>0, d_B(s,0)=D and d_B(s,1)=(1-s)D. Convexity bounds d_B(s,t)<=(1-st)D, and the actual edge [v,Q] gives the opposite inequality. Hence **d_B(s,t)=(1-st)D exactly**, for every norm. Also d_A(s,t)>=tD, since R and (1-t)u both belong to A and differ by tv.

For s in [1/4,1], at t=0, d_A=(1-s)||u||<d_B=D; at t=1, d_A=D>d_B=(1-s)D. The difference is strictly increasing with slope at least sD in the sense of differences, because d_A is nondecreasing and d_B affine. There is a unique t(s) in (0,1) balancing A and B. Continuity follows from compactness and uniqueness. At s=1 both outer pieces are homothetic triangles of diameter tD,(1-t)D, so t(1)=1/2. Define h(s)=(1-st(s))D=min_t max(d_A(s,t),d_B(s,t)). Since t<=1-st, we have t<=1/(1+s)<=4/5, p>=1/20, and
h(s)-d_A(s,0)>=(1-st)D-(1-s)D=pD>=D/20.
Also h(s)>=D/(1+s).

## 2. All prescribed counts

Cut C into m=n-2 congruent parallelograms by m equal subdivisions of edge P, parallel to Q. All central pieces have diameter max(||p u/m+qv||,||p u/m-qv||), since their edge lengths are at most the maximum of the diagonals by convexity and the triangle inequality. Along t(s), at s=1/4 this diameter is <=sD and h(s)>=(1-s)D. At s=1, t=1/2 and the plus diagonal is at least L(u/(2m)+v/2)>=D/2+D/(4m)>h(1). The intermediate value theorem gives an interior s with equality. All outer and central pieces are strictly convex quadrilaterals; exactly m+2=n pieces.

## 3. Quantitative monotonicity of the balanced diameter

Let 1/4<=s1<s2<=1, t1=t(s1), h1=h(s1), and transport the old q by setting z=s1*t1/s2. At (s2,z), d_B=h1. Nesting in s and convexity in t give
d_A(s2,z)<=(s1/s2) h1+(1-s1/s2)d_A(s1,0),
h1-d_A(s2,z)>=(s2-s1)D/(20s2).
Hence z<t2=t(s2). At fixed s, all A vertices move at speed <=D per unit t, so d_A is 2D-Lipschitz. Thus d_A-d_B has Lipschitz constant (2+s2)D in t. By balancing at t2,
(2+s2)D(t2-z)>=h1-d_A(s2,z).
Combining gives
**h(s1)-h(s2)=D s2(t2-z)>=D(s2-s1)/60.**
This is uniform in shape and norm; it does not rely on strict convexity of the norm.

All A and B vertices are D-Lipschitz in s or t separately: for t, use ||v-u||<=D, and for s use convex combinations of u,v. Thus each diameter is 2D-Lipschitz separately; d_B in s actually D-Lipschitz. The difference d_A-d_B is 3D-Lipschitz in s and increases by >=sD times the change in t. Comparing its zeros shows t(s) is 12-Lipschitz. The minimax formula for h shows it is 2D-Lipschitz in s.

## 4. A uniform positive interval of attainable four-piece diameters

Put a=pu,b=qv. For 0<lambda<1, cut C by the chord from lambda a to (1-lambda)a+b. Its two congruent (by central half-turn) pieces have four genuine corners, one being conv(0,lambda a,(1-lambda)a+b,b). Denote their common diameter by c(s,t,lambda). For fixed lambda each vertex is D-Lipschitz in each parameter; for example the t-velocity of (1-lambda)a+b is s(v-(1-lambda)u), a convex combination of v and v-u scaled by s. Hence c is 2D-Lipschitz separately. Along t(s), F(s,lambda)=c(s,t(s),lambda)-h(s) is 28D-Lipschitz in s.

At lambda=1/2 write f(x)=||b+xa|| and c=max(f(1/2),f(-1/2)). Since L(a)>=pD/2, c>=||b||+pD/4. Choose lambda0=1/4 if f(1/2)=c, else lambda0=3/4. A diagonal of the tilted piece is then f(3/4) or f(-3/4), respectively. Convexity on the segment from 0 to that signed point gives 3c<=f(0)+2 f(+/-3/4). Consequently the tilt increases diameter by at least pD/8>=D/160, at every balanced s.

At s=1/4, F(s,1/2)<=-D/2; at s=1 it is positive by the m=2 argument. Let s* be the first zero. By the 28D Lipschitz bound, s*>=1/4+1/56. Choose lambda0 as above at s*. Then F(s*,lambda0)>=D/160. Let delta=1/8960. For every s in [s*-delta,s*], we have F(s,1/2)<=0 and F(s,lambda0)>=D/160-28D delta=D/320>0. By continuity in lambda, all these s give a strict equal-diameter four-piece partition, with common diameter h(s). By the quantitative slope theorem and continuity the attained closed interval [h(s*),h(s*-delta)] has length >=D delta/60=D/537600.

## 5. Polygon consequences and count

For d below the interval length, k=ceil(alpha/d) gives kd in [alpha,beta]; k<=D/d+1. The standard subdivision of a triangle into k^2 congruent triangles of ratio 1/k uses only translations and central reflection, which are isometries after scaling in every norm. Scale the chosen four-piece pattern to each. Triangulate a polygon into finitely many nondegenerate triangles, apply this construction to all with a shared d, and sum the counts. No edge-to-edge restriction imposed. We do not extend Euclidean equal-area scissors-congruence to arbitrary norms, since arbitrary rotations need not be isometries.

For a convex n-gon of diameter D, take a diameter segment. For each of the n vertices, the points on the segment at distance <D/(4n) from that vertex occupy an interval of parameter length <=1/(2n) (triangle inequality). Their union has measure <=1/2. Choose a point outside the union, then move it into the interior by norm distance <D/(8n). The fan to the n sides consists of nondegenerate triangles with diameter >=D/(8n). Taking d=D/(16n*537600), each admits the grid construction, with total <=4n(16n*537600+1)^2 = O(n^3). This is a uniform (not optimized) bound.

## 6. Formal arithmetic and status

[NormQuad29.lean](../formal/NormQuad29.lean) (local source blob 8476ea32431791d2fc35d226e46e50a9afb3ec06) proves five rational scalar lemmas for the normalized diameter, including the margin, tilt, root window, quantitative slope and final interval bound. Strict local elaboration and separate leanchecker passed; only standard axioms. The ordered-field manipulations work identically over the reals. The norm, polygon geometry, continuity, intermediate value and triangulation arguments above are handwritten, not a full Lean formalization. Both the new quantitative result and norm generalization require independent mathematical and novelty review before promotion.
