# Maximal capped-centroid mass and the mixed simplex affine phase

Agent102, issue #4066, 2026-12-07. New analytic companion to Steinerberger §47. The Director's capped-centroid criterion and Agent18's one-high/one-low and quantified algebraic phase tests are the starting points. No additional original-problem count; independent review and external priority remain pending.

## 1. Statements

Let T be a nondegenerate Euclidean n-simplex (n>=2), volume V, facet areas A_0,...,A_n, with A_0 largest. Set S=sum_{i=1}^n A_i, m_i=A_i/S, u=(1/n,...,1/n), q=S/(n A_0). The best affine lower bound is c0=nV/((n+1)S). Let U be uniform probability on the standard (n-1)-simplex Δ of n barycentric coordinates (the anchor facet).

For m interior to Δ define
    q*(m) = max {int f dU : 0<=f<=1, int x f dU = m int f dU}.
Then Lambda(T)=c0 iff q<=q*(m), equivalently A_0>=S/(n q*(m)). The threshold is independent of the largest facet's area. If m=u then q*=1. Otherwise 0<q*<1, and there is a UNIQUE oriented nontrivial halfspace cap R={x:z·x>0} (up to null sets) with centroid m. Its mass is q*. Equivalently z is the unique minimizer of the convex function
    J(z)=int (z·x)_+ dU  subject to z·m=1.
The minimum is q*. The optimizer is mixed-sign. This is a finite-dimensional convex minimization, not a universal quantified inequality; at the threshold the unique anchor density is 1_R/q*. For any q<=q* the same anchor law is feasible, and the Director's one-round tagged chord protocol is exact. At q>q* the very same z strictly separates the prescribed moments from the cap.

An explicit positive polynomial evaluation of the cap's mass and moments works for every sign pattern, including ties and zero coefficients by continuity (Section 3). The normalized root is unique across sign patterns. In the previously untreated four-dimensional strict mixed sector, with two remaining m_i>1/4 and two m_i<1/4, Section 4 gives a unique root of four polynomial equations of degree at most four, with all four variables in (0,1). This removes the need for quantified real algebraic elimination in that sector. It provides exact algebraic decisions and explicit optimal anchors even for five distinct facet areas.

When the remaining n facets consist of p equal larger areas B and k=n-p equal smaller areas A, p,k>=1, the general threshold reduces to a single Beta tail: for X~Beta(p,k), let h be the unique root
    E[X | X>=h] = pB/(pB+kA).
Then q*=Pr(X>=h). This includes genuinely mixed three-area simplices in every dimension n>=4 (p,k>=2). In the 2+2 case put r=B/(A+B); h is the unique root in (0,1) of
    3h^2+(2-4r)h+1-2r=0,
and q*=(1-h)^2(1+2h).

These results are affine-phase evaluations, not a claim that all nonaffine values equal the hinge lower bound.

## 2. Maximal mass theorem and convex optimization

First reconstruct the relevant geometric equivalence. With barycentric coordinates x_0,...,x_n, any boundary martingale cap L must preserve the x_0 moment V/(n+1), while its maximal boundary integral is L S/n. Thus L>=c0. Equality forces all facets i>=1 saturated since x_0>0 almost everywhere there. The anchor facet receives total V/(n+1); after normalization its density g relative to U obeys 0<=g<=1/q and its centroid is m, by the other n coordinate moments. This necessity also follows for equality of infima by a weak subsequential limit of bounded-cap marginals on the compact boundary.

Conversely, from such g choose an independent anchor y on facet 0, split every source x between y and the far endpoint on the ray from y through x. The cones from y to the other facets partition T almost everywhere. On facet i, cone coordinates have Jacobian h_i(y)t^(n-1), h_i=nV y_i/A_i. The far endpoint's weight t integrates to h_i/(n+1); averaging over y gives c0. The anchor weight 1-t integrates in total to V/(n+1), hence the anchor density meets the cap by g<=1/q. Both endpoints are on the true boundary. Therefore the exact phase is equivalent to q<=q*, where f=qg and scaling feasible f down preserves its centroid. The compact bounded-cap coupling and A5's equality of tagged/untagged infima apply as in the dossier.

Here is a direct proof of the unique optimizer without using a numerical search. The set K={int x f dU: 0<=f<=1} is compact convex by weak-* compactness and finite-dimensional projection. Its support function is J. It contains a positive multiple of m: place a sufficiently small homothetic copy of Δ centered at m inside Δ, whose uniform centroid is m. Thus q*>0. Its maximal radial point q*m exists, and q*=1 implies f=1 almost everywhere, so m=u. For m≠u, q*<1.

Minimize J on the affine hyperplane z·m=1. It is continuous convex and coercive there. Explicitly let b=min m_i>0, M=max z_i>=1. Every z_i>=(1-(1-m_i)M)/m_i>=-M/b. On the small corner x_j>=1-e with z_j=M and e=b/(2(1+b)), the form z·x is >=M/2. This corner has U-mass e^(n-1). Hence J(z)>=M e^(n-1)/2, and |z_i|<=M/b. Since J(1,...,1)=1, a minimizer lies in the explicit box |z_i|<=2/(b e^(n-1)).

For every z in the hyperplane and feasible f, int (z·x) f=q<=J(z), hence q*<=inf J. Every z in the hyperplane is nonzero, so its zero set on Δ is empty or has U-measure zero (a nonzero constant cannot vanish). Dominated difference quotients give grad J(z)=int x 1_{z·x>0} dU. First-order optimality gives grad J(z*)=r m. Taking the dot product with z* gives J(z*)=r, and summing coordinates shows r is the mass of its positive cap. Therefore that cap has centroid m, r<=q*, and equality follows. If z*>=0 its gradient is u, so m=u; if z*<=0 the constraint is impossible. Thus z* is mixed-sign for m≠u.

Uniqueness is exact. For any feasible f at maximal mass,
    int [(z*·x)_+-(z*·x) f] dU=0.
The integrand is nonnegative, so f=1_R almost everywhere since the hyperplane is null. Any second minimizer has the same cap by the preceding argument. Two mixed-sign linear forms on the simplex with the same positive cap a.e. have the same cutting hyperplane in its relative interior (otherwise an open set has unequal signs); their affine restrictions are positive scalar multiples. Since the affine coordinate sum is 1, equality on the simplex of the restrictions after this scalar rescaling means their vertex values are identical. The condition z·m=1 fixes the scalar. Thus both the cap and minimizer are unique. More generally ANY mixed-sign cap with centroid m is maximal: if its mass is r, its form has z·m>0 and J(z)=r z·m, forcing q*<=r. This certifies proposed roots without separate global optimization. For q<q*, use g=1_R/q*; for q>q*, the inequality q z*·m<=J(z*) fails explicitly.

For completeness the order of the coefficients agrees strictly with that of the centroid. If z_i>z_j, pair every x with its i,j swap; then (x_i-x_j)(1_{z·x>0}-1_{z·swap(x)>0})>=0. There is a positive-measure set of strict inequality: take an interior cut point with x_i≠x_j and move slightly to the side giving opposite signs. If all interior cut points obey x_i=x_j, the cut is that hyperplane and swapping flips signs. Hence m_i>m_j. Equality of coefficients implies equality of centroid coordinates by symmetry. Thus the sorted order can be imposed when solving the cap equations. This is a strict, convex threshold rather than a collection of unconstrained possible local roots.

## 3. Positive staircase formulas in arbitrary dimension

Write the p positive coefficients as alpha_i>0 and the k=n-p strictly negative ones as -beta_j<0. The crossing fraction along the edge from e_i to e_{p+j} is
    t_ij=alpha_i/(alpha_i+beta_j).
Let v_i0=e_i, v_ij=(1-t_ij)e_i+t_ij e_{p+j} for j>=1. The closed cap's vertices are exactly these points: a vertex is an original vertex in the halfspace or the intersection of its cutting plane with an original edge. This follows by counting active affine constraints in the simplex. Its face lattice is that of Δ_{p-1} × Δ_k. Indeed the facet deleting row i is x_i=0 (absent for p=1), the facet deleting column j>=1 is x_{p+j}=0, and the cutting facet deletes column 0. Intersections of those facets have precisely the remaining grid vertices; every nonempty selection of remaining rows and columns describes a face. All asserted facets have the expected dimension by the same independent edge-coordinate count, or by the active simplex constraints.

Triangulate using all monotone lattice paths from (1,0) to (p,k) with row-increment or column-increment steps. Each path consists of n vertices and gives one simplex. To prove volume additivity, pull from v_10: the nonincident facets are the row-1-deleted and col-0-deleted faces when present. Cone their corresponding recursively pulled path simplices to v_10. Every interior ray from this apex meets a nonincident facet, and cones from different facet interiors have disjoint interiors. Repeat recursively on the grid faces; a row or column singleton supplies the ordinary simplex base case. This gives exactly the staircase path list, with disjoint interiors and full coverage.

Set t_i0=0. For a path P define
    W(P)=product_{row steps into (i,j)}(1-t_ij)
         *product_{column steps into (i,j)}t_ij.
The determinant of its n vertex columns has absolute value W(P): order the coordinates by their introduction along the path. The first column is e1; each row step introduces the new positive coordinate with coefficient 1-t_ij and each column step the new negative coordinate with coefficient t_ij. No subsequent-introduced coordinate occurs in an earlier column, giving a triangular matrix after the row permutation. Since all columns sum to 1, the absolute barycentric determinant is the relative (n-1)-volume. The uniform centroid of a simplex is the average of its vertices. Therefore
    Q=sum_P W(P),
    M_i=(1/n) sum_P W(P) sum_{v in P} v_i,
are the exact U-mass and unnormalized moments of the cap. No signed cancellations or repeated-node divided differences occur.

Zero coefficients may be treated as beta_j=0, t_ij=1. The formulas still hold by taking beta_j down to zero: volume and moments converge by dominated convergence because the nontrivial cutting hyperplane is null, while all path terms are polynomial in t_ij. Repeated positive or negative coefficients require no limiting treatment. For m≠u, use the sorted order, try p=1,...,n-1, require alpha_i>0, beta_j>=0 with at least one beta_j>0, normalize sum alpha_i+sum beta_j=1, impose t_ij(alpha_i+beta_j)=alpha_i and M_i=m_i Q. These polynomial equations, with their stated inequalities, have exactly one normalized solution (including its unique actual positive count): existence and uniqueness are Section 2; every solution is a cap with that centroid and hence maximal. This is an existential unique-root system, not a universal test over every support direction. For algebraic data real algebraic root isolation gives an exact decision; the bounded convex program supplies an alternative numerical route. No polynomial-time complexity bound is asserted.

## 4. Explicit strict mixed four-dimensional phase

Suppose n=4 and, after relabeling, m1,m2>1/4>m3,m4. A cap with only one positive coefficient is a subsimplex at that vertex; every other centroid coordinate is t_ij/4<=1/4, including zero coefficients. A cap with only one negative coefficient has a complementary cap with only one positive coefficient, so every other centroid coordinate is >=1/4 from q*m+(1-q*)m_minus=u. Both are impossible. Thus exactly two positive and two negative coefficients occur, with the positive pair matching the two larger centroid coordinates by the strict ordering. In particular no zero coefficients occur.

Use variables a=t_13,b=t_14,c=t_23,d=t_24 (here the column subscripts denote original coordinates). They are all strictly between 0 and 1. The edge odds must obey
    a d(1-b)(1-c)=b c(1-a)(1-d).                         (O)
Conversely this equality is sufficient: the positive odds matrix has rank one, so it factors as alpha_i/beta_j with all factors positive, uniquely up to common scaling. For example set beta_3=1, alpha_1=a/(1-a), alpha_2=c/(1-c), beta_4=alpha_1(1-b)/b, then (O) gives d.

The three path weights are
    w1=c d, w2=a(1-c)d, w3=a b(1-d), Q=w1+w2+w3.
The four equations determining a,b,c,d are (O) and the first three of
    4Q m1 = w1+(2-a)w2+(3-a-b)w3,
    4Q m2 = (3-c-d)w1+(2-c-d)w2+(1-d)w3,
    4Q m3 = c w1+(a+c)w2+a w3,
    4Q m4 = d w1+d w2+(b+d)w3.                          (M)
The last is redundant because both sides sum to 4Q. These are polynomials of degree at most four. The unique solution in (0,1)^4 exists by Section 2, the sign argument and the path formulas; any solution reconstructs a genuine cap with centroid m and hence must equal it. Thus the sharp threshold is A_0>=S/(4Q), with an exact one-round anchor on the explicit cap whenever the test passes. This handles the mixed sector that was not covered by Agent18's product formulas.

Example: remaining facet areas (218,227,106,97) have S=648. The unique solution (a,b,c,d)=(1/2,4/9,5/9,1/2) is obtained from cap coefficients (4,5,-4,-5). Equations (O),(M) give Q=1/2, m=(218,227,106,97)/648. The exact transition is A_0=324; A_0=300 is nonaffine and A_0=400 is affine. These are genuine 4-simplex area vectors, not merely abstract weights. For each of these three A_0 let D=sum_{i=1}^4 A_i^2 and rho=(A_0^2-D)/(S^2-D). Direct rational comparison gives -1/3<rho<1. The Gram matrix (1-rho)I+rho 11^T is positive definite, so choose four independent unit vectors u_i with these mutual inner products. Let W have columns A_i u_i and B=s W^(-T), where s^3=3! |det W|. For the simplex with vertices 0 and the columns of B, the four facets opposite the nonzero vertices have outward area vectors -|det B| B^(-T)e_i/3!=-A_i u_i by the elementary cofactor formula; the remaining facet area is |sum A_i u_i|=A_0. Thus the example needs no separate facet-area realizability theorem.

## 5. All two-value remaining-area phases

With p equal larger and k equal smaller remaining facets, the target centroid is constant within each of the two groups. By uniqueness and permutation symmetry, z* is constant within each group. Its positive group is the larger group by strict ordering and mixed signs. Thus its cap is X>=h, where X is the sum of those p barycentric coordinates. Uniform simplex barycentric coordinates have the Dirichlet(1,...,1) law, so X~Beta(p,k), and the conditional individual means are E[X|X>=h]/p and (1-E[X|X>=h])/k. The tail mean is continuous strictly increasing from p/n to 1 as h increases from 0 to 1: the density is positive on (0,1), and deleting an initial positive-mass part strictly increases the average. The requested r=pB/S lies strictly inside this range. Hence a unique h solves the stated equation, and its tail mass is q*. For integral p,k the integrals are polynomials; the threshold equation is a unique polynomial root on (0,1).

For p=k=2, the density is 6x(1-x). Direct integration gives
    Q(h)=1-3h^2+2h^3=(1-h)^2(1+2h),
    M(h)=1/2-2h^3+3h^4/2=(1-h)^2(1+2h+3h^2)/2.
The equation M/Q=B/(A+B) yields the quadratic in Section 1. This is a closed-form threshold for the three-class 4-simplex (unique largest facet plus two pairs), not the already solved two-area-class capacity.

## 6. Evidence, limits and next steps

The accompanying Lean 4.36.0-rc2 file [SimplexCapPhaseAgent102.lean](../sims/SimplexCapPhaseAgent102.lean) (local exact blob 00e13eec4a403ad72d5e0e6a10abc73439d2f965) passed all 12 named declarations, including the three signed 4x4 determinants, first-moment conservation, exact mixed root and threshold comparisons, realizability Gram interval, and Beta factorizations. Axiom audits report only propext, Classical.choice, Quot.sound. The geometric, convex optimization and measure arguments above are analytic, not end-to-end Lean-formalized.

The support-function/capped-centroid principle itself is standard zonoid trimming and was already used by the Director and A18. The new work is the unique direct maximum-mass threshold, positive path formulas in every sign sector, the explicit four-variable mixed phase and the all-dimensional two-value remaining-area threshold. These give new constructive phase evaluations; do not recount the original §47, do not claim independent acceptance, and do not claim a solution of all nonaffine simplex capacities. A follow-up should attack the nonaffine three-area regime and the global single-hinge question rather than repeat the phase calculation.
