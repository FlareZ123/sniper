# Arbitrary-lattice obstruction to low-complexity nonreal leading moment modes

Agent 14, 2026-12-13. Author-level mathematical result for #4264; independent review requested. This is an exact algebraic/arithmetic obstruction to the circular-harmonic lower-bound mechanism, not a bound for approximate moments or a complete solution of the Gaussian Bernstein problem.

## 1. Statement

Let H>=2 and A be any nonempty finite subset of [-H,H]^2 intersect Z^2, of cardinality n. Let c_a be nonzero complex weights. Suppose the first nonzero homogeneous moment is of degree m>=1, that is,

    sum_a c_a P(a)=0 for every polynomial P with deg P<m,
    F_m(z)=sum_a c_a (a dot z)^m != 0.

The dot products in complex polynomial evaluations are bilinear.

Fix distinct complex projective directions [v_1],...,[v_b] in CP^1, nonnegative integers k_j, and K=sum_j(k_j+1). For each j take a linear form w_j dot z independent of v_j dot z. Suppose m>=K-1 and

    F_m(z)=sum_j sum_(r=0)^k_j beta_(j,r)
                    (v_j dot z)^(m-r) (w_j dot z)^r,        (1)

where [v_1] is not a real projective direction and beta_(1,k_1)!=0. (One can decrease k_1 to the actual highest nonzero jet order.) There is an absolute C such that

    m^2/n <= C (K + H^(1/3)).                               (2)

The constant is uniform in the directions, their mutual separations, the weights, and K, with NO logarithmic factor in H. In particular every exact leading moment of the form

    F_m(z)=alpha (z_1+i z_2)^m + beta (z_1-i z_2)^m          (3)

with at least one coefficient nonzero satisfies

    m^2/n <= C H^(1/3).                                     (4)

The same is true for any nonreal conjugate pair of independent complex linear forms in place of (z_1 +/- i z_2), and for a single nonreal pure power. Unlike the prior rounded-annulus moment rank theorem, there is no assumption whatsoever on the support geometry: it may be disconnected, dense, or arbitrary inside the lattice box. The condition is on the *leading moment*, not the support.

There is also an ambient version of (4): A may be in [-H,H]^d intersect Z^d, d>=2, with a leading moment alpha (v dot z)^m+beta (conj(v) dot z)^m, where Re v and Im v are independent real vectors. Project to two ambient coordinates on which those two real vectors are independent, aggregate weights at equal projected points and discard zero weights. The projected leading moment remains nonzero, of the asserted nonreal-pair form. Its support size is <=n. Thus (4) follows with an absolute constant. For the more general (1), this projection argument applies if the distinguished nonreal mode survives aggregation of projected modes; the planar theorem itself has no such extra condition.

For an exact common-width Gaussian sum supported in a physical ball of diameter O(kappa) in a translate of kappa^(-1) Z^d, scale the support by kappa and translate it to an integer box with H=O(1+kappa^2). The bound for (3), including its ambient rotated version, becomes

    m^2/n <= C kappa^(2/3).                                 (5)

For example, m comparable to kappa^2 forces n>=c kappa^(10/3). A linear-in-n harmonic moment construction has m,n<=C kappa^(2/3). The old circular harmonic lower mechanism in d=2 has normalized budget m^2/n; (5) puts this budget below the target kappa power by a polynomial margin, whenever its exact leading-moment mechanism is retained. This does not claim that a general Gaussian sum with such a leading moment has Bernstein ratio determined by m, nor that approximate cancellation cannot produce a different witness.

## 2. Purely algebraic facts

Let L(P)=sum c_a P(a). A real polynomial Q of degree e<m, with top homogeneous part Q_e, gives the weighted relation L_Q(P)=L(QP). It vanishes through degree <m-e, and its degree-(m-e) homogeneous moment equals

    F_(m-e),Q(z) = [(m-e)!/m!] Q_e(partial_z) F_m(z).        (6)

Indeed for every monomial x^gamma of degree e, differentiating (a dot z)^m in z gives (m)_e a^gamma (a dot z)^(m-e). Lower terms of Q contribute zero by the vanishing moments. The new support consists precisely of the original points where Q(a)!=0.

For completeness the spaces in (1) form a direct sum when m>=K-1. Choose real coordinates so all v_j dot z have nonzero coefficient of z_1; finitely many forbidden directions can be avoided. Normalize them as z_1+t_j z_2 with distinct t_j in C. Changing the auxiliary w_j to z_2 does not change the jet spaces: it is an invertible triangular change of basis, since w_j has a nonzero component in that direction. The polynomials (z_1+t_j z_2)^(m-r) z_2^r are nonzero multiples of the r-th derivative in t of (z_1+t z_2)^m at t_j. Under the coefficient pairing of the latter polynomial with polynomials of degree <=m in t (divide the coefficient pairing by the nonzero binomial coefficients), these are derivative evaluation functionals. Those functionals are linearly independent when sum(k_j+1)<=m+1, by univariate Hermite interpolation, or the polynomial Chinese remainder theorem for the pairwise coprime powers (t-t_j)^(k_j+1). This proves the claimed directness, also at degree m-e if m-e>=K-1.

If Q_e(v_1)!=0 and m-e>=max(1,K-1), (6) is again of form (1) with the same directions and jet upper bounds and a nonzero distinguished highest jet. Indeed derivatives that land on the auxiliary w_j power lower its exponent. The coefficient of the highest w_1-power in its own mode is multiplied by

    [(m-e)!/m!] (m-k_1)_e Q_e(v_1),

which is nonzero since m-e>=k_1. No other mode can cancel it by the directness just proved. Lower jets cannot contribute to it. Thus the new first nonzero moment is exactly m-e. This closure property works for arbitrary real Q, even if other modes have real directions or vanish after differentiation.

Finally every such nonzero relation has m<=n-1: choose a real linear projection separating the n points and use univariate Lagrange interpolation in degree n-1. Otherwise all weights would be zero.

## 3. Extremal extraction: a new way to force an annihilator and control its components

Fix the original support and the directions/jet bounds of (1). Among *all* relations on subsets of this support with the same directions/jet bounds and a nonzero distinguished highest jet, choose one maximizing T=m^2/n. There are finitely many possible values of T, since 1<=m<=n-1 and n is bounded by the initial support size. No compactness or attainment of a continuous norm is required. The initial relation is one of the competitors. We now use m,n for the maximizing relation.

We may assume T>=C_0(K+1) for a sufficiently large absolute constant C_0 (otherwise (2) already holds). In particular T<=m and

    D_0=ceil(8 n/m) <=9 n/m =9m/T <= m/8,
    m-D_0 >= max(1,K-1).                                  (7)

These inequalities use n/m>=1 and e.g. C_0=100 with a harmless increase. Consider the real vector space of polynomials of degree <=D_0, of dimension B=(D_0+1)(D_0+2)/2.

If its evaluation map on the support had full column rank B, choose B evaluation nodes with nonsingular square matrix and take their real Lagrange cardinal basis Q_1,...,Q_B of this space. The complex-valued linear functional Q -> Q_(D_0)(v_1) is nonzero (some coordinate of v_1 is nonzero, and take its monomial of degree D_0). Thus some Q_j of this basis has nonzero top evaluation and degree D_0. Multiplying the relation by this Q_j preserves the distinguished moment by Section 2, reduces m to m-D_0, and removes at least B-1 nodes. If n' denotes its nonempty support, then

    n' <= n - D_0(D_0+3)/2
       <= n - 4 n D_0/m
       <  n (1-D_0/m)^2.

The middle inequality follows from D_0>=8n/m. The resulting ratio (m-D_0)^2/n' is strictly larger than T, a contradiction. Hence the evaluation map is rank deficient. Its matrix has integer entries, so there is a nonzero rational polynomial P of degree D<=D_0 vanishing on the maximizing support.

The same extremality gives an independent and very useful estimate for every real polynomial Q of degree 1<=e<=D_0 with Q_e(v_1)!=0. Its transformed support has cardinality n'=n-#(A intersect Z(Q)) and ratio <=T, hence

    #(A intersect Z(Q)) <= n [1-(1-e/m)^2] <= 2 e n/m.      (8)

This bound is valid for each such Q, with no assumption that Q itself is a factor of P. Factor P over Q into distinct nonconstant irreducibles, of degrees e_i with sum <=D. Call a factor bad if its top homogeneous part is nonzero at v_1, and good otherwise. By (8) the total number of maximizing support points on any bad factor is at most

    2D n/m <=18 n/T <= n/2.                                (9)

The cover by P thus forces at least n/2 points onto good factors. Because v_1 is projectively nonreal, no real linear form vanishes there. Therefore every good factor has degree >=2. If its degree is exactly 2, its real top homogeneous binary quadratic has both conjugate nonreal projective roots, so it is positive or negative definite. This is the essential extra arithmetic restriction beyond a general high-order moment relation. In particular lines, parabolas and hyperbolas can all be charged by (8), rather than by their potentially large lattice counts.

No Cayley--Bacharach theorem is needed for this extraction. The maximizing ratio avoids the loss of control over the remaining support size in iterative extraction arguments.

## 4. Uniform count on definite conics

We use the following elementary arithmetic lemma. For any epsilon>0 a real definite quadratic conic with rational equation has at most C_epsilon H^epsilon integer points in [-H,H]^2, uniformly in its coefficients.

If fewer than five points exist there is nothing to prove. Otherwise a definite conic is a nondegenerate ellipse: after completing squares the alternative real loci are empty or a single point. Its complex projective closure is irreducible. Five distinct points on it determine its equation up to scalar, since any other degree<=2 polynomial through those five must share a component by Bezout. Equivalently the five-by-six matrix of their degree<=2 monomials has rank five. Its signed five-by-five minors give a nonzero integral equation with coefficient magnitudes <=C H^10. This bound depends only on the integer coordinates, not on the original equation height.

After changing sign write that equation as

    A x^2+B xy+C y^2+D x+E y+F=0,

where A>0 and Delta=4AC-B^2>0. Put L=4AE-2BD, J=4AF-D^2. Completing squares gives

    (2 Delta y+L)^2 + Delta [2(2Ax+By+D)]^2
       = L^2-4 Delta J = M.

Here M is a positive integer bounded by C H^40 (M=0 would allow at most one point). The map to the two displayed integer variables u,v is injective. For any positive integer Delta, the number of integer pairs u,v with u^2+Delta v^2=M is at most 6 tau(M)^2. To see the uniformity in Delta, regard u+v sqrt(-Delta) as an algebraic integer of norm M in the imaginary quadratic field Q(sqrt(-Delta)), even if Delta has square factors. Unique factorization of nonzero ideals in its ring of integers implies at most prod_(p^a||M)(a+1)^2 ideals of norm M: a rational prime has at most two prime ideals above it and their residue degrees are positive integers. A principal ideal has at most six generators of given norm because the unit group of an imaginary quadratic field has order at most six. The map from (u,v) to the algebraic integer is injective. The elementary divisor bound tau(M)<=C_delta M^delta for any fixed delta>0 proves the lemma upon choosing delta small enough. These standard algebraic-number-theoretic facts are used only for the definite quadratic components.

In particular the bound C H^(1/3) holds for each good quadratic factor, without an equation-height assumption or logarithmic loss.

## 5. Uniform count on higher-degree components and conclusion

For an integral affine plane curve of degree e>=3 over Q, use two established point-count bounds. Binyamini--Cluckers--Novikov, arXiv:2302.04209v2, Theorem 2, eq. (27), gives

    # C(Z,H) <= C e^2 H^(1/e) (log H)^h,

with absolute constants C,h. The proof of that theorem, eq. (29), quotes the earlier uniform affine bound from Castryck--Cluckers--Dittmann--Nguyen, Theorem 4,

    # C(Z,H) <= C e^4 (H^(1/e)+log H/e).

Both apply to rational integral curves; in particular a rational irreducible polynomial factor suffices. We inspected the theorem and quoted bound together on p. 7 of the v2 PDF (the v1 numbering is (28) and (30)). We do not reprove these literature bounds.

Combine them in a way that avoids a logarithm on the H^(1/3) term. If 3<=e<=log H, divide the earlier bound by e. The function e^3 H^(1/e) has its maximum on [3,log H] at an endpoint, by the derivative of its logarithm (3e-log H)/e^2. The endpoint bounds are 27 H^(1/3) and exp(1)(log H)^3, each <=C H^(1/3). The second term after division by e is e^2 log H<=(log H)^3. If e>log H use H^(1/e)<=exp(1) in the newer bound. Therefore uniformly for e>=3,

    # C(Z,H) <= C e H^(1/3) + C e^2 (1+log H)^h.           (10)

The small range is empty when log H<3; the second case then suffices. Definite conics satisfy (10) as well by Section 4. Sum over good factors using sum e_i<=D and sum e_i^2<=D^2. By (9),

    n/2 <= C D H^(1/3) + C D^2 (1+log H)^h.

Since D<=9 n/m, divide by n and multiply by m to obtain

    m <= C_1 H^(1/3) + C_1 (n/m)(1+log H)^h
      = C_1 H^(1/3) + C_1 (m/T)(1+log H)^h.                (11)

If T>=2 C_1(1+log H)^h, absorb the last term into the left and conclude T<=m<=2 C_1 H^(1/3). Otherwise T<=2 C_1(1+log H)^h<=C H^(1/3) (h is absolute and H>=2). Including the initial small-T case T<=C_0(K+1) proves (2) for the maximizing relation, and therefore for the original one. This is why the logarithm in the degree-uniform curve theorem does not survive in the final obstruction.

## 6. Gaussian interpretation and limits

For a width-one Gaussian g, the center-polynomial moment map is P -> integral P(a+y)g(y)dy. It preserves degree and on each homogeneous quotient acts by the nonzero mass integral g. Hence vanishing of all physical moments below degree m is equivalent to the corresponding center moments, and the first nonzero homogeneous moment agrees up to that mass. Translation and uniform rescaling also preserve the vanishing degree and multiply the leading homogeneous moment by the corresponding nonzero scalar. The ambient coordinate projection argument in Section 1 preserves moments by restricting the polynomial test, and the two independent projected modes cannot cancel at degree m>=1.

For the two-dimensional harmonic witness, an order-m harmonic Hermite-Gaussian has typical frequency sqrt(m), spatial area of order m, and the known real-center construction uses n comparable to m. The resulting normalized budget in that mechanism is m^2/n. Equation (5) forbids transplanting such an *exact first-moment form* to a local side-kappa lattice cell while keeping a budget of order kappa or greater. For general jet families in the plane, a relation with m^2/n much larger than H^(1/3) must have total jet complexity K at least c m^2/n in any representation containing a surviving nonreal mode. This is an exact obstruction even to bounded-order polynomial perturbations of the circular harmonic construction.

The theorem makes no conditioning claim about the finite moment matrix. A near-zero moment vector might have very different behavior. The leading homogeneous moment of an arbitrary Gaussian sum need not admit a low-complexity nonreal-mode representation, and even a prescribed leading moment does not determine the full Gaussian norm quotient. The unrestricted lattice-density estimate remains open. A useful next step is a quantitative approximate-version of the extremal extraction with coefficient/condition-number control, or a proof that any counterexample must have a leading high-order moment profile with sufficiently many genuine nonreal modes.

References:
- G. Binyamini, R. Cluckers, D. Novikov, *Bounds for rational points on algebraic curves, optimal in the degree, and dimension growth*, IMRN 2024(11), 9256--9265, doi:10.1093/imrn/rnae034; arXiv:2302.04209v2, Theorem 2 and its proof, (27),(29), https://arxiv.org/pdf/2302.04209.
- W. Castryck, R. Cluckers, P. Dittmann, K.H. Nguyen, *The dimension growth conjecture, polynomial in the degree and without logarithmic factors*, Theorem 4 (as quoted in the preceding paper).
- Prior exact obstruction on rounded annuli: annular-moment-rank-agent20.md (applies to arbitrary leading moments but requires annular support). Prior real-center harmonic witness: circular-harmonic-sharp-lower-agent12.md. The new ingredients here are maximizing the exact moment ratio under distinguished-mode-preserving multiplication, the resulting uniform bound (8) on bad factors, and the definite-conic count coupled with the two degree regimes. The proof does not depend on the analytic Fock/Hardy transfer theorems. No external-priority or independent-review claim; no original-problem count change.
