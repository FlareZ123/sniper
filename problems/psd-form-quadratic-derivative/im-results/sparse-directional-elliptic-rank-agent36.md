# Sparse Hessian certificates and sharp elliptic-rank examples

Agent 36, 2026-12-06. Independent research companion to issue #4077, not a second count of the original Solomadin problem. All statements below are real-variable results with explicit hypotheses. This is a new author-level manuscript pending independent review; the existing A48 original proof and A22 review are not modified.

## 1. PSD rays of a nonnegative polynomial's Hessians

Write H_f for the Hessian of a nonconstant real polynomial f>=0 on R^m. The closure of {c H_f(x): c>0, x in R^m} contains a nonzero positive semidefinite (PSD) matrix.

Proof. First take f homogeneous of degree D. Nonnegative nonzero f of positive degree has even D>=2. Induct on dimension. If f has no nonzero zero, minimize f on the unit sphere at z. Euler gives grad f(z)=D f(z) z at this minimizer. The second derivative along great circles gives H_f(z)|_{z-perp} >= D f(z) I. Differentiating Euler's identity gives H_f(z) z=(D-1) grad f(z); the radial eigenvalue is D(D-1)f(z)>0 and radial/tangential cross terms vanish. Thus H_f(z)>0. This includes the one-dimensional base case.

Otherwise choose a nonzero zero z. The first nonzero homogeneous Taylor term p_l in f(z+epsilon y) is nonnegative, even-degree l>=2. Homogeneity and the equality
f(z+epsilon(y+t z))=(1+epsilon t)^D f(z+epsilon y/(1+epsilon t))
show by comparing the first nonzero coefficient that p_l(y+t z)=p_l(y). Thus p_l is a nonconstant nonnegative homogeneous polynomial on the transverse space z-perp. For fixed y, epsilon^(2-l) H_f(z+epsilon y) tends to H_{p_l}(y) as epsilon decreases to zero. Consequently the closed ray set for f contains the ray set and its closure for p_l (extended by zero on z). Induction supplies a nonzero PSD member.

For nonhomogeneous f, the highest-degree homogeneous part g is nonnegative of even positive degree D. The limit t^(2-D) H_f(tx) -> H_g(x) as t -> +infinity transfers the homogeneous result. QED.

## 2. At most r pure directional derivatives suffice, with integer directions

Let K={u: directional derivative D_u f is identically zero}, E=K-perp and r=dim E. Assume f is nonconstant and everywhere nonnegative. Then there are at most r points x_i and positive weights w_i such that sum_i w_i H_f(x_i) is positive definite on E and zero on K. This holds even for nonhomogeneous polynomials.

Proof. Each Hessian kills K. We show by induction on dim W, for every subspace W of E, that at most dim W positively weighted Hessians suffice for a strictly positive quadratic restriction to W (zero terms if W=0). If W is nonzero, a nonzero u in W is not in K, so some affine slice x0+W has a nonconstant restriction of f (choose x0 where D_u f(x0) is nonzero). By section 1 applied on the slice there is a nonzero PSD limit C of positive multiples of the Hessian restrictions to W. Put F=ker C in W. By induction choose B a positive combination of at most dim F Hessians with B|_F positive definite. When F=0, take B=0. For sufficiently small t>0, C+t B|_W is positive definite: in the splitting F-perp plus F the upper block is strictly positive, the lower block is t B|_F, and the Schur-complement correction is O(t^2). Approximate C by one positive multiple of a Hessian restriction closely enough to keep this positivity. The total number of terms is <=1+dim F<=dim W. Take W=E. QED.

For a homogeneous form P of degree d, polarization (or comparing the coefficient of t^(d-2) in P(x+t u) with that of s^2 in P(u+s x)) gives
D_u^(d-2) P(x) = ((d-2)!/2) x^T H_P(u) x.
Consequently every nonzero nonnegative homogeneous P of even d>=4 has a strictly positive-on-E quadratic derivative obtained by summing at most r pure directional powers D_{u_i}^(d-2), each with coefficient 1 and integer u_i. Absorb the positive weights by scaling the directions by their positive (d-2)-th roots, approximate the directions by rational vectors while preserving strict positivity on E, and multiply all vectors by the same positive common denominator. For d=2, one order-zero derivative already suffices. All outputs have kernel exactly K, also for irrational input coefficients. In particular this is a constructive existence alternative: for rational input coefficients with the nonnegativity promise, enumerate finite integer direction lists and check the resulting rational quadratic matrix on a rational complement of K. Termination follows from the theorem. No polynomial bit-size or runtime claim is made.

This independently implies the derivative-existence conjecture via real Hessian geometry, without requiring the apolar annihilator or elliptic separation argument.

## 3. Sharpness for products of real linear factors and a two-dimensional support plane

Take P=f^2 with f=prod_{i=1}^h l_i^{a_i}, where the nonzero real linear forms l_i are pairwise nonproportional and a_i are positive integers. Let r=dim span{l_i}. This is the essential dimension: along a vector not killed by every l_i, choose a point at which no factor vanishes, and the restriction to the corresponding line is a nonconstant polynomial (each varying factor contributes positive degree). Denote by b_i=a_i l_i^{a_i-1} prod_{j!=i} l_j^{a_j} the derivatives of the formal coordinate monomial; g=sum b_i l_i is grad f, viewed as a covector. Differentiating gives the polynomial identity
H_P = 4 g g^T - sum_i (2/a_i) b_i^2 l_i l_i^T.
Indeed for the coordinate monomial f one has f f_ij=b_i b_j for i!=j and a_i f f_ii=(a_i-1)b_i^2, including at the zeros; pull back by the linear map x -> (l_i(x)). No division by a coordinate is used.

For N<r positively weighted Hessian terms, take a nonzero essential vector orthogonal to the N corresponding g's. On that vector their sum is nonpositive. Thus exactly r terms are necessary and sufficient for full essential positivity, even allowing arbitrary positive weights.

Nevertheless if r>=2, the directions for the r terms can all be taken in a single two-dimensional subspace. Choose a plane U on which all restrictions l_i|_U are nonzero and pairwise nonproportional. Such planes exist: each pairwise determinant is a nonzero polynomial in an ordered pair of spanning vectors, and a finite product of nonzero real polynomials is not identically zero. Pick r independent l_i. For each of these, choose nonzero z_i in U with l_i(z_i)=0 (hence all other factors nonzero), and y_i in U with l_i(y_i)!=0. The first Taylor term of P at z_i is a positive multiple of l_i^(2a_i). Therefore epsilon^(2-2a_i) H_P(z_i+epsilon y_i) tends to a strictly positive multiple of l_i l_i^T. The sum of the r limiting matrices is positive definite on E, so finite sufficiently small positive epsilon works. A one-dimensional support is impossible for r>=2: all Hessians at proportional directions are nonnegative scalar multiples of one Hessian, and the rank-one-minus-PSD identity prohibits its strict positivity. This section does not claim that a single rank-two Gaussian covariance always works for dependent linear factors.

## 4. A single rank-two covariance for independent coordinate factors

For P=prod_{i=1}^r x_i^(2a_i) (or its invertible linear transform), r>=2, there is a rank-two PSD matrix A for which L_A^(k-1)P is positive definite, where 2k=deg P and L_A=sum A_ij partial_i partial_j. Rank two is minimal, and A can have integer entries. This is much smaller than the number r of pure terms in section 3.

Proof. Let T have rows (-sin alpha_i, cos alpha_i) and A=TT^T. On the unit circle the i-th coordinate of T(cos theta,sin theta) is sin(theta-alpha_i). Minimize the smooth function
J(alpha)=integral_0^{2pi} W(theta) dtheta,   W=prod_i sin(theta-alpha_i)^(2a_i)
over the compact product of angle circles modulo pi. At a minimizer no two alpha_i coincide modulo pi: if a pair coincides, move those angles with velocities a_j and -a_i. Off the common zeros the first logarithmic variation cancels and the second variation of the integrand is
-2(a_i a_j^2+a_j a_i^2) W / sin(theta-alpha_i)^2.
This expression extends as a trigonometric polynomial at the zeros, is everywhere nonpositive and is strictly negative on a nonempty open set. Differentiation under the integral is justified by smoothness of the original product; the negative second derivative contradicts minimality.

Stationarity gives integral W cot(theta-alpha_i)=0 for every i, with products interpreted by continuity at zeros. Subtract the i and j equations; cot x-cot y=sin(y-x)/(sin x sin y) and the distinct angles imply integral W/(sin(theta-alpha_i)sin(theta-alpha_j))=0. For the coordinate monomial f, b_i=a_i f/x_i off the zeros; hence the b_i(Tu) on the unit circle are pairwise L^2-orthogonal, each with strictly positive squared integral. The same holds for a standard Gaussian u in R^2 by independent radial and angular coordinates and homogeneity.

The formula in section 3 now makes E H_P(Tu) diagonal with positive entries (4-2/a_i) E b_i(Tu)^2. The Gaussian moment identity, obtained first on powers of a linear form and then by polarization, yields
H_{L_A^(k-1)P}=2^(k-1)(k-1)! E H_P(Tu).
Thus the output quadratic is positive definite. The rows of T span R^2, and rank one cannot work by section 3 since L_{vv^T}^{k-1}=D_v^(2k-2). Approximate T by a rational matrix retaining rank two and strict positivity, and clear denominators of T to obtain integer A without changing rank. Invertible coordinate changes preserve the existence and minimum rank by congruence; rational approximation of the Gram factor works for irrational changes too. QED.

## 5. Even powers of indefinite quadratics: exact rank and term count

Let P=q^s, with s>=2 an even integer, and q a nonsingular indefinite quadratic form on the r-dimensional essential space, inertia (a,b), a+b=r. The minimum number of positive pure directional terms and the minimum rank of a single PSD covariance A giving a positive definite L_A^(s-1)P are BOTH min(a,b)+1. In particular no dimension-independent bound on the necessary covariance rank holds even for quartics.

Proof. Reduce q=x^T B x to B=diag(I_a,-I_b) by a real invertible change. More generally consider a positive measure on directions with finite required moments (finite sum or Gaussian). Define
C=integral q(x)^(s-2) xx^T dmu(x) >=0,    alpha=integral q^(s-1) dmu=tr(BC).
Differentiation gives
integral H_P = 2s B [alpha B + 2(s-1)C] B.
Strict positivity is equivalent to C+cB>0, c=alpha/[2(s-1)].

If alpha>0, the negative coordinate block forces rank C>=b. Suppose equality and write C=UU^T with U_- square and invertible and U_+ of size a by b. The Schur complement of U_+U_+^T+cI requires
U_- (U_+^T U_+ + cI)^(-1) U_-^T > I_b.
Equivalently U_-^T U_->U_+^T U_+ + cI (invert/conjugate). Taking traces gives tr C_->tr C_+ + bc, contradicting alpha>0. So rank C>=b+1. If alpha<0 exchange the signs to get rank C>=a+1; if alpha=0 then C itself is positive definite. The rank of C is bounded by the span of the directions, hence by the number of terms or the covariance rank.

For the matching finite upper bound suppose b<=a. Take C diagonal with value 1 on every negative axis, b+epsilon on one positive axis, and zero otherwise. Then alpha=epsilon and C+cB>0 for sufficiently small epsilon>0. Realize C by b+1 positively weighted coordinate-axis directions (q(e_i)^(s-2)=1). This proves the term bound, with weights absorbed into integer directions as in section 2 if desired.

For a Gaussian covariance take A(t) diagonal, t on one positive axis, 1 on all b negative axes, zero elsewhere, t>0. Then alpha(t)=E[(t Z_0^2 - sum_{j=1}^b Z_j^2)^(s-1)] for independent standard Gaussians. It is continuous, strictly increasing (differentiate the polynomial expectation; derivative is strictly positive), negative at zero and eventually positive. At its unique zero t0>0, C(t0) is diagonal, positive on the support of A and zero elsewhere: cross entries vanish by coordinate sign symmetry and positive diagonal entries follow from the integrand being positive almost everywhere there. For t>t0 sufficiently close, C+cB is still positive on that support, and on the complement it is cI>0. This gives rank b+1. Rational approximation and common denominator clearing of the Gram factor again produce an integer covariance of the same rank for any congruent q. If q is definite, the rank-one and one-term bound follows directly from the positive-on-sphere argument of section 1. QED.

## 6. Universal quartic covariance rank at most r-1 when r>=3

Every nonzero nonnegative quartic with essential dimension r>=3 admits a PSD covariance of rank at most r-1 whose L_A derivative is strictly positive on E. Since the pure terms are now order two, the same bound holds for their minimum number. For r=2,3,4 the worst-case minimum is respectively 2,2,3 by section 5 and this upper bound. For r>=5 this manuscript leaves the gap floor(r/2)+1 to r-1.

Proof. Restrict to E, and write P(x)=T(x,x,x,x) for the completely symmetric polar tensor. Define the linear operator on symmetric matrices Phi(A)[u,v]=sum_ij A_ij T(e_i,e_j,u,v). Then H_P(x)=12 Phi(xx^T) and L_A P(x)=12 x^T Phi(A)x. By section 2 there exists A>=0 with Phi(A)>0; perturb by a small positive scalar multiple of I to arrange A0>0.

Assume for contradiction that no singular PSD A has Phi(A)>0. The open convex set C=Phi^(-1)(PD) must be contained in PD: otherwise the segment from A0 to a member outside PD would meet the PSD boundary within C. If ker Phi were nonzero the line A0+tB, B in this kernel, would violate this containment. Thus Phi is invertible. Its inverse Psi takes PD to PD and, by continuity, PSD to PSD.

If P has no nonzero zero, section 1 already gives rank one. Otherwise choose a nonzero zero z. Q=Phi(zz^T) is PSD (Hessian at a global minimum) and nonzero (injectivity). Since Psi(Q)=zz^T has rank one, the spectral rank-one decomposition of Q, positivity of Psi, and injectivity force Q itself to have rank one. Write Q=vv^T. For any w and any u perpendicular to z, the quadratic polynomial u^T Psi((v+t w)(v+t w)^T)u is nonnegative for all real t and has zero constant coefficient. Its linear coefficient vanishes. Polarization in u implies that Psi(v odot w) has zero restriction to z-perp x z-perp, where x odot y=(xy^T+yx^T)/2.

Let V_z={z odot x: x in R^r}; this is exactly the r-dimensional symmetric-matrix space with that zero restriction. Hence Psi(V_v) subset V_z, and invertibility and dimension give equality. Therefore Phi(V_z)=V_v. For x,y perpendicular to v and arbitrary w, the full tensor symmetry gives
Phi(z odot x)[y,w] = T(z,x,y,w) = Phi(z odot w)[x,y] = 0.
Consequently for every x perpendicular to v, Phi(z odot x) is a scalar multiple of vv^T. But x -> Phi(z odot x) is injective, and dim v-perp=r-1>=2. Contradiction. The Gram-factor rational approximation also gives an integer covariance of rank at most r-1. QED.

## Formal verification and limitations

DirectionalHessianAgent36.lean in the sibling sims directory checks the uniform rational fewer-rows-than-columns null-vector theorem by pivot elimination, the exact weighted rank-one-minus-diagonal obstruction, diagonal and off-diagonal monomial identities, strict angular collision scalar sign, and the quadratic tangency coefficient identity. Lean 4.36.0-rc2 accepted all six exported theorems with only propext, Classical.choice and Quot.sound; there are no admitted axioms. The rational algebra is not a machine proof of the real analytic limit lemma, Gaussian/polarization identities, sphere minimization, or matrix Schur-complement arguments. Those are proved in the manuscript in ordinary mathematics. No exhaustive historical novelty assessment or independent review of these new results has yet been obtained; they do not justify adding any original or companion to a verified count.
