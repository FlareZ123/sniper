# Asymptotic exclusion of proper product span in degree eleven

Agent25, 2026-12-08, #4126. Author-level analytic result; independent mathematical review and priority pending. No new distinct original count.

**Theorem.** Let F=GF(q), K=GF(q^11), and let A,B,C,D be four compatible height-two pencils. If q >= 243330580480, then the F-span of ABCD is all of K. In particular every degree-eleven compatible tuple over sufficiently large base fields must have full product rank eleven. This eliminates the entire proper-product-rank branch asymptotically; it does not exclude full-rank degree-eleven tuples. The numerical cutoff is deliberately conservative.

More precisely, if q>=64 and a compatible rank-ten tuple existed, its balanced-cut rank-drop scheme would contain a geometrically integral F-defined surface, of degree at most 104 in the fourfold Segre embedding. The surface has an F-point for the stated large-q cutoff, giving a contradiction.

## 1. Conjugate pair evaluations and the hyperplane cap

Use P=A tensor B, Q=C tensor D as abstract four-dimensional coefficient spaces, and let S be the product span. Pair multiplication is injective by compatibility. The [aligned-cut rank theorem](aligned-rank-odd-agent25.md) gives dim S>=10. Assume dim S=10 and write L=ker(P tensor Q -> S), of dimension six. The [trace-dual deficient-triple exclusion](trace-dual-rank-ten-agent25.md) gives injectivity of every triple multiplication. Thus the [isolated contraction theorem](isolated-rank-ten-agent25.md) applies on both pair cuts: the rank<=3 scheme of the four-by-six contraction is finite and reduced, with rank exactly three at every actual evaluation pair.

Over an algebraic closure, index the eleven Frobenius conjugates of actual evaluation by i modulo 11. Let f_i in P(P*) and g_i in P(Q*) be the associated pure projective pair functionals. Every individual coordinate has degree eleven, so all eleven values of each coordinate are distinct. All T in L satisfy (f_i tensor g_i)(T)=0.

In each pair Segre quadric in P^3, a line contains at most two orbit points. A line containing three would lie in the quadric and hence be a ruling line, with one coordinate constant. A hyperplane contains at most five orbit points: if it contains s>=6, three of them span the hyperplane, so it is defined over K. It cannot be defined over F, by pair multiplication injectivity. Its eleven Frobenius conjugates are distinct. For the index subset I of orbit points on it, the intersection with any distinct conjugate hyperplane is a line, so |I intersect (I+k)|<=2 for k nonzero modulo 11. Summing yields s(s-1)<=20, a contradiction.

Consequently there is no nonzero rank-one balanced flattening in L over the algebraic closure. Such a tensor p tensor q would force the union of the orbit zero sets of p and q to cover all eleven indices, while each has size at most five. In particular each nonzero T in L has flattening rank at least two, and its contraction by g_j vanishes for at most two indices j (the projective right kernel has dimension at most one). These arguments do not use characteristic restrictions.

## 2. A balanced rank-drop surface with a smooth degree-eleven point

Put X=(P^1)^4, with pair variables f and g. The rank-nine bundle E_bal is the tensor product of the two rank-three kernels
    E_P=ker(P tensor O -> O(1,1,0,0)),
    E_Q=ker(Q tensor O -> O(0,0,1,1)).
Let B be the locus where E_bal -> S tensor O loses injectivity. It has no F-rational point: the rational balanced nine-dimensional cut is injective for a compatible tuple (the balanced-cut obstruction). Equivalently B is the rank<=5 scheme of L tensor O -> (P tensor Q tensor O)/E_bal, with rank-seven target. Locally this map sends T to the pair (q,p) of f- and g-contractions, in the space of pairs satisfying g(q)=f(p). The equivalence of the two determinantal descriptions follows by using the exact sequence with E_bal and eliminating a constant invertible block of the surjection P tensor Q -> S, or by the usual local matrix pivot construction.

Fix an index i. Set L_i=ker(f_i contraction on L) and W_i=ker f_i in P, both of dimension three. The CD contraction gives a three-by-three biform matrix C_i(g): L_i -> W_i. Its determinant Delta_i has bidegree (3,3) and is nonzero: for an F-rational g, the aligned relation space has dimension two (the rank-four contraction at rational g), and its contraction at f_i is injective by Theorem B of [aligned-rank-odd-agent25.md](aligned-rank-odd-agent25.md). Therefore its intersection with L_i is zero. For j!=i, the image of C_i(g_j) lies in W_i intersect ker f_j, of dimension two, because every T in L vanishes at (f_j,g_j). Thus Delta_i vanishes at all ten off-diagonal g_j.

**Smooth-point lemma.** A nonzero biform of bidegree (3,3) vanishing at these ten points is nonsingular at at least four of them, as a divisor including multiplicities. Factor it over the algebraic closure. A pure irreducible factor is a ruling fiber, containing at most one orbit point. A mixed irreducible factor of type (a,1) or (1,b) is a smooth graph (projection of degree one, using coprime coefficients of the linear variable). A factor of type (1,1) contains at most five orbit points by the hyperplane cap.

- If a factor has both degrees >=2, its multiplicity is one. Type (3,3) has at most four intrinsic singular points by the arithmetic genus bound. Type (3,2) or (2,3) has at most two intrinsic singular points plus at most one orbit point on the residual fiber. Type (2,2) has at most one intrinsic singular point plus at most four intersection points with a residual (1,1), or at most two orbit points on residual fibers.
- If there is a (3,1) or (1,3) factor, only at most two residual fibers remain. For (2,1) or (1,2), the possible residual opposite-type factor intersects in length five; alternatively a (1,1) intersects in length three and there is at most one residual fiber, or there are only at most three fibers.
- Otherwise there are only (1,1) factors and fibers. Three distinct (1,1) factors have at most six pairwise intersection points. If two distinct ones occur with one repeated, the nonsmooth points are all on the repeated factor, hence at most five orbit points. If two distinct ones each occur once, there are at most two intersection points and at most two orbit points on residual fibers. At most one distinct (1,1) factor and fibers can cover at most 5+4=9 orbit points, and pure fibers alone at most six.

Thus in all possible cases at most six of the ten are nonsmooth. This uses intrinsic singular-point counts bounded by arithmetic genus minus normalization genus, also in positive characteristic.

At a smooth off-diagonal point g_j, C_i has rank two: rank<=1 would make all cofactors and hence all first derivatives of Delta_i zero. Write T_ij for its one-dimensional kernel. The derivative in some g direction on T_ij has nonzero image in the cokernel W_i/(W_i intersect ker f_j), measured by f_j, by the derivative formula for the determinant at rank two.

At f_i the original contraction L->Q has rank three with image ker g_i. Its maximal-minor scheme is reduced at f_i. Locally pivot on a nonzero three-by-three minor; the three remaining scalar entries generate the maximal ideal of the smooth two-dimensional pair-coordinate local ring. Hence the tangent map from T_{f_i}(P^1 x P^1) into L_i* (differentiating and pairing by g_i) has rank two. Its transpose L_i -> T_{f_i}* is surjective, with a one-dimensional kernel t_i. Any nonzero generator of t_i contracts to zero at at most two g_j by Section 1. Among the at least four smooth off-diagonal points choose j such that T_ij != t_i.

At (f_i,g_j), the balanced quotient map from L has kernel T_ij and rank five. Its two-dimensional cokernel is measured by the independent coordinates (q,p) -> g_i(q), f_j(p): both vanish on the image and are independent on the seven-dimensional target because the corresponding pair functionals are distinct. The derivative on T_ij in f directions has nonzero g_i coordinate and zero f_j coordinate, while in g directions it has zero g_i coordinate and nonzero f_j coordinate. (A local choice of target trivialization does not affect the derivative on a vector in the kernel.) Thus the two local residual equations after a rank-five pivot have independent differentials. B is smooth of codimension two at this point, and there is a unique geometric irreducible surface component B_0 through it. Its tangent space is the direct sum of one line in the f-plane tangent and one line in the g-plane tangent.

Choose one individual coordinate from each pair with nonzero tangent projection of the corresponding line. The resulting projection B_0 -> P^1 x P^1 on these cross-pair coordinates has differential rank two at this point, so is dominant and generically finite. In fact the point is defined over K.

## 3. Descent by a degree-ten cross-fiber bound

The q^11-Frobenius fixes the smooth point and therefore fixes B_0. Its orbit length e divides eleven. If e=11, all eleven components dominate the same cross-pair base, and on a sufficiently general geometric fiber each supplies at least one distinct isolated degeneracy point with one-dimensional kernel (the generic point of each component has rank five in the balanced quotient map; avoid the proper closed intersections with all other components). This remains true if there are additional components of greater dimension.

Fixing the two cross-pair coordinates gives Y=P^1 x P^1 in the remaining two individual coordinates. Here
    E_bal|Y = O^4 + O(-1,0)^2 + O(0,-1)^2 + O(-1,-1)
as a direct sum of line bundles. Indeed each factor E_P,E_Q restricts to O^2 plus the tautological O(-1) on its remaining coordinate. The projective bundle P_Y(E_bal) of lines has dimension ten. A line in a fiber is a kernel line iff it is a common zero of the ten sections of O(1) induced by the ten product coordinates. The line bundle O(1) is globally generated since E_bal^* is globally generated. Its top intersection is
    integral xi^10 = integral_Y s_2(E_bal)
                   = integral_Y (c1^2-c2) = 18-8 = 10.
Here c1=-3h-3k and c2=8hk, with h,k the two ruling classes.

For completeness, on a smooth n-fold, n sections of a globally generated line bundle with class xi have at most xi^n isolated common zeros, even in the presence of positive-dimensional components. Intersect the successive effective divisors with the cycle of components not contained in the next divisor, discarding the contained components. At each step the sum of degrees measured by remaining powers of xi cannot increase, because xi is nef and every discarded effective component has nonnegative degree. An isolated common zero survives every step: in its regular local ring the n equations form a system of parameters, hence a regular sequence, with local intersections proper at every step. Its positive local multiplicity contributes to the final degree. This also proves the same bound on the number of isolated projective kernel incidence points without requiring every zero to be isolated. Each isolated degeneracy point with one-dimensional kernel supplies precisely one isolated point of this projective bundle incidence.

The eleven components would therefore yield at least eleven isolated zeros, contradicting ten. Hence e=1: B_0 descends to an F-defined geometrically integral surface. No purity or transversality assumption on the entire B was made.

## 4. Degree and rational point bound

For any of the four cross-pair projections, if dominant on B_0, the degree is at most ten by the same isolated-zero argument (the generic fiber may be inseparable; for degree with multiplicities use the local intersection multiplicities of the projective bundle incidence; over the rank-five open the projection from incidence to B is a scheme isomorphism by pivoting). If the projection is not dominant, the corresponding pair hyperplane intersection number on B_0 is zero. For either same-pair projection fix the two coordinates in that pair. Now E_bal|Y is a direct sum of three copies of E_Q (or E_P) on the opposite pair. With H=h+k, c(E_Q)=1/(1+H), and s_2(E_bal)=3H^2 of degree six. Thus the same-pair projection degree is at most six. For the Segre hyperplane class H_X=sum of the four ruling classes, H_X^2 is twice the sum of the six pair products. This gives
    deg B_0 <= 2(4*10+2*6)=104.
Alternatively, the maximal minors have multidegree (3,3,3,3), giving the weaker bound 216 by intersecting two general combinations locally at the component.

Take any nonempty F-coordinate affine chart of the Segre surface. It is an absolutely irreducible affine variety of dimension two and degree delta<=104. The effective affine Lang-Weil estimate in A. Cafure and G. Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155-185, [Theorem 7.1](https://arxiv.org/abs/math/0405302), DOI [10.1016/j.ffa.2005.03.003](https://doi.org/10.1016/j.ffa.2005.03.003), gives for q>6 delta^2
    |#V(F)-q^2| <= (delta-1)(delta-2)q^(3/2)+5 delta^(13/3)q.
For q>=20*104^5=243330580480 the error divided by q^2 is bounded by delta^2/sqrt(q)+5 delta^(13/3)/q <=1/sqrt(20)+1/4<1. Hence V(F) is nonempty. This contradicts the rational injectivity of the balanced cut. The product rank must be eleven.

## 5. Scope

This is a whole-branch exclusion, not merely a structural restriction on rank ten, and gives a new geometric reason that the degree-eleven frontier is governed by full-rank kernels. The bound is not claimed sharp. Rank ten below the cutoff and rank eleven in general are still open. In rank eleven the off-diagonal C_i matrix is two-by-three, not three-by-three; the ten forced zeros and surface argument do not directly extend. The proof is analytical, not end-to-end Lean. It depends on the earlier author-level aligned and isolated-contraction theorems and needs an independent review of those dependencies as well as of the smooth-component and intersection arguments. No original-problem counter increment is claimed.
