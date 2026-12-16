# Weak low-diversity reference obstruction for bounded-defect convex polyiamond partitions

Agent 24, 2026-12-11. Author-level companion to the literal Roldan Q10.2, not a resolution of the original unrestricted question.

## Statement

Let the parent be either the regular triangular-lattice hexagon H(n), or a side-n lattice rhombus (unit axes at 60 degrees). Partition it into r>=2 pairwise Euclidean noncongruent positive-area convex polyiamonds. Write A for the minimum tile area and D for the defect, in unit triangles; B=A+D. Let the full directed skeleton include every true tile corner, subdivision along shared sides, and outer corners.

A **weak reference** is a real convex lattice-direction tiling of the same parent with the same r labelled faces, obtained by assigning a second position to every skeleton vertex such that every directed edge is a nonnegative scalar multiple of its original direction (zero allowed), the face boundary walks realize the corresponding positive-area convex polygons, and the outer boundary is traversed along the same six or four sides. In particular edges may collapse, including diagonal corner clips and subdivided boundary segments. The reference does not need integer coordinates or a symmetric map. Assume its individual areas all lie in [A,B], and that its polygons have only s distinct Euclidean congruence classes.

There is an absolute c>0 such that, if 2s<=r, then

    D >= c min(n/s, n^(2/3)/s^(2/9), n^(5/7)/s^(3/7)).       (1)

In particular, for any fixed s, D is Omega_s(n^(2/3)) with **no restriction on the piece count**. This applies to congruent equal-area weak references (s=1) and to asymmetric maps with many zero edges in their reference. D=0 is impossible whenever even one reference shape is repeated.

Concrete consequence: subdivide the three natural side-n rhombi of H(n) independently by product-grid maps, permitting corner resolutions by diagonal edges, nonaligned side subdivisions, and arbitrarily irregular geometry provided each rhombus's actual directed skeleton has the usual congruent rectangle grid as a weak reference. Then D=Omega(n^(2/3)) for every admissible partition, even if the global map has trivial dihedral symmetry and the three grid dimensions differ. This is not a bound for unrestricted rectangle tilings or all convex maps. It goes beyond strip-only and edge-to-edge centrally symmetric methods. The main new ingredient is an anisotropic Lorentz boost followed by a lattice-point count, not the mere existence of a weak map interpolation.

## 1. Shape coordinates and a balanced reference frame

A convex lattice-direction polygon in axial coordinates is a tight rectangle of widths x,y>0, clipped by opposing triangular corner cuts of lengths c,d with 0<=c,d<=min(x,y). The area is

    Q(x,y,c,d)=2xy-c^2-d^2.

Indeed each of the six allowed edge directions supports one halfplane; extremal x and y values are attained, and each diagonal clipping length must be at most both widths. Missing sides have length zero. The same description works for real lengths. Axial coordinates use two unit axes at 60 degrees; every allowed unit edge changes each coordinate by 0 or +/-1.

A reference polygon can be oriented in a particularly useful frame. Its cyclic lengths after a half-turn if necessary are (a+t,b,c+t,a,b+t,c), with nonnegative a,b,c,t, and dihedral symmetry permits sorting a>=b>=c. Closure of the directed sides gives the common signed difference t of alternating opposite lengths; rotations by 120 degrees and reflection permute the short lengths. Its vertices starting at the first side are

    (0,0), (a+t,0), (a+t,b), (a-c,b+c+t),
    (-c,b+c+t), (-c,c).

Its clipped rectangle has x0=a+c+t, y0=b+c+t, c0=c, d0=c+t. In particular x0>=y0>0 and c0+d0<=y0. If L is its area, then

    x0*y0 <= L <= 2*x0*y0,     y0 <= sqrt(L),     x0 <= 2n.     (2)

The last bound holds for every lattice-axis span of the stated parents. For each face choose this orientation using the reference; apply the same frame to the actual polygon. All congruent reference polygons have an identical canonical quadruple. The corresponding actual quadruples are integral, even though reference coordinates need not be integral. Two actual quadruples equal in their respective frames would give Euclidean congruent polygons, prohibited globally. This use of a separately chosen lattice-preserving frame for each tile does not change any area.

## 2. Exact cross-energy with a weak reference

For corresponding face vectors U_i=(x,y,c,d) and V_i=(x0,y0,c0,d0), let K_i=Q(U_i), L_i=Q(V_i). Define the polar form

    P(U,V)=x*y0+y*x0-c*c0-d*d0.

The four shape coordinates interpolate affinely as the skeleton vertices interpolate: an extremal slot for each of the six support functionals can be chosen from the fixed cyclic direction sequence. Along a face boundary each functional first increases and then decreases in its relevant cyclic order. Allowing some directed edges to shrink to zero makes extrema tied but never changes the validity of that slot. The interpolated boundary is weakly convex (directed edges stay nonnegative in the original cyclic order), and its signed area is the displayed quadratic Q. Cancellation of shared oriented shoelace edges gives total area V at every interpolation parameter, with the outer boundary unchanged in area. This argument needs no strict reference side lengths or extra assumption about intersections at intermediate times. In particular polarization gives

    sum_i P(U_i,V_i)=V=sum_i K_i=sum_i L_i.                 (3)

Here V=6n^2 or 2n^2 according to the parent.

The variables (s,w)=(x+y,(x-y,sqrt(2)c,sqrt(2)d)) identify Q with (s^2-||w||^2)/2. Each positive-area polygon has s>||w||. Ordinary Cauchy-Schwarz, and (sS-pq)^2-(s^2-p^2)(S^2-q^2)=(sq-Sp)^2 for p=||w||,q=||W||, show P>=sqrt(K_i L_i). Therefore

    sum_i [P(U_i,V_i)-sqrt(K_i L_i)]
       = (1/2) sum_i (sqrt(K_i)-sqrt(L_i))^2
       <= r D^2/(8A).                                    (4)

Set delta=D/A, k_i=K_i/L_i, alpha_i=P(U_i,V_i)/L_i and e_i=alpha_i-sqrt(k_i)>=0. Then sum e_i<=r delta^2/8. Call a label good if e_i<=delta^2. At least 7r/8 labels are good; for D=0 all are good.

## 3. Anisotropic stability of a good tile

Assume delta<=1/100. For one good label, temporarily drop i. Perform the Q-preserving boost

    (x,y,c,d) -> (lambda*x,y/lambda,c,d),
    lambda=sqrt(y0/x0).

The boosted reference has both widths w=sqrt(x0*y0). In Lorentz coordinates its time component is S=2w; by (2), S^2<=4L and the ratio of squared spatial to squared time norm is at most 1/2. Decompose U=alpha V+Z in the boosted variables, with P(Z,V)=0. Thus

    -Q(Z)=L(alpha^2-k)=L e(alpha+sqrt(k)) <=4L delta^2.

Indeed k lies in [1/(1+delta),1+delta], |sqrt(k)-1|<=delta and |alpha-1|<=delta+delta^2. Orthogonality gives z_s^2<=||z_spatial||^2/2; hence -Q(Z)>=||Z_Lorentz||^2/6 = ||Z_shape||^2/3. The boosted reference shape has squared norm at most 3w^2<=3L. Thus the boosted Euclidean shape-coordinate difference satisfies

    ||U_boost-V_boost|| <= sqrt(12L)*delta + 2sqrt(3L)*delta
                        <= 8 sqrt(L)*delta.

Undoing the boost and using (2) gives the following convenient explicit windows:

    |x-x0| <= 16 D/y0,       |y-y0| <= 16 D/x0,
    |c-c0|, |d-d0| <= 12 D/sqrt(A),
    y0/2 <= y <= 2y0,       0 <= c,d <= y.                (5)

For the relative y bound directly use |y-y0|<=8sqrt(2)y0 delta, and likewise for x. All constants above are valid for delta<=1/100. The benefit of the boost is that the y-window shrinks as x0 grows; it does not use a shape's ambient maximum diameter in all four coordinates.

## 4. Integer shape count in one reference window

Fix a reference congruence class. Equation (5) permits at most 1+32D/x0 integer y values, and at most 1+min(2y0,24D/sqrt(A)) integer values of each clip. Given y,c,d, the allowed x values lie in an interval of length D/(2y) by Q=2xy-c^2-d^2. Since y>=y0/2, there are at most 1+D/y0 such x. Noncongruence permits at most one good label per resulting tuple. Therefore the number N in this class is bounded by

    N <= (1+32D/x0)(1+D/y0)
          * (1+min(2y0,24D/sqrt(A)))^2.                   (6)

Put z=D/sqrt(A). If z<1/100, all three intervals for y,c,d have length less than one, because x0>=sqrt(A/2). Each permits at most one integer, not necessarily zero. Hence

    N <= 1+D/y0 <= 1+4nD/A,

using x0<=2n and x0*y0>=L/2>=A/2. Summing over s classes and using 2s<=r yields 7r/8<=s+4snD/A, hence 3r/8<=4snD/A. Since delta<=1/100 and V>=2n^2, rA>=n^2; consequently D>=3n/(32s). This also rules out D=0 with 2s<=r. More generally if D=0 all e_i=0 and the decomposition gives U_i=V_i in every frame, so *any* repeated reference shape is impossible.

Suppose now z>=1/100. For any class with a good label, y>=1 and y<=2y0 imply y0>=1/2. Thus 1+min(2y0,24z)=O(min(y0,z)). Also

    (1+32D/x0)(1+D/y0)=O(z^2+D/y0),

since x0>=y0 and x0*y0>=A/2, with the constant term absorbed using z>=1/100. The product in (6) is at most an absolute constant times

    z^4 + (D/y0) min(y0,z)^2
    <= z^4 + min(D*z, 4nD*z^2/A).

The first bound on the second term follows by splitting y0<=z and y0>=z; the second uses y0>=A/(4n). Summing the resulting uniform bound over classes, including empty classes, gives

    r <= C s [D^4/A^2 + min(D^2/sqrt(A), nD^3/A^2)]       (7)

with an absolute constant C. This counts genuine lattice shapes in each window, without any random area-residue hypothesis.

## 5. Elementary global capacity and elimination

For completeness the global band count needed here is elementary. For any integral shape in the sorted short-side form of Section 1 put h=b+c+t. Positive area gives h>=1; area K=t^2+2t(a+b+c)+2(ab+bc+ca) gives b^2<=K/2, c<=b and t^2<=K, so h<=3sqrt(B). At fixed h there are at most 3h^2 nonnegative integer triples (b,c,t). The area grows by 2h per unit increase of a. Thus the number of congruence classes of areas in [A,B] is at most

    sum_(1<=h<=3sqrt(B)) 3h^2(1+D/(2h))
      = O(B^(3/2)+D B).                                  (8)

In particular the total number of classes with area <=B is O(B^2). If D>A/100, B<101D, so V<=rB=O(B^3)=O(D^3), giving D>=c n^(2/3) without any reference assumption.

In the remaining case delta<=1/100, n^2<=rA and B<=7n^2/r. We have already handled z<1/100. Otherwise sqrt(B)<=101D, so (8) gives r<=C'DB and hence

    r^2 <= C'' D n^2.                                    (9)

By (7), either r<=2CsD^4/A^2, or both r<=2CsD^2/sqrt(A) and r<=2Cs nD^3/A^2.

* In the first branch, n^2<=rA implies r>=c n^4/(s D^4); (9) gives r<=C n sqrt(D). Elimination yields D^9>=c n^6/s^2.
* In the second branch, n^2<=rA gives r<=C s^2 D^4/n^2 and r>=c n^3/(s D^3). Elimination yields D^7>=c n^5/s^3.

Combining the small window, large relative defect, and both counting branches proves (1), with a single absolute constant after decreasing it if needed. No analytic divisor estimate or asymptotic threshold is required. In particular for fixed D and s, this rules out every sufficiently large n.

## 6. Concrete weak-grid class and consequence for the original question

The reference hypothesis includes arbitrary direction-preserving weak maps to equal m-by-l rectangle grids in a rhombus, with r=m*l. For an explicit diagonal-resolution family use x-axis grid supports X_(i,j) with i=0..m, j=0..l-1 and y-axis supports Y_(i,j) with i=0..m-1,j=0..l. Boundary supports are X_(0,j)=0, X_(m,j)=n, Y_(i,0)=0,Y_(i,l)=n. At any interior junction i,j suppose

    d_(i,j)=X_(i,j-1)-X_(i,j)
           =Y_(i-1,j)-Y_(i,j) >=0.

The two junction endpoints (X_(i,j),Y_(i-1,j)) and (X_(i,j-1),Y_(i,j)) are connected along the diagonal x+y constant; if d=0 this is a single four-way junction. For an actual valid convex tiling with this indexing, replace X_(i,j) by in/m and Y_(i,j) by jn/l; every horizontal, vertical and diagonal edge keeps its direction or collapses, and the outer sides remain fixed. This is exactly a weak reference with one congruence class, of area 2n^2/(ml), which belongs to the actual area band by averaging. Arbitrary patterns of missing diagonal edges need not have rotational/reflection covariance. For more general T-junction resolutions the same conclusion applies whenever the stated weak-reference compatibility is satisfied; no claim that every rectangular dissection has this compatibility is made.

For H(n) decomposed into its three natural rhombi with independent such weak-grid subdivisions, any rhombus containing two or more tiles satisfies (1) with s=1 and its own defect <=D. If none contains two tiles, the three rhombi are congruent, violating admissibility. Hence this entire construction class has D>=c n^(2/3).

A further useful restriction for the unrestricted question is that any bounded-D tiling admitting an area-band weak reference with at most r/2 shape classes must have s=Omega_D(n) for large n: if D is fixed, (8) gives r=O(B^(3/2)), so n^2<=rB=O(B^(5/2)) forces A to infinity; eventually delta<=1/100 and z<1/100, and the small-window inequality applies. Thus a large near-equal-area reference with many repeats cannot have sublinear shape diversity. The unrestricted Q10.2 still allows maps whose equal-area template has all or almost all distinct shapes, and maps lacking such a reference altogether. The present theorem does not prove boundedness or unboundedness in general.

## Evidence and relation to earlier work

[Lean scalar checks](../sims/WeakReference24.lean), exact compiled blob 85ff33f35798c46e129a690c212206f841ec492f, passed Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true. Eleven named declarations report only propext, Classical.choice and Quot.sound. These cover the canonical frame identity and product bounds, polarization, fixed-triple area step, Lorentz discriminant, thickness bound, and all three polynomial elimination gates. The real boost, geometric interpolation, and counting proof are analytic; no end-to-end formalization is claimed.

The earlier same-map moment and rotational-symmetry theorems use unbalanced shape energies; the new boost is chosen separately for every reference congruence class and counts an anisotropic integer window. It does not impose edge-to-edge, central symmetry, fixed piece count, bounded asymmetry, or a global automorphism. This is author-level partial work with independent review and external-priority assessment pending. No new original-solution count.
