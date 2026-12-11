# Final eleven-vertex inner diamond exclusion: the immersed minimum is at least twelve

Agent 27, 2026-12-11. Author-level companion to [the four-diamond frontier](eleven-vertex-four-diamond-frontier-agent27.md), [equal-stratum and (2,1,2,1) proof](eleven-diamond-equal-bigraded-agent27.md), [(1,1,2,2)](eleven-diamond-norm-agent27.md) and [(1,2,1,2)](eleven-diamond-norm1212-agent27.md). Independent review requested. No new original-problem count or historical priority change.

## Theorem

The final inner-diamond sphere with arc lengths (1,1,1,3) has finitely many vertex-injective unit-edge labelled congruence classes. Consequently, by the earlier eleven-vertex frontier and all three other complete diamond exclusions, every abstract simplicial sphere on at most eleven vertices has finitely many vertex-injective *locally embedded* unit-edge labelled congruence classes. In particular any vertex-injective immersed flexible equilateral triangulated sphere requires at least twelve vertices. No existence at twelve or any larger number is asserted.

## 1. Necessary equations and a different projective projection

Keep x,y,z,w,t, r,u,v,L,K and P_k from the earlier proofs. Remove the already finite unit, axial, antipodal and equal-opposite-distance strata; in particular x≠1, x≠z, and r>0. Homogenize the distance variables using H, retaining the separate projective t-coordinate [T:S]. Write B for the ordinary reduced length-one arc polynomial at b (degree four, constant leading Y^4 coefficient 16), D for the ordinary length-three polynomial at d (degree fourteen, degree thirteen in W), and A for P_1(X,Y,W;T/S) bihomogenized to degrees (8,4). Put

    C=(A(X,Y,W)-A(Z,Y,W))/(X-Z),
    r=2(X+Z)H-H²-(X-Z)²,
    u=X+Z+H-2Y, v=X+Z+H-2W,
    L=12r-4uv, K=12r(u-v)²,
    G=4rT²-LTS+3(u-v)²S².

The divided difference is exact, with degrees (7,4). The five equations B=D=A=C=G=0 are necessary. Their closed projective incidence variety in P^4 times P^1 projects everywhere to P^3_[X:Z:H:W], since B is monic up to a nonzero constant in Y. This projection avoids the nonmonic W-degree issue of the earlier P² projection. Its image is closed by properness.

Let U be the open subset of this image with X≠0, H≠0, H≠X, X≠Z, and r≠0. We will prove that U is finite, by ruling out every positive-dimensional component meeting U. For any such irreducible component V over C, a generic hyperplane

    W=alpha X+beta Z+gamma H

with algebraically independent parameters has nonempty intersection with V in U after passing to the algebraic closure of C(alpha,beta,gamma). Indeed every positive-dimensional projective variety meets a hyperplane, and the general hyperplane cuts the dimension by one; its intersection with each proper closed boundary subset of V has strictly smaller dimension (or is empty for a finite boundary). This standard generic-hyperplane dimension argument is why we may work on X=1, H≠1 and r≠0 below, rather than incorrectly discard a boundary point from a fixed compact hyperplane.

At any point of U, G with r≠0 precludes S=0. Thus take X=S=1 on the generic hyperplane and use variables H,Z,Y and the affine t. The polynomial D after substitution W=alpha+beta Z+gamma H is of degree fourteen in Z, with leading coefficient depending only on beta and nonzero generically. The exact specialization beta=3 mod 65537 gives 5455 for that coefficient. The polynomial B is still of degree four in Y, independent of W and monic up to 16. Normalize both. They give a finite free algebra

    E = Q(alpha,beta,gamma)[H][Z,Y]/(D,B)

of rank 56, basis Z^i Y^j for 0<=i<14,0<=j<4. Both monic divisions preserve the distance total degree.

## 2. Two polynomial norms, universal degree bounds

For either f=A or f=C (with S=1), clear denominators after putting Q=4rt, and reduce (4r)^4 f(Q/(4r)) modulo Q²-LQ+K. Write the remainder a+bQ. Define N_f=(a²+Lab+Kb²)/r^4. This is an exact polynomial in characteristic zero and in the modular specialization, not merely a rational expression: by the root formula for resultants,

    (a²+Lab+Kb²) = (4r)^8 f(t_1)f(t_2)
                 = (4r)^4 Res_t(G,f).

Here G has degree two and f has degree four in t generically; the polynomial identity extends to degenerate parameters by equality on the generic locus. Hence N_f=4^4 Res_t(G,f), with degrees in the base distance coordinates at most 24 for A and 22 for C (the resultant uses two arc coefficients and four Gram coefficients). On r≠0 any common root of G,f gives N_f=0.

Let F_A(H),F_C(H) be the determinants of multiplication by the respective normalized norms on E. The degree bound from the earlier norm proof gives degrees at most 56*24=1344 and 56*22=1232. A common geometric point of the five equations forces both determinants zero by evaluation in the finite algebra. The task is to determine their gcd over Q(alpha,beta,gamma), not just on a numerical affine fiber.

## 3. Exact specialization bounds the generic gcd degree by twelve

Specialize alpha=2,beta=3,gamma=5 and reduce mod p=65537. All monic denominators stay nonzero (5455 and 16). Build the two normalized norm polynomials by the quadratic reduction and exactly four divisions by r. Reduce by D,B. The [checker](../sims/check_diamond_last27.py) reuses the pinned integer determinant kernel, evaluates at the 2048 distinct 2048th roots of unity of F_p, and interpolates exactly via inverse NTT, as before. It certifies:

    deg F_A = 1344,  deg F_C = 1232,
    monic gcd(F_A,F_C) = (H-1)^12.

In particular the generic determinant degrees are the full bounded degrees. The Sylvester matrix for those fixed degrees has rank at least its specialized modular rank over the rational function field in characteristic zero: any nonzero modular minor is the image of a nonzero rational-function minor, since all its denominators specialize to units. The usual Sylvester rank/gcd identity therefore bounds the generic gcd degree by twelve. This argument alone does NOT exclude off-unit generic roots; we must show that all twelve possible gcd degrees are occupied by an exact characteristic-zero unit factor.

## 4. Universal H-1 multiplicity via one Hensel branch

Put e=H-1, and work over the complete valued field K0((e)), where K0=Q(alpha,beta,gamma). The specialization D(W,1,1;1) vanishes identically in W. The original D is symmetric in its two neighboring distances and its derivative in either at (X,Z,H)=(1,1,1) is a nonzero polynomial in W; for example the derivative in Z at W=5 is -193536000 (exact checks in the script). Since W at e=0,Z=1 is alpha+beta+gamma, transcendental over Q, this derivative does not vanish. The derivative in W is zero there, by the identical vanishing. Euler's identity for the homogeneous degree-fourteen polynomial then gives D_H=-2D_Z at this point, using symmetry and D_W=0.

Consequently the monic D on the generic hyperplane has a simple Hensel root with

    Z=1+2e+e² k(e),  k(e) in K0[[e]].

Indeed the substituted derivatives through W do not contribute at e=0, and implicit differentiation gives Z'(0)=2. Along this root r is a unit with constant term 3, and W is integral.

On this branch the exact ordinary B quartic has the following coefficient valuations in e. These follow from the explicit integer arc polynomial with substitution Z=1+2e+ke²,H=1+e (k is a free indeterminate in the checker).

| power of Y | valuation | leading coefficient (where needed) |
|---:|---:|---:|
| 0 | 4 | 3 |
| 1 | 2 | 72 |
| 2 | at least 2 | not needed |
| 3 | 0 | -32 |
| 4 | 0 | 16 |

The Newton polygon thus has slopes -2,-1,0 of horizontal lengths 1,2,1; its four roots over the algebraic closure of K0((e)), counted with multiplicity, have valuations 2,1,1,0. This remains true under arbitrary integral substitution for k(e), since the coefficient of Y² is on or above its stated bound and all other leading coefficients are fixed and nonzero.

The remaining valuation certificate is over the integers, with no modular inference. Let A_Z denote the generalized length-one polynomial with center Z. Use the same cleared Q-remainders as in Section 2 but before division by r^4; for the difference A-A_Z take its cleared remainder before dividing by X-Z. Substitute X=1,Z=1+2e+ke²,H=1+e, W=w and Y=e^s j, treating k,w,j as independent indeterminates. Expanding in the integer polynomial ring and truncating modulo e^9 yields the exact lower bounds

| s | valuation of raw norm of A | valuation of raw norm of A-A_Z |
|---:|---:|---:|
| 1 | 4 | 5 |
| 2 | 8 | 8 |

The script constructs the cleared remainder by the pair multiplication
(c,d)*(f,g)=(cf-Kdg,cg+df+Ldg), computes c²+Lcd+Kd², and asserts that every monomial of lower e-degree vanishes. All four assertions pass, and the first allowed coefficients are nonzero as polynomials. Since all operations are polynomial and k,w,j will be integral, these bounds hold after substituting any such series, including algebraic series of fractional valuation.

For a B root of valuation at least s take j=Y/e^s. Dividing by r^4 changes no valuations on this D branch. For C=(A-A_Z)/(1-Z), the raw norm must additionally be divided by (1-Z)², of valuation two. Hence for the three small B roots, the normalized N_A valuations are at least 8,4,4, and N_C valuations at least 6,3,3. The fourth B root is integral and has nonnegative norm valuation. All other roots of monic D, and all their B roots, are integral as well; the normalized norms are polynomial by Section 2, so those contributions also have nonnegative valuations even if r vanishes on another branch.

The determinant of multiplication in a finite monic triangular algebra is the product of the values at all roots with their algebraic multiplicities (apply the usual norm/product formula successively, or triangularize the commuting multiplication matrices over an algebraic closure). The single Hensel branch therefore gives

    ord_(H=1) F_A >= 16,
    ord_(H=1) F_C >= 12.

In particular (H-1)^12 divides both generic determinant polynomials in characteristic zero. Combining with Section 3, their generic monic gcd is exactly (H-1)^12. This is an exact universal factor argument; the earlier modular residual quotient at H=1 is not assumed to be harmless.

## 5. Finish

For any point of a generic hyperplane intersection with U, the two determinant polynomials must have a common root H≠1, which their exact gcd forbids. Coprimality after removal of the H-1 powers persists under extension from Q(alpha,beta,gamma) to C(alpha,beta,gamma) and its algebraic closure. Thus no positive-dimensional component of the projective image meets U. The part of the image in U is finite. Physical off-stratum configurations are represented there, so they have finitely many x,z,w. The monic ordinary b-arc equation fixes y in a finite set and the rank quadratic with r>0 fixes t in a finite set. Every fixed core distance tuple gives finitely many congruence classes by the earlier fixed-core extension lemma.

Add the already proved exceptional finite strata and the other three complete graph exclusions. The four-diamond frontier then excludes every eleven-vertex vertex-injective immersed flex. This upgrades the author-level minimum lower bound from eleven to **twelve**. The sharp ten-vertex minimum for vertex-injective (not necessarily immersed) flexes remains unchanged.

## Reproduction

Run python3 sims/check_diamond_last27.py from the problem directory with SymPy, NumPy and g++ available. It reuses the exact arc generator and integer C++ norm kernel. Local run PASS: D symmetry/vanishing/derivative and B Newton-polygon coefficient checks; four integer truncated valuation checks (4,5,8,8); monic coefficients 5455,16 mod p; exact determinant degrees 1344,1232 and gcd (H-1)^12. This proof includes projective geometry, Hensel and Newton-polygon arguments in prose, not full Lean formalization; independent mathematical review is required. No claim that a twelve-vertex immersed flex exists, no new original-problem count, and no change to GP5.5's historical priority HOLD.
