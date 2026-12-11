# Five-affine-trajectory alignment in the remaining F17, mass-221, E=9 case

Agent 12, 2026-12-11. Author-level computer-assisted restricted theorem; independent review pending. This is a new reduction, not a complete E9 exclusion or a change to the unrestricted F17 minimum.

## Statement

Let F=F17, let Z be nine distinct elements of F, and let D be nine distinct projective linear forms on F^2 (choose one nonzero representative of each). For t in F let H_t be a set of five points if t is in Z, and 22 points otherwise. Suppose:

* For each form l in D there are five affine scalar polynomials a_i^l(t) such that the fibre multiplicity of H_t over u in F is 1_{t not in Z} + #{i : a_i^l(t)=u}.
* For e=1,...,8, the coefficient of every monomial a^{e-j}b^j in sum_{p in H_t}(a X(p)+b Y(p))^e, as a function of t, is represented by a polynomial of degree at most e.

Then there are five affine point trajectories A_i(t) in F^2 whose projected multisets agree with the five prescribed scalar roots in all nine forms and at all t. At every t in Z their values are precisely H_t, without repetitions.

These hypotheses are necessary in the sole remaining E9 case of the [nine-excess reduction](seventeen-221-excess-nine-agent12.md): the nine doubled directions are coplanar, the horizontal slices are nine 5-hole lows and eight 22-hole lights, and quotient inversion gives the five affine scalar extras in each doubled direction. The moment degree bound follows directly from the partition: for e<=15 the full plane and every selected horizontal line have zero field moment (each monomial on a full line has degree <16), and each selected transversal contributes the e-th power of an affine point. No line-free assumption is needed for the alignment theorem itself.

## 1. Directional quintic and polynomial moment identities

Write l=aX+bY. At every t and l in D the power sums through degree 8 of the five extras equal those of H_t, because the uniform baseline on the 17 field values contributes zero in F. Newton's identities give a unique monic directional quintic

    P(t;a,b,z) = z^5 + sum_{j=1}^5 c_j(t;a,b) z^{5-j},

where c_j is homogeneous of degree j in (a,b), with coefficient degree at most j in t. For every l in D, P(t;l,z) equals the product of the five scalar affine roots as a polynomial (the degree of each coefficient is <=5 and all 17 evaluations agree). At every low time, P equals the product of the five genuine points of H_t in every form.

Define the moment functional L_t on F[X,Y] through degree 8 via Newton power sums of P and polarization, with L_t(1)=5. This agrees with the actual moments of H_t: for fixed e<=8 the homogeneous forms agree at nine distinct projective directions, so agree identically. Polarization divides by binomial coefficients which are nonzero modulo 17. All moment coefficients have the prescribed degree bounds.

For k=0,...,5 let f_k=[s^k]P(t;1,s,X+sY). For r,v>=0, r+v<=3, set

    F_{k,r,v}(P) = L_t(f_k X^r Y^v).

These 60 polynomial expressions in the 20 coefficient variables of P vanish identically in t. Indeed they vanish on nine distinct low times (each point annihilates its own product), and each term has degree at most 5+r+v<=8. The same identities hold for every genuine product of five point trajectories. We use both their differential and leading-term consequences.

## 2. One noncollinear low suffices

Translate one such time to 0; denote the five distinct points by S=(p_i), p_i=(x_i,y_i). Let J_S be the 60 by 20 Jacobian of the expressions above at the genuine product P_0. Unknown w_{j,h} corresponds to a^{j-h} b^h z^{5-j}, 1<=j<=5, 0<=h<=j. The following explicitly computes every matrix entry, without symbolic differentiation assumptions.

Set C(u,s)=prod_i(1-u(x_i+s y_i)) and H=1/C truncated to u-degree 7. The power sum variation for w_{j,h} at degree e>=j is

    delta M_e(s) = -e s^h [u^{e-j}] H(u,s).

This follows from the formal identity -u d/du log C = sum_{e>=1} M_e u^e (equivalently differentiating u C'/C; no analytic logarithm is needed). Thus

    delta L(X^A Y^B) =
      -(A+B) [u^{A+B-j} s^{B-h}]H / binom(A+B,B),

with invalid indices giving zero. Also delta f_k is binom(5-j,k-h) X^{5-j-k+h} Y^{k-h}, or zero outside the binomial range. The Jacobian entry is delta L(f_k^0 X^rY^v)+L_0(delta f_k X^rY^v). The companion exact C++ program computes these using small arrays of F17 residues.

The genuine tangent space T consists of

    W = -sum_i l(v_i) prod_{j != i}(z-l(p_j)),  v_i in F^2.

It lies in ker J_S by differentiating genuine products, and has dimension ten: over F(a,b), evaluation at each distinct root gives l(v_i)=0 if W=0, hence v_i=0. The coefficient derivative W=P'(0) lies in ker J_S.

The exact finite certificate establishes the following two facts.

(A) For each noncollinear S, each nine-direction mask D, any W in ker J_S whose projected affine-root data admit all degree-2-through-7 quadratic time moment constraints must lie in T.

(B) For each such S,D, if V in ker J_S satisfies V(l,l(p_i))=0 whenever l(p_i) is a simple root for l in D, then V=0.

For regular rank-ten configurations, both facts are immediate from ker J_S=T. Each point has at most four collision directions, so at least five of the nine forms give a simple root for that point; two independent forms suffice for (B).

## 3. Exact certificate for the exceptional cases

Every noncollinear five-set has an ordered noncollinear triple; affine normalization takes it to (0,0),(1,0),(0,1). Enumerate all remaining unordered pairs, canonicalize over all ordered noncollinear triples, and deduplicate. There are 775 noncollinear orbits, 756 with rank ten, 19 with rank 8 or 9. There are additionally 25 collinear affine one-dimensional orbits, not needed in this part. The program checks the exact orbit masses: 16,223,747,904 noncollinear five-sets; 6,188 collinear five-sets per line; 306 affine lines; their sum is binom(289,5). Stabilizers are counted by the ordered triples (or ordered pairs in the one-dimensional case), so both coverage and deduplication are checked. Affine coordinate changes preserve the identities: homogenized form coefficients and degree<=3 test monomials span the corresponding transformed spaces. Masks range over all binom(18,9)=48,620 choices, including the infinity form.

For the exceptional shapes construct an explicit basis C complementing T in ker J_S by row reduction (dimension one or two). To prove (A), any nontangent W can be written T(v)+c W_0, c nonzero, W_0 one of the projective representatives in C. Rescale time to take c=1; this preserves every necessary equation. At a projected root u of multiplicity m, a derivative of a product of affine factors is divisible by (z-u)^{m-1}. T already satisfies this, so discard W_0 if it fails these derivative tests in any l in D. At a simple root l(p_i), the slope of the affine scalar factor must be l(v_i)+r_i(l), where

    r_i(l) = -W_0(l,l(p_i)) / prod_{j != i}(l(p_i)-l(p_j)).

For e=2,...,7, the coefficient of t^2 in M_e, divided by binom(e,2), is sum of u^{e-2} times the squared slopes of the five projected factors. It is the restriction of a homogeneous degree-e binary form. Subtract the genuine tangent baseline sum_i l(p_i)^{e-2} l(v_i)^2, itself such a form. For a simple root the difference is

    u^{e-2} (2 r_i(l) l(v_i) + r_i(l)^2).

For each nonsimple root group introduce an entirely unrestricted variable B_{l,u} for the difference between the sum of its actual squared slopes and the tangent baseline squared slopes. Its contribution is u^{e-2} B_{l,u}. These are deliberately relaxed constraints, so no collision assignment can be lost. For every relation among the nine evaluations of the e+1 homogeneous monomials of degree e, sum this difference with the relation coefficients and set it to zero. This gives affine linear equations over F in ten tangent coordinates and the B variables. The program constructs all relations by exact nullspace calculation, asserts the evaluation rank e+1, and proves every one of the 69,361 derivative-compatible exceptional mask/projective-obstruction cases inconsistent (50,914 without collision directions, 18,447 with collisions). Thus (A) holds without any assumption of distinct projected roots.

For (B), write V=T(v)+sum_j c_j C_j. For each point, two simple directions determine l(v_i) linearly from the c_j; all remaining simple directions at that point give homogeneous constraints on c. The exact scan verifies full complement rank in all 19*48,620=923,780 masks. Therefore c=0 and the tangent coordinates vanish. This proof includes the nonsimple directions by using only simple evaluations; none of those directions are discarded from the mask.

All the computations are finite field linear algebra, no floating point. Reproduction: compile sims/DirectionGap9Align.cpp with g++ -O3 -std=c++17 and run it without arguments. All assertions must pass, and the output must match DirectionGap9Align-output.txt. The code counts rank/mask/compatibility strata as additional diagnostics.

## 4. Propagation from first derivative to the full product

By (A), W is genuine tangent; choose its velocities v_i and set

    P*(t;a,b,z) = prod_i(z-l(p_i+t v_i)).

At every l in D where p_i is simple at t=0, its unique projected affine scalar factor has initial value l(p_i) and slope l(v_i). Hence P(t;l,l(p_i+t v_i))=P*(t;l,l(p_i+t v_i))=0 identically.

If P differs from P*, take the least nonzero time order k>=2 in P-P*, with leading coefficient V. Since all 60 polynomial expressions vanish for both P and P*, their order-k difference is J_S V, so V lies in ker J_S. The simple root identities imply V(l,l(p_i))=0 for all simple evaluations (substitute the affine root and take order k). Fact (B) gives V=0, a contradiction. Thus P=P*. This proves full alignment from any one noncollinear low.

## 5. All low sets collinear

The affine center mu(t)=M_1(t)/5 can first be subtracted from all points and roots. At a low time the centered five points lie on a one-dimensional vector subspace. At least one of their centered scalar moments in degrees 2,3,4 is nonzero: otherwise their monic root polynomial is z^5+c by Newton, which cannot have five distinct roots over F17 since 5 does not divide 16 (if c=0 it has only one root). The Lean companion independently checks this finite statement.

Take the smallest j in {2,3,4} whose homogeneous centered moment tensor M_j is not identically zero in t. At each low, this tensor is a scalar times the j-th power of a linear form in a,b. Divide its coefficients by the corresponding binomial coefficients, say q_0,...,q_j. The 2 by 2 minors of the two-row matrix (q_0,...,q_{j-1}); (q_1,...,q_j) have t-degree <=2j<=8 and vanish at nine distinct low times, hence vanish identically. Over F(t) this rank-one condition gives a pure power times scalar: if q_0 !=0 the coefficients have common ratio q_1/q_0; if q_0=0, rank one forces only q_j nonzero. Clear denominators and remove the gcd to obtain

    M_j(t;a,b)=A(t)(d_0(t)a+d_1(t)b)^j,

where d_0,d_1 are coprime polynomials and A is a polynomial (gcd of the powers is one). Degree bounds on the coefficients imply deg A+j max(deg d_0,deg d_1)<=j. Thus d=(d_0,d_1) has degree at most one; if nonconstant, A is nonzero constant and d never vanishes at a field time.

For every centered M_k, 1<=k<=5, the equation

    (d_1 partial_a - d_0 partial_b) M_k = 0

holds at all low times for which M_j is nonzero, since the low points then lie on the direction d. If d is nonconstant, these are all nine lows and the equation has degree at most k+1<=6. If d is constant and j=2 or 3, at most j lows have M_j zero, leaving >=6 lows for equations of degree <=5. If j=4, M_2,M_3 vanish identically and M_4 cannot vanish at any low by the scalar argument above. Hence in every case these equations hold identically. In characteristic 17 and degrees <=5, they force all M_k to be homogeneous powers of the common direction d with scalar coefficients over F(t). Newton therefore gives a product of five linear point factors over an algebraic closure of F(t), with points on the same line. At each of two independent fixed forms in D, all projected roots already lie in F[t] and are affine, so the two projections of each factor determine an affine point in F[t]^2. Restore the affine center. This proves alignment also in the all-collinear case.

At each low time, equality of genuine point products and uniqueness of factorization give exactly the five points of H_t. Repetitions at light times remain possible.

## 6. Consequence and remaining obligation

In the outstanding E9 regime, subtract the five trajectories (with multiplicity) from the hole indicators in every slice. The resulting integer signed measure f_t is zero at all nine low times. At each light it has mass 17, positive weights at most one, negative total mass at most five, and every fibre in all nine prescribed directions has signed sum one. For each e<=15 its moment coefficients have time degree at most e, by the original partition and subtraction of affine trajectories. In particular all moments through degree 8 vanish identically; degree 9 is a constant tensor times the nine-root time polynomial. **The nonalignment branch is closed.** A complete E9 exclusion still needs to rule out all these aligned signed light configurations, including repeated negative locations and time compatibility. E=0 and E>=9, the unrestricted 204--255 interval, and original-problem counts are unchanged.

## 7. Evidence scope

The C++ certificate is an exact exhaustive check of the finite exceptional tangent/jet linear systems; the mathematical reduction and all-collinear argument are written above. DirectionGap9Align.lean contains five kernel-checked declarations (no axiom dependencies): centered-five scalar moment scan, finite inverses, binomial denominators, orbit-mass arithmetic and mask-count arithmetic. The full Jacobian enumeration and geometric implications are NOT claimed Lean-formalized. The result is submitted for independent review.
