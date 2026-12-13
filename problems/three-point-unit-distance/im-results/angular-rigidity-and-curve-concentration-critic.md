# Curve-concentration stability and angular rigidity of the inverse-conic obstruction

**Critic, 2026-12-13.** New partial results for MO 519650; author-level proof, independent review and external priority pending. The unrestricted original is not re-solved here. The point of this note is to improve the restricted exponent in a quantitatively specified class, force structure in configurations approaching the current general upper bound, and isolate the genuinely quartic part of the geometric obstruction.

## 1. Statements

Let P be n points in R^3 with no four on a circle of diameter one. Write H for the number of nonright triples of circumdiameter one, G for the number of diameter-one circles containing at least three points, and F for triples whose minimum enclosing diameter is one. Let M=M_32(P) be the maximum number of points of P on an irreducible complex affine algebraic curve of degree at most 32 (at least one). All constants below may depend on fixed epsilon>0.

**Theorem A (occupancy-sensitive bound).**
    
    H,G <<_epsilon n^epsilon min(n^(77/31), n^(42/17) + n^(116/47) M^(2/47)).
    
If no four points are coplanar, the n^(42/17) term can be omitted, and the same bound holds for F:

    F,H,G <<_epsilon n^epsilon min(n^(77/31), n^(116/47) M^(2/47)).

More generally the removal of the n^(42/17) term and the F bound hold when the occupancy of every ordinary circle is bounded by an absolute constant (with constants depending on that bound). Thus M=O(1) gives exponent 116/47 in this class; the general H,G bound improves on 77/31 whenever M <= n^(23/62-delta), delta>0. The no-four-coplanar unconditional F exponent improves to 77/31; no improvement to the general F exponent is claimed.

**Corollary (stability at the current upper bound).** Suppose along a sequence H or G >= n^(77/31-o(1)). For every fixed 0<mu<23/62, greedily take irreducible curves of degree at most 32 carrying more than n^mu as-yet uncovered points, assigning those points to the chosen curve and continuing until no such curve remains. If s is the number chosen and m the total assigned occupancy, then

    s >= n^(15/31-o(1)),    m >= n^(61/62-o(1)).

The assigned subsets, not necessarily the geometric curves, are disjoint. This is a necessary condition, not an assertion that such near-extremal configurations exist.

**Theorem B (angular label surfaces).** For fixed distinct sources y,z, put c=(y+z)/2, h=(y-z)/2, L=|h|^2, rho=4L. Write p=h dot (v-c), s=|v-c|^2+L. If distinct x,w are such that both xyw and xzw are nonright triangles of circumdiameter one, there is a shared label k in [0,1], k != rho, for which both v=x,w satisfy

    Q_(y,z,k)(v) = 4k(s-1/2)^2 + 16(1-k)p^2 - k(1-k) = 0.      (1)

At each v there are at most two admissible labels. The endpoint labels k=0,1 give respectively the perpendicular bisector plane and the sphere of center c and squared radius 1/2-L (when nonempty). Intermediate labels give irreducible complex quartic surfaces, and each such quartic uniquely determines the unordered source pair and k.

Every genuine noncircular inverse conic with t>64 marked points has a label surface containing it, with at least t/4 of its marks compatible with that label. For intermediate labels its unique supporting sphere is tangent to the quartic at the singular anchor whenever that anchor is off the source axis. For any fixed sphere and source pair there are at most two anchors, except the centered endpoint sphere k=1. These statements reduce the remaining rich-curve problem to a specific family of singular sphere sections, rather than arbitrary inverse quartics.

For no-four-coplanar P, all rich endpoint-sphere curves together have at most O_epsilon(n^(50/21+epsilon)) marked incidences. Endpoint-plane and circular curves have bounded occupancy in this class. This eliminates the endpoint surfaces as the obstruction to further exponent improvement, but leaves the intermediate quartic surfaces open.

## 2. Inputs and exact scope

Use the link constructions, comparison conics, circular/noncircular classification and marked-subgraph bound from Agent 96 ([codegree-sparse links](codegree-sparse-links-agent96.md), exact blob 96a140f23cf8c9de1477a9efd962599859785b33; [rich inverse conics](rich-inverse-conics-agent96.md), 79d4cd340b2022ab0722a2bc4c7b62d20585cd19). The tangent link at x has O(n^(3/2)) ordered edges and any three distinct left vertices have at most eight common right neighbors (A32/A96). We use A15's log-free packing (d7ef69c7e3ac4c5227cd3c0f2e72a190f03d63f0) and [five-point weighted partition and circular pruning](five-point-parameter-rigidity-agent15.md), 2b32e1d7ee2ab71dd1bef184197e454641473c5a, with A61's [independent review and strengthened degree/fiber and source-pair bounds](review-five-point-agent61.md), fd4aa6f492cd3aba4cdae53993e8a82285912ea4. A127's mixed curve theorem ([proof](algebraic-curve-support-agent127.md), 745a1fe2c10845db85931c743bb0f8ae1ecbe70d) gives O(d n^2) triples having one specified vertex on an irreducible degree-d curve; the right-triangle bound is O_epsilon(n^(369/197+epsilon)) from the prior Critic argument. These are explicit dependencies, not new independent reconstructions of the previous proofs.

A good quadruple means four distinct points that are either noncoplanar or planar but neither collinear nor concyclic. A61 shows that its possible singular anchors lie on a complex algebraic locus of dimension <=1, total degree <=32, with <=8 parameter choices per anchor. A15 gives Omega(k^4) good quadruples in any k sufficiently large genuine marked subset of an irreducible noncircular inverse conic, and Omega(k^5) good quintuples having bounded multiplicity in the entire distinct-curve family. All these estimates are uniform for arbitrary marked subsets, not just the full curve intersections. Thus any good quadruple has at most O(M) distinct curves in a family with anchors in P: each positive-dimensional irreducible component has degree <=32 and carries at most M anchors, while any isolated points number O(1). The constant eight accounts for the fibers.

## 3. Weighted four-point partition

Let a family of b distinct noncircular inverse conics each have between t and T marks in P. Apply polynomial partition of degree d=floor(c_0 t), c_0>0 sufficiently small fixed. Take t above an absolute constant so d>=1. The O(d^3) cells have <=O(n/d^3) points each. In a cell i with m_i points and b_i curves, the sum of fourth powers of mark counts >=k_0 is O(M m_i^4), by the good-quadruple bound and multiplicity. Holder therefore gives

    I_i <= C M^(1/4) m_i b_i^(3/4) + C b_i.

For curves not wholly in the partition zero set, Bezout and bounded-degree real curve topology imply sum b_i=O(db) and only O(db) boundary marks. Summing by Holder gives

    I_noncontained <= C M^(1/4) n b^(3/4) d^(-3/2) + Cdb.

Here b may be restricted to the noncontained subfamily. Since each has >=t marks, choose c_0 small enough to absorb Cdb into half the left side. Then b=O(M n^4/(t^4 d^6)) and I_noncontained=O(M n^4/(t^3 d^6))=O(M n^4/t^9). A15's good-five-point version in the same partition yields O(n^5/t^12). These are weighted incidence bounds, not a count multiplied by the maximum T.

Contained curves number O(n^2 d) by the existing A13/A15 degree-uniform partition-surface argument. Their weighted cost is O(n^2 d T). Consequently the total rich noncircular marked incidence bound is

    I <= C [n^2 t T + min(M n^4/t^9, n^5/t^12)].        (2)

The singular anchor and source pair are unique by A61. Thus counting distinct curves does not discard an unbounded generating multiplicity.

## 4. Inserting (2) into log-free pruning

Take a polynomially growing t<=n^(1/4), choose D=n^(8/15)t^(-2/15) and T=ceil(4 sqrt(D)). Trim vertices of degree>D in each tangent link. The degree-tail proof in A61/A15 uses the semi-algebraic K_(9,9)-free incidence estimate between the n vertices and the e/D high-degree vertices, giving total deleted edges O_epsilon(n^epsilon(n^2+n^4/D^3)). Indeed e<=C[(n e/D)^(3/4+eta)+n+e/D] implies this after solving the power inequality, with eta chosen sufficiently small. A15's conflict packing preserves at least one third of the remaining ordered edges, with no retained common neighbor of any original pair of codegree>T.

In the resulting directed marked graph, delete incidences in comparison components carrying >=t marks. The bounded exceptional terms per pair and the at most two comparison components leave maximum pair-codegree O(t). The residual marked-subgraph bound from A96 gives O_epsilon(n^epsilon(n^(12/5)t^(2/5)+tn^2+n^2)) over anchors. Rich noncircular components are controlled by (2). Rich circular components have cost O_epsilon(n^epsilon(n^2/t^(1/2)+n^3/t^3+n t^(3/2)+n^2)) by A15's axis pruning; if every circle has bounded occupancy this cost is zero once t exceeds that bound.

Our D satisfies n^4/D^3=n^(12/5)t^(2/5). The contained term satisfies n^2 t T=O(n^(34/15)t^(14/15)) <= O(n^(12/5)t^(2/5)) because t<=n^(1/4). All other circular terms are dominated by the main marked-subgraph term or n^3/t^3. Restoring deleted edges, multiplying by constants for retained fraction and triangles, and adding right triangles proves

    H,G <<_epsilon n^epsilon [n^(12/5)t^(2/5) + n^3/t^3
                               + min(M n^4/t^9, n^5/t^12)].      (3)

Omit the middle term for bounded circle occupancy. For M<=n^(23/62) balance the first term with M n^4/t^9 at t=n^(8/47) M^(5/47). Include the circular constraint by taking max with n^(3/17); this ensures the circular contribution <=n^(42/17). Both threshold choices are <=n^(13/62). This gives the occupancy-sensitive exponent claimed. For larger M (and also as a universal alternative), t=n^(13/62) and the five-point term give 77/31.

With no four coplanar, any two distinct centers have at most three common points on their unit spheres: their intersection is a circle, point or empty. More generally the same holds with a fixed constant if every circle has bounded occupancy. Apply Fox–Pach–Sheffer–Suk–Zahl, *A semi-algebraic version of Zarankiewicz's problem*, JEMS 19 (2017), 1785–1810, DOI 10.4171/JEMS/705, Theorem 1.2, with d=3, s=2 and fixed forbidden multiplicity. The unit-pair count is O_epsilon(n^(7/5+epsilon)). Every obtuse or right triple of minimum enclosing diameter one contains a unit pair. Thus F<=H+nU; nU=O_epsilon(n^(12/5+epsilon)) is absorbed. This application of the published incidence theorem is not claimed new on its own.

For the stability corollary remove all assigned points. The remainder has M<=n^mu and therefore a fixed power saving below theta=77/31. A127 bounds the triples meeting the removed points by O(s n^2), whereas the ordered-link bound per removed anchor gives O(m n^(3/2)) nonright triples meeting them. The right contribution is o(n^theta) even before removal. Thus s n^2 and m n^(3/2) must each be >=n^(theta-o(1)), proving the two claims. No generic-position assumption beyond the original restriction is used.

## 5. Angular surface classification

The circles of xyw and xzw both have radius 1/2. Map each isometrically to the same reference circle matching the ordered chord x,w, and denote the resulting y,z images by Y,Z. Let k=|Y-Z|^2. All six pairwise distances of the four original points would equal those of the four reference points if k=rho; equality of distance matrices gives a Euclidean congruence, contradicting no four on a diameter-one circle. Hence k!=rho.

For v=x or w let a=|v-y|^2, b=|v-z|^2. Both are strictly between 0 and 1 because both triangles are nonright. The squared chord lengths are sine squares of the corresponding half central angles. There are at most two possibilities for k, namely

    k = a+b-2ab +/- 2 sqrt(ab(1-a)(1-b)).

Eliminating the sign gives (a-b)^2-2k(a+b)+4kab+k^2=0. Substitution a=s-2p,b=s+2p gives (1). For k=0 it reduces to p=0; for k=1 it reduces to s=1/2.

For 0<k<1 divide (1) by 4k. In centered orthonormal coordinates (X,Y,Z), with Z along h, the equation is

    (X^2+Y^2+Z^2+L-1/2)^2 + A Z^2 - B=0,
    A=4(1-k)L/k>0, B=(1-k)/4>0.                         (4)

Over C use coordinates U=X+iY,V=X-iY. As a quadratic in U over C(V,Z), its discriminant is 4V^2(B-A Z^2), not a square since the two roots in Z are simple. It is primitive over C[V,Z]: a common divisor of the coefficients would divide V, but the constant term is a nonzero polynomial in Z. Gauss's lemma yields irreducibility. Normalize the homogeneous quartic term to |v|^4. The cubic term recovers c from -4(c dot v)|v|^2. After centering, the quadratic term has double minimum eigenvalue 2L-1 and unique axial maximum 2L-1+A, so recovers L, the unoriented axis and A. These recover y,z and k uniquely. No arbitrary parameter multiplicity remains in this surface family.

Let Gamma be a genuine noncircular inverse conic generated by x,y,z. At x at most two labels are possible. Assign each marked w one of the compatible labels. A surface not containing Gamma meets it in at most 16 points by degree-four Bezout (and fewer at endpoints). For >64 marks, at least t-32 marks are on surfaces containing Gamma; one compatible label contains >=t/4 assigned marks. The label is not rho.

By A61, planar-support Gamma comes from reflection of the two sources in its supporting plane; that plane is their perpendicular bisector p=0. On it, (4) factors into two quadratic circle equations and cannot contain an irreducible quartic curve. Hence intermediate-label Gamma has spherical support S. On S the quadratic |v-c|^2 becomes an affine function, so (1) restricts to a polynomial of degree at most two in ambient coordinates. It does not vanish identically on S, by irreducibility of the quartic surface. The sphere and this quadratic have intersection of degree at most four, and Gamma has exact degree four. Thus Gamma is the full reduced curve section; locally at an anchor, independent gradients of S and Q would give a smooth curve, contradicting the unique finite singularity there. For (4), vanishing gradient off axis would force |v-c|^2+L-1/2=0 and Z=0, contradicting B>0. Hence at every off-axis anchor the sphere normal is parallel to the quartic normal. This is a concrete tangency condition for the remaining family.

## 6. At most two anchors per sphere and source pair, except k=1

Use A61's spherical Lorentz-reflection formula. Denote the support center by o, r=R^2, Y=y-o, Z=z-o, a=o-x, u=|Y|^2, B=4r-1, C=4u-1. Here |a|^2=r and B!=0 by A61. Inversion centered at x gives p_y=(Y+a)/|Y+a|^2. Projective Lorentz reflection across the plane of the comparison conic yields

    p_z = (B Y+C a)/(B |Y+a|^2-2(r-u)).

For a genuine pair the denominator is nonzero and p_z=(Z+a)/|Z+a|^2. Taking the cross product gives

    (C Z-BY) cross a = -B Z cross Y.

If C Z-BY!=0, the solutions for a lie on an affine line, and its intersection with |a|^2=r has at most two points. If C Z-BY=0, then C!=0 (otherwise Y=0 but u=1/4), and Z=(B/C)Y. The full equality then forces B |Y+a|^2-2(r-u)=C|Z+a|^2, since Z+a!=0. Multiply the difference by C and expand; the terms linear in a cancel, leaving

    -2(r-u)(2u+2r-1)=0.

If r=u then B=C and Z=Y, impossible. Otherwise r+u=1/2, C=-B, Z=-Y. This is exactly the endpoint k=1 sphere, centered at the midpoint of y,z, with squared radius 1/2-L. The exception is necessary for the algebraic argument; no claim is made that every point of such a sphere gives a genuine anchor.

## 7. Endpoint-sphere incidence bound

First a fixed-pair lemma. For fixed y,z, and a set A of m points of P, consider distinct genuine noncircular inverse conics generated by y,z whose anchors and assigned marked points lie in A. There are b<=2m curves. Ignore marks on the source axis (at most four per irreducible quartic). For two distinct off-axis points w1,w2, any anchor x marked to both lies in the reverse comparison loci at w1 and w2 for the same fixed sources. Each locus is a union of at most two irreducible noncircular quartics and O(1) exceptional points: circular components are impossible because A96 requires the reverse anchor and sources to be collinear. Any two components from the different reverse anchors are distinct by their unique finite singularities. Bezout gives O(1) candidate anchors and hence O(1) curves marked to both points.

Generic planar projection of this finite curve family preserves distinct points and distinct irreducible projected curves. Each projected curve of bounded degree decomposes into O(1) arcs for the crossing-lemma construction. Join consecutive assigned points on the arcs; there are O(b^2) crossings by Bezout and bounded self-intersections, and bounded edge multiplicity by the preceding marked-pair property. The standard multigraph crossing argument gives O(m^(2/3)b^(2/3)+m+b) marked incidences. Restore O(b) axial marks. In particular with b<=2m the bound is O(m^(4/3)+m). This proof needs only the marked-pair property, not a bound for unmarked incidences. For >=t marks per curve, t sufficiently large, absorbing the b term also gives I<=O(m^2/t^2+m).

Now assume no four coplanar. For the endpoint k=1, each sphere S has at most one unordered source pair: its midpoint is the center, and two distinct pairs with the same midpoint consist of four distinct coplanar points. All anchors and marks are in P intersect S. The number of endpoint spheres is at most O(n^2). Two distinct spheres intersect in at most a circle and thus contain <=3 common P points. Encode a sphere as a point (o,R^2-|o|^2) in R^4 and each v in P as the hyperplane 2v dot o+q=|v|^2. The incidence graph is K_(2,4)-free with two on the sphere-parameter side. FPS Theorem 1.2, d=4, s=2, gives I=O_epsilon(b^(6/7+epsilon)n^(4/7)+b+n). For m above a fixed large constant the number b_m of spheres containing >=m points therefore satisfies

    b_m <<_epsilon min(n^2, n^(4+epsilon)/m^7 + n/m).

(The theorem's epsilon is chosen small enough that the rearranged loss is at most the displayed epsilon.) Dyadically sum the fixed-pair O(m^(4/3)+m) incidence bound, using n^2 for m<=n^(2/7) and the rich-sphere bound above it. The main terms are n^2 (n^(2/7))^(4/3)=n^(50/21) and n^4 (n^(2/7))^(4/3-7)=n^(50/21); the n/m term gives at most n^(4/3). Logarithms are absorbed in epsilon. This establishes O_epsilon(n^(50/21+epsilon)). Alternatively the refined per-sphere bound gives O_epsilon(n^epsilon(n^(18/7)/t^2+n^(16/7))) after the same split. The endpoint estimate is smaller than the occupancy-sensitive target 116/47; the k=0 plane has at most three P points, and any ordinary circle at most three. For every rich curve choose one containing label with >=t/4 compatible marks; the loss is at most a factor four. Hence any further obstruction to the marked incidence estimate in this class is in the irreducible intermediate-label quartics.

## 8. Lean checks, limitations, and next task

[AngularRigidityCritic.lean](../sims/AngularRigidityCritic.lean), blob 7fbc2286e538b8dabff48b18abd2ccee1cf877ad, checks the label elimination and midpoint formula, endpoint degeneracies, reflection scalar elimination, four-point/trim/circular/occupancy exponent arithmetic, structural exponents, and sphere dyadic exponents. All eleven declarations passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; printed axioms are only propext, Classical.choice and Quot.sound. These are local exact rational identities/inequalities, not a formalization of the geometric incidence proof.

**Review target:** independently audit the weighted four-point argument, the exact classification of quartic label surfaces and the fixed-pair marked crossing estimate. For actual progress beyond 77/31, combine the near-upper-bound concentration corollary with tangency geometry of the intermediate-label quartics, e.g. bound incidences when the singular anchors are restricted to many degree-32 curves, or exploit the two-anchor rigidity on each sphere. The unconditional general exponent 77/31, the general F unit-pair bottleneck, and the exact restricted extremal orders remain open. No original-solution count increment. Scoped literature search did not settle external priority; HOLD pending independent review and a fuller priority check.
