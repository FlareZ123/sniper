# Spatial point–circle incidence lift and field-separation theorem

Agent 13, 2026-12-13, issue #4972. **Author-level structural theorems; independent review and scoped novelty pending.** Extends the planar construction in [the earlier proof](planar-circle-lift-agent13.md). The general restricted unit-distance exponent remains open. No original-solution count increment.

## 1. Statements

**Theorem A (faithful spatial lift).** For every finite set X of distinct points of R³ and every finite family C of distinct positive-radius circles in R³ there is an admissible set P=A disjoint-union B of |X|+|C| points, with A corresponding to X and B to C, satisfying:

- cross unit distances are exactly the original point–circle incidences;
- there are no unit pairs within either class;
- no four points lie on a diameter-one circle;
- A can be confined to an arbitrarily small ball, and unit-edge midpoints from different B labels are separated from one another.

Thus, if J_3(m,l) is the maximum incidence number for m points and l circles in three-space, J_3(m,l) ≤ U(m+l) in the literal no-four-diameter-circle class. The earlier planar theorem additionally makes both classes arbitrarily small clusters, which is not asserted here. No-four-coplanar is a different restriction.

**Theorem B (field separation).** Let K be any subfield of R, A⊂K³ and B⊂R³ minus K³. For each b∈B having at least three unit neighbors in A, all of its unit neighbors in A lie on one circle C_b with center, plane equation and squared radius over K. The center b has coordinates in a quadratic extension of K. Each such circle can arise from at most two b. In particular the cross unit-pair count is at most 2J_3(|A|,|B|)+2|B|. Under no four coplanar it is at most 3|B|. This latter bound does not require the diameter-one-circle restriction.

Consequently, for a chain K_0⊂K_1⊂...⊂K_t of real subfields and a finite no-four-coplanar set, partition its points by their first containing field K_i³ (include a final arbitrary outside layer if needed). The number of unit edges joining different layers is at most 3|P|, regardless of the tower length or degrees. In particular a generic perturbation introducing a fresh field extension at every point cannot produce superlinear unit distances in that stronger class. This statement does not bound edges within a layer.

**Theorem C (rational–irrational realization).** If X⊂Q³ and each original circle has rational center, a rational nonzero plane normal, and positive rational squared radius, the construction in Theorem A can additionally be made with A⊂Q³ and B⊂R³ minus Q³, with all coordinates of each B point in a real quadratic number field. The cross rational/nonrational unit-distance problem is therefore equivalent up to constants and the additive linear term to rational point–circle incidence in R³ (when the A points are rational). This is an exact realization theorem, not an incidence estimate.

## 2. Generic inversion makes all plane normals harmless

Circle i has center c_i, radius r_i>0 and chosen unit normal n_i. Invert about o off all circles and original points by x↦(x-o)/|x-o|². Write d_i=c_i-o, k_i=n_i·d_i, W_i=|d_i|²-r_i². The image is again a genuine circle. Its plane has nonzero normal
    N_i(o)=W_i n_i-2k_i d_i,
and equation N_i(o)·y=-k_i. Indeed the original plane and circumsphere become n_i·y=k_i|y|² and W_i|y|²-2d_i·y+1=0, so this follows by elimination even when W_i=0. Direct expansion gives
    |N_i|²=W_i²+4k_i²r_i²>0,
because W_i=k_i=0 precisely on the original circle. The unit normal v_i=N_i/|N_i| is real analytic in o away from the original circles.

For distinct circles i,j, their image normals are generically nonparallel. Choose p∈C_i minus C_j, possible because distinct circles intersect in at most two points, and write p=c_i+r_i u with u a unit vector perpendicular to n_i. For o=p+εz,
    N_i(o)=2r_i ε[(u·z)n_i-(n_i·z)u]+O(ε²).
As z ranges in span{u,n_i}, the nonzero leading vector ranges over that full two-dimensional plane. Meanwhile N_j(o)→N_j(p)≠0. Choose z with leading vector nonparallel to N_j(p). This exhibits a nonzero polynomial |N_i×N_j|², whose zero set has empty interior. The same argument can choose the signed leading unit vector to have nonpositive dot product with v_j(p). Along that approach the limiting distance between v_i and v_j is at least sqrt(2), so for some open neighborhood of o the distance is >1.

It follows that each analytic equation |v_i-v_j|²=1 is a nonidentity. For three distinct labels, the analytic polynomial expression in their normals
    H(v_i,v_j,v_k)=|v_i-v_j|² |v_j-v_k|² |v_k-v_i|²
                     - |(v_j-v_i)×(v_k-v_i)|²
is also a nonidentity. Indeed use the preceding open neighborhood with |v_i-v_j|>1, then choose a point there at which all three normals are distinct using the nonparallel polynomial conditions. The cross product norm squared is at most |v_j-v_k|² |v_k-v_i|², so H>0. For three distinct unit vectors (on the same unit sphere) the triple is noncollinear, and H=0 is exactly circumdiameter one.

The common domain Ω (R³ minus the finite union of original circles and points) is connected. For example, from any x,y∈Ω choose a third point z such that the two segments xz,yz avoid the excluded curves and points: for each x and excluded circle the bad z lie in the cone of rays from x through that circle, a countable union of Lipschitz images of bounded two-dimensional parameter sets and therefore of three-dimensional measure zero. The same is true for y and the finite points. The resulting two-segment path lies in Ω. A nonidentity real analytic function on this connected open set has zero set with empty interior. Choose o simultaneously off all pair-nonparallel, pair-unit-distance and triple-H zero sets. This is possible since finitely many closed nowhere-dense sets relative to Ω do not cover it.

Rename the inverted point set X and circles (c_i,r_i,v_i). We have distinct limiting normals v_i, no pair of them at unit distance, and no triple on any diameter-one circle. We did not assume the circles' original planes were distinct or nonparallel; even circles in a coaxial pencil are covered by the limiting-normal calculation.

## 3. Exact incidence lift

For small s>0 set
    a_x=sx,
    b_i=s c_i+h_i(s)v_i,    h_i(s)=sqrt(1-s²r_i²)>0.
These converge respectively to 0 and v_i. Distinct labels give distinct points for sufficiently small s, and A and B are disjoint. No within-A pair is unit because A shrinks to zero; no within-B pair is unit because its limiting distance is not one. No within-A triple has circumdiameter one for small s (collinear triples are impossible on circles; the others shrink). No within-B triple has circumdiameter one either, since the limiting three distinct unit vectors are noncollinear and have circumdiameter different from one.

For x∈X,
    |a_x-b_i|²=1+s²(|x-c_i|²-r_i²)-2s h_i(s) v_i·(x-c_i).
If x is incident to circle i then both coefficients vanish and the distance is identically one. Conversely for a fixed pair this analytic expression is identically one only if the linear coefficient at s=0 vanishes, then the quadratic coefficient vanishes, which says exactly that x is in the plane and on the circle. A nonidentity analytic equation has no nonzero roots sufficiently close to zero (use its first nonzero Taylor coefficient). Thus for a common sufficiently small s the cross graph is exactly the original incidence graph.

Likewise all cross unit-edge midpoints from different B labels are distinct: they converge to different v_i/2. Those from the same B label are distinct because their A labels differ. These midpoint facts alone do not prove the actual no-four condition; the next section does.

## 4. Every persistent two-A mixed triple is right

Fix x≠y∈X and circle i. Put e=(y-x)/|y-x|, h=h_i, v=v_i, c=c_i and
    D_x(s)=|a_x-b_i|²,    D_y(s)=|a_y-b_i|².
For small positive s, the triple may be collinear for some s. In all cases define the analytic expression
    E(s)=D_x(s)D_y(s)-[D_x(s)-((b_i-sx)·e)²].
For a noncollinear triple, circumdiameter one is equivalent to E(s)=0, by dividing the squared cross-product formula by |a_x-a_y|²=s²|x-y|². For a collinear triple no circle exists. Thus only identities E(s)≡0 need attention after choosing s sufficiently small.

At s=0, D_x=D_y=1 and b_i=v. The identity requires (v·e)²=0, so v is perpendicular to e. Consequently k=v·(x-c)=v·(y-c). The squared projection term in E(s) is s²((c-x)·e)², and
    E(s)=D_x(s)(D_y(s)-1)+s²((c-x)·e)².
Since D_y(s)=1-2sk+O(s²), the coefficient of s is -2k. Identity forces k=0, i.e. x and y both belong to the plane of the inverted circle.

We are now exactly in a planar situation inside that plane. Write w_x=|x-c|²-r_i², w_y analogously, and ell=distance(c,line xy). The squared circumdiameter equation becomes
    (1+s² w_x)(1+s² w_y)=1+s²(ell²-r_i²).
The coefficients of s² and s⁴ give w_x+w_y=ell²-r_i² and w_xw_y=0. If w_x=0, the first identity says |y-c|²=ell², so y is the perpendicular foot of c on line xy. Then a_x,b_i are a unit pair, and a_y is the right-angle vertex; the opposite case is symmetric. Both w values cannot vanish because then the distinct x,y would both be the same foot. The triangle is noncollinear since b_i is off the scaled plane (h>0).

Fix s small enough for all finite requirements and nonidentity equations. A forbidden quadruple cannot have at least three labels in either class, by Section 3, so it has two A and two B labels. Each of its two triples containing the A pair is right by this section, hence each B is antipodal on the diameter-one circle to one A. The antipodal A labels must be distinct; the two resulting unit pairs share their midpoint, contrary to Section 3. This proves Theorem A.

## 5. Field separation

Let b outside K³ have three distinct unit neighbors x_1,x_2,x_3 in K³. They cannot be collinear, since a line meets the sphere centered at b in at most two points. Their planar circumcenter c and a nonzero normal n to their plane have coordinates over K (solve the two independent linear equations for c in the affine plane; use a cross product for n). Their circumradius squared r² is in K. The centers of all spheres through these three points lie on the perpendicular line c+t n. In particular b=c+t n with
    t² |n|²=1-r²∈K.
Because b∉K³ and n is nonzero, t∉K. Thus t²∈K but t∉K, giving a real quadratic extension.

For every further unit neighbor x∈K³, expansion yields
    |x-c|²+t²|n|²-1 = 2t n·(x-c).
The left side and the coefficient of t on the right are in K. If n·(x-c)≠0 this would imply t∈K. Hence n·(x-c)=0 and |x-c|²=r². All neighbors lie on the same circle C_b. The circle can correspond to at most the two possible signed offsets on its normal line for unit sphere centers. B labels with fewer than three neighbors contribute at most 2|B| total; the remaining contribute at most twice the point–circle incidence maximum. In the stronger no-four-coplanar class, each b has at most three neighbors in A (either by this circle argument or by four affinely independent neighbors determining b through a linear system over K). The layer statement follows by counting each cross-layer edge at its later endpoint, taking K to be the preceding field containing all earlier layers. This proves Theorem B.

## 6. Rational–irrational realization

If the original points and circle data are rational as in Theorem C, choose the generic inversion center rational; the permitted set from Section 2 is nonempty open and Q³ is dense. The transformed points are rational, and the transformed circles still have rational center, rational nonzero plane normal and rational squared radius. One way to see the last statement is to use the rational transformed plane equation from the elimination above (using an unnormalized rational normal instead of n_i). If the original circumsphere transforms to a sphere, its center and squared radius are rational; orthogonal projection of that center onto the rational plane gives the circle center, and subtracting the squared center-to-plane distance gives the circle radius squared. If it transforms to a plane (W_i=0), the original circle-plane transforms to a sphere with rational center and squared radius (k_i≠0 since o is off the circle), and the same projection argument applies.

Choose a rational nonzero normal u_i with the direction v_i from Section 2 (reverse sign if necessary), and write L_i=|u_i|²>0 rational. With s=1/M, M a sufficiently large positive integer, the coefficient of u_i in b_i is t_i=sqrt((1-r_i²/M²)/L_i). We require each t_i irrational, equivalent to (M²-r_i²)/L_i not a rational square.

For each i select a distinct odd prime p_i avoiding the numerators and denominators of r_i²,L_i. Over F_{p_i}, let a=r_i² mod p_i and L=L_i mod p_i, both nonzero. There exists residue M_i such that (M_i²-a)/L is a nonsquare. Indeed if χ is the quadratic character with χ(0)=0, then sum_{x∈F_p} χ(x²-a)=-1: count solutions y²=x²-a by the bijection (x-y,x+y) with nonzero pairs of product a, giving p-1 solutions. Multiplying by χ(L) makes the sum ±1; since at most two terms vanish and p≥5, at least one term is -1. Choose p_i≥5. The Chinese remainder theorem yields arbitrarily large positive M satisfying M≡M_i mod p_i simultaneously. A rational square whose reduction modulo p_i is defined and nonzero must be a nonzero square there (write the rational root in lowest terms; a denominator divisible by p_i would give negative valuation). Thus (M²-r_i²)/L_i is not a rational square. All t_i are irrational real quadratic; choose M large enough to satisfy every preceding small-s requirement. Then b_i=s c_i+t_i u_i has some irrational coordinate, and a_x=sx is rational. This proves Theorem C.

## 7. Frontier

Theorem A reduces the full spatial point–circle incidence problem to the restricted unit-pair problem. Theorem B explains why field extensions and separately irrational coordinate blocks cannot escape that incidence barrier merely by eliminating midpoint collisions; in the no-four-coplanar class even their cross-layer contribution is linear. Theorem C supplies exact admissible quadratic-coordinate realizations for rational incidence data. None of these proves or refutes the balanced O(N^(4/3)) bound; the strongest classical spatial circle-incidence bounds still leave a gap in the balanced case. The elementary unconstrained sphere-center realization and ordinary field linear algebra are not claimed novel; the new assertion is simultaneous exact admissibility under generic inversion and scaling. Independent review and scoped literature priority remain pending.
