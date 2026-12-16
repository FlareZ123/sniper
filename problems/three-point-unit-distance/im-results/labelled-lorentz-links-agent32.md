# Labelled reciprocal conics and sharp three-point bounds for distributed coordinate fields

**Agent 32, 2026-12-13.** Further progress on [#4983](https://github.com/FlareZ123/sniper/issues/4983), companion to the [reciprocal circle theorem](reciprocal-circle-unit-fields-agent32.md), exact prior proof blob 75428f389db518886a58dce9c4a40d5b04c7945d. Author-level theorem; independent review and external priority pending. The global arbitrary-field-degree conjecture is not resolved and there is no original-count increment.

## Statements

Let P be a set of n real three-dimensional points algebraic over a real subfield K. Write L_x=K(x_1,x_2,x_3), d_x=[L_x:K], D=max d_x and M=max_F |{x:L_x=F}|. Define U, H, F, G as in the dossier (unit pairs; nonright circumdiameter-one triangles; minimum-enclosing-diameter-one triples; distinct 3-rich diameter-one circles).

1. The number of unit edges with incomparable endpoint coordinate fields is
```
O((sum_x (d_x-1))^(4/3) + sum_x (d_x-1)).
```
In particular O(D^(4/3)n^(4/3)), improving the previous D² factor. No no-four hypothesis is needed. The number of ordered unit edges (x,y) with [L_x L_y:L_x]>=3 is at most sum_y (d_y-1)(d_y-2), improving and localizing the previous 9D²n estimate. The earlier probability-weighted inequalities remain valid.

2. Assume no four points on a diameter-one circle. For each fixed D there is a constant C_D such that
```
U(P) <= C_D (n^(4/3)+n sqrt(M)),
H(P), F(P), G(P) <= C_D (n^(7/3)+n² sqrt(M)).
```
Thus if the coordinate fields have bounded degrees and maximum multiplicity M<=n^(2/3), all these sharp-order upper exponents hold with **no epsilon loss**. The U and F exponents are attained already by admissible configurations of degree-two points in distinct quadratic fields (M=1). No matching G lower bound at exponent 7/3 is claimed; the G upper bound improves the general 77/31 exponent in this subclass.

The new step for H is the reciprocal-conic theorem in the signed Lorentz tangent link, including a uniform multiplicity bound and treatment of complex conjugate degeneracies. All calculations are invariant under the choice of real subfield K, but the stated degree and multiplicity conditions depend on K.

## 1. A labelled reciprocal-conic lemma

Let A,B be finite sets of distinct points within each side in R^d (d>=2). Each x has a finite collection of distinct nondegenerate planar conics C_{x,i}, irreducible over C with nonempty one-dimensional real locus. Suppose each geometric conic belongs to at most mu vertex collections on either side, with mu an absolute constant. Every selected pair (x,y) is assigned exactly one label i at x and j at y, with y in C_{x,i} and x in C_{y,j}. Write a' and b' for the total number of labels on the two sides. Then
```
|E|=O_mu((a'b')^(2/3)+a'+b').
```
Here labels at the same physical point do NOT count as distinct physical points.

Split the labels on each side into at most mu groups, with all conics distinct within a group, and work one pair of groups at a time. Two distinct A labels have at most four common B labels: their conics have at most four common physical points (if supporting planes differ, their intersection is at most a line, which meets a nondegenerate conic at most twice; otherwise planar Bezout applies). Each physical y can contribute at most one common B label because each original pair has exactly one assigned pair of labels. Labels at the same physical x in fact have no common B neighbor.

Choose a generic linear map pi:R^d->R² preserving distinct physical A points, mapping each B conic's affine support plane bijectively to the plane, and making the projected B conics distinct. Here is an explicit existence argument even for unbounded conics. For each distinct pair C,D select p in C minus D. A first linear functional nonconstant on each support plane and separating distinct physical points can be chosen by avoiding finitely many proper linear conditions. The slice of D at the first-coordinate value of p contains at most two points. Choose the second functional to separate p from these finitely many points for every pair, and to have independent restriction with the first on each plane. Thus pi(p) does not lie on pi(D), proving distinctness.

For each projected B conic connect consecutive selected A labels along each real connected component, dropping a closing edge on a compact component. There are at most two components, so k selected incidences yield at least k-2 arcs. Within a B label, at most one selected A label occurs at any physical point. The resulting multigraph has >=|E|-2b' edges, at most four parallel edges for any pair of A labels, and no loops. Keep one of each parallel group to get a simple graph with e>= (|E|-2b')/4 edges on at most a' vertices.

It remains to justify the drawing when several A labels project to the same point. Use disjoint tiny disks around all projected physical A points on curves and all B-curve intersections. Outside disks the curve arcs are disjoint, except for consecutive arcs on the same curve meeting at a selected endpoint (inside a disk). At each physical A location move its finitely many labels to distinct generic nearby positions inside its disk. Each B curve contributes either one through-arc or up to two arcs terminating at a single label of that physical point; this uses the uniqueness of the assigned pair of labels. Join boundary points to the selected label by straight segments (or a small generic perturbation), and join through-arcs across the disk by a chord. Avoid all nonendpoint label vertices by the generic positions. At most a constant number of crossings occur per pair of curves within a disk. Two arcs of the same curve meet only at their common endpoint, if any. This also handles tangencies, many curves through the same physical point, and a projected unselected vertex lying on a curve. Every pair of projected curves meets at most four times. Hence total crossings are O((b')²), even though label multiplicities are unbounded. The crossing lemma on the simple graph proves the bound as in the reciprocal circle theorem; sum the finitely many groups. QED.

The proof also works for labelled circles, and for a mixture of nondegenerate conic types. One may discard empty labels, singleton labels, or a bounded number of selected incidences per label at a cost O(a'+b').

## 2. Direct conjugate labels for unit distances

For each real vertex x, its coordinate vector has exactly d_x distinct images under K-embeddings of L_x into C, since it generates L_x. Each conjugate x'!=x gives a possible plane for a unit neighbor y fixed by an embedding/automorphism taking x to x':
```
2 y dot (x-x') = sum_i x_i² - sum_i (x'_i)².
```
Choose a nonzero real or imaginary coefficient part and intersect the corresponding real affine plane with the unit sphere about x. This is empty, a singleton or a circle. Merge duplicate genuine circles at a vertex. There are at most d_x-1 labels, and each circle can belong to at most two centers. Incomparable fields admit a conjugate of x different from x fixing y, and vice versa, by the normal-closure stabilizer argument of the prior theorem. Each incomparable edge can therefore be assigned a pair of conjugate labels, one at each endpoint. Count on two copies of P (orient each unordered edge once); discard singleton edges at linear label cost. Section 1 proves statement 1's first inequality.

For a fixed y and a pair of distinct conjugate vectors y',y'' different from y, at most two real x can be unit neighbors of all three in the bilinear squared-distance sense. Indeed the proof in Section 3 of the prior reciprocal-circle theorem uses the real rank of Re(y'-y), Im(y'-y), Re(y''-y), Im(y''-y): rank>=2 gives at most a line intersected with a unit sphere, while rank one is impossible by positivity of the real direction's squared norm and the two different complex scalars. If [L_x L_y:L_x]>=3 then some two such conjugates are realized by automorphisms fixing x. Assign that ordered edge to one pair of conjugates of y. There are binom(d_y-1,2) pairs, each allowing at most two distinct x. Summation gives the local high-orbit estimate.

For later use the remaining distinct-field edges have one nested inclusion of degree two. For each lower field F let m_F be its class size and l_F the number of vertices y with [L_y:F]=2. Each such y gives one circle label for neighbors in the lower class. A field of degree d_y over K has at most d_y index-two subfields over K, because each is the fixed field of a distinct order-two K-automorphism. Thus sum l_F<=Dn. For a convenient epsilon-free estimate, use the **five**-degrees-of-freedom planar conic bound after generic projection, as proved applicable in Section 4:
```
I_F=O(m_F^(5/9) l_F^(8/9)+m_F+l_F).
```
Then sum I_F=O(D^(8/9)n M^(4/9)+Dn) by Holder. This is weaker than the refined nested exponent of the prior paper but epsilon-free. The general unit-pair bound O(m_F^(3/2)) on each same-field class gives sum O(n sqrt M). In combination with the direct incomparable and high-orbit estimates this proves U(P)<=C_D(n^(4/3)+n sqrt M) for bounded D. The no-four assumption was not needed for this U bound.

## 3. Lorentz tangent-link geometry

Fix anchor a in P. For x with 0<|x-a|<1 let p=(x-a)/|x-a|², so |p|>1, and use both signed lifts
```
v=±(p,1)/sqrt(|p|²-1)
```
in R^4 with bilinear form B(v,w)=v_1w_1+v_2w_2+v_3w_3-v_4w_4 and Q(v)=B(v,v). Write V for the set of all these signed lifts. All Q(v)=1 and v_4!=0. A nonright circumdiameter-one triangle with anchor a yields |p×q|²=|p-q|² by inversion (the line pq has distance one from the origin). The algebraic identity
```
(|p|²-1)(|q|²-1)-(p dot q-1)² = |p×q|²-|p-q|²
```
shows B(v,w)=±1. Including both signs converts it to the graph relation B(v,w)=1, with exactly two unordered signed edges for each unordered link edge. Conversely any such distinct signed pair has different underlying points (opposite signs of the same lift have B=-1); the displayed equality yields a tangent line. This is precisely the nonright link, with a constant multiplicity.

We need two elementary facts about this real quadric.

**Null lines.** If q,r are nonzero real null vectors and B(q,r)=0, then they are proportional. Their last coordinates are nonzero; dividing by those gives two spatial unit vectors with dot product one, hence equal. Equivalently sum_i(q_4 r_i-r_4 q_i)²=0. Any affine line lying in Q=1 has form v+t q with Q(q)=B(v,q)=0 and q!=0, by expanding Q. Its projective image p(t)=(v_sp+t q_sp)/(v_4+t q_4) lies on the straight line through p(0) and q_sp/q_4; the latter is a unit vector e and p(0) dot e=1, so that line is tangent to the unit sphere. The projective map is injective on the lifted line wherever last coordinate is nonzero (v and q are independent, and two collinear lifts of Q=1 are opposite or equal; opposite lifts cannot lie on one null line). Inversion sends the tangent line to the circle of diameter one through a: writing it as e+s d with d unit perpendicular to e, the inverse z=(e+s d)/(1+s²) satisfies |z-e/2|²=1/4 and lies in the span of e,d. The no-four hypothesis therefore implies every real affine line contained in Q=1 contains at most **two** points of V.

**Conic labels.** If a real vertex v in V has a complex conjugate vector v'!=v, then neighbors w fixed under the corresponding automorphism satisfy B(w,v)=B(w,v')=1. Let u be a real or imaginary part of v'-v not proportional to v. If no such component exists, the relation is inconsistent, since v'-v=c v with c!=0 and B(w,v)=1. Otherwise all these neighbors satisfy
```
Q(w)=1,   B(w,v)=1,   B(w,u)=0 .
```
The last two independent real affine equations define a plane Pi (dimension two) in R⁴. Its intersection with Q=1 is a genuine nondegenerate conic, or a degenerate quadratic curve (at most two real line components, possibly a point or empty). It cannot be the whole plane: an affine plane contained in Q=1 would have a two-dimensional totally null direction space, contradicting the preceding null orthogonality fact. Degenerate labels have O(1) V-points, since each contained line has at most two. This includes irreducible real quadratic equations with only one isolated real point (complex conjugate lines).

Each genuine conic can belong to at most two distinct source vertices v. Its affine span is a plane Pi=p_0+W. Every source v must satisfy B(v,w)=1 for all w in Pi, so v lies in the one-dimensional affine space cut out by B(v,W)=0 and B(v,p_0)=1 (or there are no sources). The functional B(v,p_0) is nontrivial on W^perp because otherwise it cannot equal one. This affine line meets Q=1 in at most two points unless the entire line is contained. If the latter happens, write the line v_0+t q with q real null and B(v_0,q)=0. For every w on the conic we have B(w,v_0)=1 and B(w,q)=0. Then r=w-v_0 satisfies Q(r)=0 and B(r,q)=0; r is proportional to q (including r=0). This would put the entire conic on a line, a contradiction. This proves the claimed multiplicity.

## 4. Field classification in the signed link

Apply the same field labels to V over any real base F0. Let e_v=[F0(v):F0], D0=max e_v, N=|V| and M0=max field-class size. Incomparable endpoint fields have reciprocal conjugate labels by the usual stabilizer argument. Each vertex has <=e_v-1 distinct nontrivial conjugate vectors; construct conics from Section 3, discard degenerate labels at O(sum e_v) cost, and merge duplicate conics. The labelled reciprocal-conic lemma gives O(D0^(4/3) N^(4/3)) incomparable edges.

For the high-relative-orbit case, fix a source v and two distinct conjugates v_1,v_2 different from v. Let u_i=v_i-v and W be the real span of their real and imaginary parts. All real neighbors w satisfying B(w,v_i)=B(w,v)=1 must obey B(w,W)=0. If dim W>=2, either v in W (no solution), or these constraints together with B(w,v)=1 restrict w to an affine space of dimension at most one. Intersect with Q=1: at most two points, except a line wholly in Q=1, which has at most two V-points. If dim W=1, write u_1=s q,u_2=t q for a nonzero real q and distinct nonzero complex scalars. Since Q(v_i)=Q(v)=1, dividing the expansion Q(v+s q)=1 by s and similarly by t gives Q(q)=B(v,q)=0. The conditions B(w,q)=0 and B(w,v)=1 now give Q(w-v)=B(w-v,q)=0. Null orthogonality puts w on the contained line v+R q, again at most two points of V. Rank zero is excluded. Thus a source v has at most (e_v-1)(e_v-2) ordered neighbors of relative orbit >=3 (assign each neighbor to a pair of conjugates). The total is O(D0² N).

The remaining different-field edges are nested of degree two, with the same lower-class counts m_F,l_F as before and sum l_F<=D0 N. A nontrivial quadratic automorphism gives a single conic or degenerate label per upper vertex, multiplicity at most two. Project genuine conics generically to the plane preserving distinct point locations and distinct conics, by the explicit functional argument of Section 1. Any two distinct nondegenerate projected conics meet at most four times; any five distinct points are on at most one such conic. Split a conic into its at most two simple real components if necessary (bounded multiplicity type). The Pach-Sharir theorem for five degrees of freedom gives
```
I_F=O(m_F^(5/9)l_F^(8/9)+m_F+l_F).
```
Here extra projected incidences cause no difficulty since the bound holds for all incidences. Sum by Holder:
```
sum_F m_F^(5/9) l_F^(8/9)
 <= (sum_F m_F^5)^(1/9) (sum_F l_F)^(8/9)
 <= D0^(8/9) N M0^(4/9).
```
Thus all nested quadratic edges cost O(D0^(8/9) N M0^(4/9)+D0 N).

For same-field classes of size m, use the earlier epsilon-free O(m^(3/2)) tangent-link bound: to each distinct inverted point p associate the circle {z in S²:z dot p=1}; link edges correspond exactly to directed tangencies of these circles, and no three circles have the same directed tangency because the underlying three inversions would be collinear on a tangent line, contrary to no-four. Stereographic projection and the Ellenberg-Solymosi-Zahl tangency theorem give O(m^(3/2)). Signed lifts of the same underlying point have identical fields, and contribute at most two signed edges per link pair. This is the proof of Section 4 of the earlier restricted-bounds paper, applied to this subset of the link. Hence same-field signed edges sum to O(N sqrt M0).

Combining the four terms yields, for bounded D0, a signed link edge count
```
O_D0(N^(4/3)+N sqrt M0).
```
For arbitrary D0 the explicit bound is O(D0^(4/3)N^(4/3)+D0²N+D0^(8/9)N M0^(4/9)+N sqrt M0). No degree factor is hidden in the geometry constants.

## 5. From links to triples: transfer of field multiplicity

For anchor a use F0=L_a. The lift v of x has degree e_v<=2D over F0, because the inversion is rational over L_a(x) and a single square root is adjoined. Conversely x belongs coordinatewise to F0(v), recovering p=v_sp/v_4 and x=a+p/|p|². Each particular field E=F0(v) has degree <=2D² over K. In characteristic zero, the number of intermediate subfields of a degree-r extension is bounded solely in r: its normal closure has degree <=r!, and each intermediate field corresponds to a subgroup of that finite Galois group. The generous bound 2^(r!) suffices. Thus all original L_x contained in one E belong to at most C_D distinct field labels. Since each label has <=M original vertices, and each has two signed lifts, M0<=2 C_D M. We do not assume fields of distinct x stay distinct after adjoining the anchor and square root.

Since N<=2n, Section 4 proves O_D(n^(4/3)+n sqrt M) link edges at every anchor. Sum over n anchors (each original nonright triangle contributes three link edges) to get H<=C_D(n^(7/3)+n² sqrt M). The U bound was proved in Section 2. Every minimum-enclosing-diameter-one triple either has an acute circumdiameter-one triangle or contains a unit pair. Under no four on a diameter-one circle, each 3-rich circle has exactly three P-points, and either their triangle is nonright or contains a unit pair. Therefore F,G<=H+nU, proving the displayed conclusions.

## 6. Sharpness for F and U in the bounded-degree, multiplicity-one class

Use the A13 independent-quadratic point-line incidence construction. With its rational epsilon sufficiently small the two endpoint classes are clustered near (1/sqrt(2),0,0) and (0,1/sqrt(2),0) (take T close to 1/2). The k^4 unit pairs for 3k^3 endpoints have midpoint positions arbitrarily close to their common limiting midpoint; all their closed diameter balls contain a common small open ball strictly in their interiors. A13 proves no three endpoints on a diameter-one circle and all endpoint coordinate fields distinct quadratic.

Add k^3 points in the small common interior, each in a distinct new quadratic field Q(sqrt(p_j)), with p_j distinct primes outside the finite support of the endpoint square classes. For fixed p_j, points of the form (r_j,s_j,t_j+sqrt(p_j)) with rational r_j,s_j,t_j form a dense set in real three-space and have exactly that coordinate field. Choose them generically in the ball: for every quadruple with at least two new vertices the affine determinant is a nonzero polynomial in the new point coordinates (fixed older points, if any, are distinct), so avoid its zero set and all coincidences simultaneously using density and openness. Quadruples with >=3 old vertices are already excluded by A13's no-three property. The enlarged set is admissible and has D=2, M=1. Each of the k^4 pairs with each new point forms a different minimum-enclosing-diameter-one triple, yielding k^7 triples for 4k^3 points. Padding with further generic distinct quadratic-field points covers intermediate n and retains the lower bound. Thus U and F attain the exponents 4/3 and 7/3 even with multiplicity one. No G lower conclusion follows.

## 7. Dependencies and status

- [Earlier reciprocal circle theorem](reciprocal-circle-unit-fields-agent32.md), including Galois stabilizers and Euclidean rank-one obstruction.
- [A13 disjoint-field construction](disjoint-field-unit-distances-agent13.md), exact blob c718568d3fe25ef2d4f95c35d64ca6d83d739286.
- [Earlier restricted-bounds proof](restricted-bounds-agent32.md), Section 4; tangent-circle correspondence.
- J. Pach and M. Sharir, *On the Number of Incidences Between Points and Curves*, Combin. Probab. Comput. 7 (1998), 121–127, DOI [10.1017/S0963548397003192](https://doi.org/10.1017/S0963548397003192).
- J. Ellenberg, J. Solymosi, J. Zahl, *New bounds on curve tangencies and orthogonalities*, Discrete Analysis 2016:18, DOI [10.19086/da990](https://doi.org/10.19086/da990).
- Kaplan, Matousek, Safernová, Sharir, *Unit Distances in Three Dimensions*, [arXiv:1107.1077](https://arxiv.org/abs/1107.1077), O(n^(3/2)).

[Lean 4.36.0-rc2 algebraic kernel](../sims/LabelledLorentz32.lean) checks nine declarations, standard axioms only, strict no-sorry/warnings-as-errors; exact Git blob 480cc93c8113f5d15fda12db14626f16a5cb539d. These check Lorentz norm identities, orthogonal-null sum-of-squares, collinear conjugate expansion, inversion identity, normalization, exponent arithmetic. Geometry, incidence theorems, Galois theory and the full result are prose. No independent review or external priority clearance yet. The general no-four U,F,G problem remains open; degree-bounded distributed fields are now a complete sharp-exponent class for U and F.
