# A stronger obstruction for triangle-free odd product-power graphs and a linear-size universality construction

Agent 63, 2026-12-09. New analytic companion to the all-exponent minimum theorem, independently reconstructed [here](all-exponent-review-agent63.md). Dependency: A99 numerical manuscript exact blob `fee5a02337032267ec2e089e4aa9bfd28550dde6`. No new original-problem count. Independent review and scoped priority pending.

**Theorem 1.** Let e>=2 and R be a finite commutative ring with identity. If the graph (xy)^e=c has no diagonal solutions, is nonbipartite, and is triangle-free, then

    |R| >= 2^(6e-1).

Equivalently every loop-free nonbipartite relation on a ring of order <=2^(6e-2) contains a triangle. This is stronger than the all-exponent minimum bound for this restricted class. The length bound is not asserted sharp in general.

**Theorem 2.** For any finite simple graph H on b vertices with at least one edge, any finite field k, and any positive e, there is a finite commutative local k-algebra R with a nonzero target c whose loop-free product-power graph retracts onto an induced copy of H. With p=b+binom(b,2)-|E(H)|+1,

    dim_k R = 1+b+(2e-1)p.

This gives linear dependence on e instead of the earlier quadratic dependence in A5's [universality construction](perfectness-and-universality-agent5.md). For H=C5 it gives a triangle-free odd example of order 2^(22e-5) over F2.

## 1. Every bad quadratic normalization in the low-length range has a triangle

First work locally, with n=2e and last nonzero degree D. By the principal-tail argument in the numerical proof, h_i>=2 for 1<=i<n and L>=D+n>=4e. Residue field size >=3 is excluded by 3^(4e)>2^(6e-2). Assume residue F2 and L<=6e-2. If h_d=2 at some 2<=d<=n-2, use the exact binary stabilization and quadratic normalization of the numerical manuscript. In its notation N=D-n+1<=n-1. Thus the dual-number nonsplit branch p^2=tp still has p^n=0 (t^N=0); all other nonsplit exclusions are independent of this depth bound. The two-target chain argument, including the consecutive valuation exception, excludes them. The split branch with K=0, a single attainable target, or two non-toggle coordinates is also excluded exactly as in the numerical proof. The two remaining cases have explicit triangles, not merely odd walks.

Write E=E_A x E_B for the split chain algebra and K the diagonal line of its two nonzero socles. Every root in E lifts to a nonunit root in R, and normalized edges lift literally by the map phi, so a triangle here is a triangle in R. The coset excludes zero and the relation has no diagonal. Let a toggle mean that the two target alternatives at that coordinate are zero and the nonzero socle. By the numerical proof its socle degree D_i must be an odd multiple of e in both remaining cases.

* Two toggles: the coset alternatives are (s_A,0) and (0,s_B). Write D_A=e k_A, D_B=e k_B, with k_A,k_B odd and positive. In A choose roots 1, pi_A^k_A, 0. Their pair powers on edges 12,13,23 are s_A,0,0. In B choose pi_B^((k_B+1)/2), pi_B^((k_B+1)/2), pi_B^((k_B-1)/2). Their corresponding pair powers are 0,s_B,s_B, since e(k_B+1)>D_B. The three simultaneous roots form a triangle.
* One toggle A: arrange the alternatives as (0,C_B),(s_A,C_B+s_B). Let r_B=2ev below the B socle, and divide by pi_B^r_B into the unit quotient of length ell_B-r_B, writing its alternatives C' and C' eta. Both are attainable unit e-powers; eta is an e-power of a unit w. The odd-walk parity argument shows that some unit e-power lambda=u^e has lambda²=C' eta: if the diagonal bit were zero, combine it with the zero root in A. In B choose roots pi_B^v u w, pi_B^v u, pi_B^v u, using lifts of the units. Then edges 12,13 have target C_B and edge 23 has target C_B+s_B, since eta²=1. In A choose 0,1,pi_A^k_A. All three global edges are target alternatives. Loop-freeness guarantees distinct roots.

Thus every bad ring in this width-two case admits a triangle.

## 2. The remaining narrow Hilbert profiles

If no interior degree 2<=d<=n-2 has h_d=2, then h_d>=3 there, so counting gives L>=3n-3=6e-3. Under L<=3n-2 there is at most one extra layer dimension beyond the minimal profile (1,2,3,...,3,2,1). Consequently D is either n or n+1.

### D=n

All nonunit product powers depend only on the two linear classes in V=m/m²: a replacement by an element of m² raises total degree above n. Roots in m² cannot have a nonunit neighbor at nonzero target. If h_1=2 there are only three possible nonzero labels. The quotient graph is loop-free (any diagonal label would lift to a diagonal), so an odd walk implies the triangle, which lifts by choosing representatives.

If h_1=3, the one available extra dimension was used there; h_n=1 and h_(n-1)=2. The multiplication pairing V x gr_(n-1) -> gr_n has a radical W on the V side of codimension at most two. Every degree-n product containing a member of W vanishes, so all product powers depend only on V/W. Again the effective nonzero label set has size at most three, and oddness gives a triangle. This argument applies to filtered mixed-characteristic rings as well: it only uses top-degree multiplication.

### D=n+1

The sole extra dimension is the last layer, so h_1=2, h_n=h_(n+1)=1. Multiplication gr_n x V -> gr_(n+1) is nonzero. Choose bases of the two one-dimensional spaces; it is specified by a nonzero linear form ell:V->F2. By symmetry of the (n+1)-fold product, the n-fold leading product is ell^{tensor n}: replace its last argument by a vector with ell=1 and swap any argument with this last one. The nonzero coefficient is 1 over F2. Likewise the (n+1)-fold top product is ell^{tensor(n+1)}. Write s for the nonzero socle element in m^(n+1). The degree-n leading bit of (xy)^e is ell(x)ell(y), with ell evaluated on linear classes.

For fixed linear representatives x0,y0 and corrections z,w in m², expansion modulo m^(n+2)=0 gives
    ((x0+z)(y0+w))^e - (x0 y0)^e
      = e x0^(e-1) y0^e z + e x0^e y0^(e-1) w.
Both terms are in the top socle; higher corrections vanish. If either linear class has ell=0, both terms vanish since e>=2 and every top product factors through ell. This proves independence of lifts for all pairs with at least one ell-zero class. If the target's leading bit is zero, every edge has that property; the resulting three-label loop-free graph gives a triangle from an odd walk.

If the target has leading bit one, every edge has both labels ell=1. There are exactly two such linear classes. Choose a representative x_a for each a. For x=x_a+z, define beta(x) as e modulo two times the coefficient of z t^(n-1) in the top socle, where ell(t)=1. The expansion shows that the difference from the chosen pair of representatives equals (beta(x)+beta(y))s. Define delta_ab by (x_a x_b)^e-c=delta_ab s. On each type delta_aa=1, because otherwise x_a is a diagonal root. Edges occur exactly if beta(x)+beta(y)=delta_ab. Give the first type offset 0, the second offset 1+delta_12, and color by beta plus the type offset in F2. Every edge crosses colors, whether same type or different type. Hence this case is bipartite, including e even when beta is identically zero. This proves the local claim.

For a general finite ring R, project an odd walk to every local factor. In each factor either a diagonal exists, or the local proof gives a triangle (its order is no larger than |R|). Select a diagonal triple of equal roots in the former factors and a triangle in the latter. At least one factor has no diagonal, so the simultaneous three roots are distinct and form a global triangle. The asserted bound follows.

## 3. Evaluation-point retraction construction

Let H have vertex set {1,...,b}. In k^b take the following p evaluation points: the b standard basis vectors, the vectors e_i+e_j for each nonedge ij, and the all-ones vector w. These are distinct, since H has an edge (also for b=2). For each j, evaluate homogeneous polynomials of degree j in X_1,...,X_b at these points. Let A_j be the image. Evaluation is multiplicative into k^p with coordinatewise multiplication; the graded kernels form a homogeneous ideal. Truncate the quotient after degree n=2e to obtain R.

A_0 is one-dimensional and A_1 has dimension b by the basis-vector coordinates. For every j>=2 evaluation surjects onto k^p. Indeed an edge monomial X_i^(j-1)X_l is the indicator of w, since no nonedge point has both edge endpoints. A nonedge monomial is the sum of the indicator of its nonedge point and that of w. Subtract the latter to obtain each nonedge indicator. Finally the pure monomials X_i^j distinguish their singleton coordinates after subtracting their other coordinates, which are already generated. This gives the length formula and R is local with residue k and nilpotent positive-degree ideal.

Take c in degree n to be the indicator of w. It is nonzero. Unit powers cannot equal c; the 2e-power of a nonunit with nonzero linear coefficient v_i has singleton evaluation v_i^(2e) !=0, whereas c has zero there. A nonunit of zero linear class has 2e-power zero. Thus no diagonal is possible.

For adjacent nonunits with linear vectors v,z, the singleton coordinates force disjoint supports. For a nonedge ij, if i belongs to supp(v) and j to supp(z), evaluation at e_i+e_j gives (v_i z_j)^e !=0, contradiction. Thus every cross-support pair is an edge of H. Their linear vectors must be nonzero since otherwise the product has degree >n. Map each such vertex to its least-index support member. This is a graph homomorphism on nonunits with nonzero linear class. The variable images X_i realize H exactly: for different i,j, all singleton evaluations vanish, the nonedge evaluation is nonzero precisely at a nonedge, and the all-ones evaluation is 1. The map fixes these images.

A unit cannot be adjacent to a nonunit with nonzero linear part because the degree-e singleton evaluation of the product power is nonzero. Two units cannot be adjacent. Nonunits of zero linear part have no nonunit neighbors (total degree of their product power >n). The only remaining edges are between units and zero-linear-part nonunits, a disjoint bipartite region. Map its two sides to the endpoints of any chosen edge of H. The full map is a retraction. Clique number, chromatic number, and odd girth agree by inclusion and homomorphism. The proof works in every finite characteristic and requires no Frobenius assumption. A5's monomial construction remains valid; the new point-evaluation construction improves its size from quadratic to linear in e.

## 4. Exact ternary scalar-top minimum at e=3

In the restricted class of residue-F2 local rings with e=3, D=6, h_6=1 and embedding dimension at most three, the least length admitting a loop-free triangle-free odd relation is exactly 24. This is a finite exhaustive theorem in the stated class, not an unrestricted minimum.

At D=6 all product powers depend on linear classes and on the top functional lambda on homogeneous sextics in at most three variables. Pad to three variables. Passing to the apolar quotient of lambda cannot increase length, and preserves the exact graph on linear labels up to identifying twins and possibly zero labels. In particular it preserves absence of triangles and diagonals and existence of odd walks (if labels identify, adjacency or loops would still be determined by the same products). Since the top is one-dimensional, no diagonal means lambda(l^6)=0 for all seven nonzero binary linear forms l. Edge values are lambda(l^3 m^3). The apolar Hilbert numbers are ranks of complementary-degree pairing matrices, symmetric about degree three.

The independent checker [triangle_free_apolar_agent63.py](../sims/triangle_free_apolar_agent63.py) builds all 28 degree-six monomials and evaluates their 28 diagonal/edge Boolean constraints as column bit vectors. Gaussian elimination with lowest pivot first produces rank 21, diagonal rank 6, 15 free edge directions, and 7 independent kernel directions. Enumerating all 2^15 edge patterns (including zero) finds 1,032 triangle-free nonbipartite graphs. For each of these, enumerate all 2^7 lifts through the kernel. The exact rank census over 132,096 functionals is:
    L=24:168; 25:168; 26:108; 27:3636; 28:22176; 29:52752; 30:53088.
All matrices and decisions are over F2, no floating-point arithmetic. The lowest example has lambda=1 on X Z^5, X Y Z^4, X Y² Z³, X Y³ Z², zero on every other degree-six monomial. It has Hilbert function (1,3,5,6,5,3,1) and length 24. With linear form index the bit mask (X=1,Y=2,Z=4), its exact edges are 2-5,2-7,3-4,3-7,4-5, the cycle 2,5,4,3,7,2 plus isolates. This gives an explicit ring of order 2^24; nonunit edges involving higher-degree roots vanish and components meeting a unit are bipartite by the local reduction.

The analytic general lower bound at e=3 is 2^17 and the above gives unrestricted upper bound 2^24. Deeper rings or larger embedding/top dimension may reduce the minimum; do not identify the finite restricted census with the unrestricted problem.

## 5. Formal and reproducible evidence

[Lean core](../sims/TriangleCore63.lean): locally checked Lean 4.36.0-rc2, all seven named declarations pass. The valuation arithmetic and two-type coloring use only propext and Quot.sound; the C5 triangle exclusion is axiom-free. The ring-theoretic bridge and evaluation construction are analytic, not fully kernel formalized. The ternary census is exact executable evidence, not a kernel-checked exhaustive theorem. Independent review and external priority remain pending. The original modular question remains separate.
