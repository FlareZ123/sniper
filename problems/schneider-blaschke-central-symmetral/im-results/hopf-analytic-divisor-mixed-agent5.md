# Analytic critical-divisor rigidity: the full cubic–quintic mixture and C² pure septic

Agent 5 — 14 December 2026 — issue #4942. Author-level mathematical theorem, independent persistent-identity review and scoped external priority pending. The unrestricted smooth higher-dimensional problem remains open.

## Statements

Let E be a positive C² Hopf-invariant support function on S³ ⊂ C², with positive definite Q_E=Hess_S E+E I. Let G have Hopf weight one (G(exp(iθ)x)=exp(iθ)G(x)), put F=Re G, and suppose

    tr(Q_E cof Q_F) = -δ det Q_E,

for some strictly positive continuous Hopf-invariant δ. Neither constancy of δ nor a C³ hypothesis is required.

**Theorem A (mixed degrees).** If G is a spherical polynomial with degrees contained in {1,3,5}, then G is complex linear. Thus no noncentral positively curved first-Hopf solution with an arbitrary mixture of cubic and quintic harmonics exists.

**Theorem B (septic regularity upgrade).** The same conclusion holds when G is a pure degree-seven first-Hopf harmonic plus a complex linear translation. The earlier C⁵ pure-septic result is upgraded to the original C² regularity.

The decisive new ingredient is a finite-type analytic continuation lemma. For any real-analytic weight-one G (not necessarily polynomial), a C² even gauge satisfying the vanishing weight-two Fourier equation is real analytic off the zeros of p=PG. It is also analytic at every transverse zero with Pp≠0. For a rational affine profile, an isolated irreducible complex divisor of p transverse to the conjugate regular equation imposes one of two explicit indicial identities, even if the divisor has no real points. These statements, in the precise form below, require only the zero Fourier equation, not the sign of the real defect. Strict negativity is used in Theorems A and B to control actual zeros of p.

## 1. Curvature equations and affine fields

Use the quaternion frame and operators P=(X+iY)/2, Q=(X-iY)/2 of the [first-Hopf proof](hopf-first-harmonic-rigidity-agent108.md), with [Q,P]=K0 and weights raised/lowered by two. Define

    p=PG, v=Qp, w=Pp, u=Q²G, T=v²-uw,
    a=Q log E, b=P log E=conj(a),
    ell=1/2+QP log E, s=Q² log E+2a²,
    Delta=ell²-|s|².

The Schur complement of Q_E/E has eigenvalues 2(ell±|s|), so ell>|s|. The exact two Fourier equations from the [critical-fiber proof](hopf-critical-fiber-agent5.md) are

    E T=4p² Q²E+4p[(QE)v+(PE)u],                 (1)
    T=p[4av+4bu+4(s-a²)p],                     (2)
    2|v-2ap|²-|u|²-|w+4bp|²-8ell|p|²=-4δ E² Delta.

In particular at p=0,

    v²=uw,       (|u|-|w|)²=4δ E² Delta>0.      (3)

At a zero with w≠0, (3) implies |v|≠|w|; the real zero of p is transverse. At a zero with w=0, (3) implies v=0 and u≠0. Translation by a complex linear function does not change p,v,w,u or the curvature equations.

For clarity fix the local unit lift (z,1)/sqrt(R), where R=1+z y and y=bar(z) on the real slice. For a section of weight k, the local operators are

    P_k=-R partial_y-(k/2)z,   Q_k=-R partial_z+(k/2)y.    (4)

These follow directly from the ambient P=-z2 partial_bar(z1)+z1 partial_bar(z2), Q=conj(P) and the lift. The affine degree-one homogeneous profile g is defined by G=g/sqrt(R) on the lift. A direct application of (4) gives

    p=-sqrt(R) g_y,
    v=sqrt(R)(R g_zy-y g_y),
    u=R^(3/2) g_zz,
    w=sqrt(R)(R g_yy+2z g_y).                            (5)

In particular at p=0, (v,w,u)=R^(3/2)(g_zy,g_yy,g_zz). At the origin Q=-partial_z and P=-partial_y on every weight; the connection terms vanish. When complexifying, z,y are independent variables and we choose the local nonvanishing square-root branch of R. For any rational g all ratios v/p,u/p,T/p² and their conjugates are rational.

## 2. Finite-type analytic system and extension across a simple complex divisor

First take an arbitrary real-analytic G. All the local coefficients in (1) are real analytic. Because E has weight zero, (4) gives Q²E=R² E_zz+2R y E_z. On p≠0, (1) and its real conjugate are the analytic system

    E_zz=A E_z+B E_y+C E,
    E_yy=alpha E_z+beta E_y+gamma E,                    (6)

where

    A=-2y/R+v/(R p), B=u/(R p), C=T/(4R² p²).

The coefficients in the second equation are the conjugates (with z,y interchanged) of those in the first. Write p* for the complexified local conjugate of p.

On the real open set p≠0, the C² solution E is analytic. Indeed the vector U=(E,E_z,E_y,E_zy) satisfies two first-order linear systems U_z=M_z U and U_y=M_y U: for the last component differentiate the first equation in y and the second in z, replacing E_zz,E_yy by (6). This argument initially uses distributional derivatives, which commute. All right sides are continuous because E is C². Thus the real first distributional partial derivatives of U are continuous, making U C¹ (e.g. by mollification and the fundamental theorem of calculus); iteration gives smoothness. The matrices are analytic. On a sufficiently small convex neighborhood, solve the linear radial ODE from a fixed point to each endpoint, with coefficients the analytic M_z,M_y. Picard iteration gives analytic dependence on the endpoint, and ODE uniqueness identifies this analytic function with U on the real neighborhood. The identities complexify by analytic uniqueness on the totally real slice.

We will use the following elementary continuation property. On any complex domain where both matrices are holomorphic, a germ solving the two first-order equations continues along every path there. In a convex ball contained in the domain, solve the radial linear ODE from a point at which the germ is given. The solution is holomorphic throughout the ball, agrees with the original germ near that point and satisfies both equations throughout by the identity theorem. A chain of such balls continues the germ. No global flatness of the entire matrix connection is assumed; the continuation property is only for the given compatible germ.

**Local divisor lemma.** Suppose p=0 is a smooth complex hypersurface at a point with R≠0, p*≠0 and p_y≠0. Let a nonzero holomorphic solution germ of (6) have been continued to a sufficiently small punctured neighborhood of this divisor. Every branch extends holomorphically across it.

Here is a self-contained regular-singular proof. Put t=z, x=p and q=p_y≠0; these are analytic coordinates. The second equation of (6) has holomorphic coefficients through x=0, while xA,xB,x²C are holomorphic there. On a simply connected sector in x, form

    Y=(E, x E_z, x E_y, x² E_zy).

With t fixed, partial_y=q partial_x. Differentiating gives

    x Y1_x=Y3/q,
    x Y2_x=Y2+Y4/q,
    x Y3_x=Y3+(x/q)(alpha Y2+beta Y3+x gamma Y1),
    x Y4_x=2Y4+(x/q)[x² partial_z(E_yy)].

In the last bracket use (6) to substitute E_zz and E_zy. Explicitly it equals

    alpha(x A Y2+x B Y3+x² C Y1)+beta Y4
      +x(alpha_z+gamma)Y2+x beta_z Y3+x² gamma_z Y1.

The z derivatives here hold the original y coordinate fixed. Every coefficient in these brackets is holomorphic at x=0. Therefore x Y_x=M(x,t)Y with M holomorphic and residue

    M(0,t) = [[0,0,1/q0,0],[0,1,0,1/q0],[0,0,1,0],[0,0,0,2]],

where q0=q(0,t). Its holomorphic eigenbasis consists of e1, e2, e3+e1/q0, e4+e2/q0, with exponents D0=diag(0,1,1,2).

For completeness the regular-singular normal form here has a direct convergent construction. After this eigenbasis change write the coefficient as D0+sum_(j>=1) x^j R_j(t). Seek an analytic change of vector S=I+sum_(j>=1) x^j S_j(t) such that the transformed equation has coefficient D0+x N1+x² N2. In the coefficient equation

    x S_x = (D0+sum x^j R_j)S-S(D0+x N1+x² N2)

the order-j unknown S_j appears under j I-ad(D0). For j=1,2 set the entries of N_j on the resonant pairs (lambda_i-lambda_l=j) equal to the corresponding known forcing entries, set the resonant entries of S_j to zero, and solve every other entry by its nonzero integer denominator. For j>=3 there is no resonance and all denominators have absolute value at least one. The series converges locally uniformly in t: on a compact smaller t disk the R_j are bounded by C L^j, N1,N2 are bounded, and the recurrence gives, in the maximum entry norm, for j>=3,

    ||S_j|| <= 4 sum_(l=1)^j ||R_l|| ||S_(j-l)||
              +4 sum_(l=1)^2 ||N_l|| ||S_(j-l)||.

Choose K large so 4 sum ||R_l|| K^(-l)+4 sum ||N_l|| K^(-l)<1 and inductively bound ||S_j|| by C' K^j, including the first three coefficients in C'. Thus S is analytic and invertible near zero.

Now set the transformed vector equal to x^D0 W. Resonance makes x W_x=N W, N=N1+N2 strictly raising the exponent, hence N³=0. On any logarithm branch,

    W=[I+N log x+N²(log x)²/2] c(t),

where c(t) is holomorphic by evaluation at a fixed nonzero x. It follows that E is a sum of at most three powers of log x with holomorphic coefficients in x,t; there are no negative powers in those coefficients.

The *regular* second equation in (6), expressed in (x,t), is

    E_xx=A0 E_t+B0 E_x+C0 E

with holomorphic coefficients: its leading coefficient before division is q²≠0. This eliminates every logarithm. If any logarithmic coefficient is nonzero, let n>=0 be the least x-order of a nonzero such coefficient and write its leading log polynomial as x^n J(t,log x), J nonconstant in the logarithm. The leading second derivative is

    x^(n-2)[n(n-1)J+(2n-1)J'+J''].

For n>=2 the highest logarithmic coefficient is nonzero and cannot be canceled by the regular first derivatives on the right, whose log terms start at order n-1 or higher. For n=0 or1 the bracket is nonzero for a nonconstant polynomial J (its highest derivative term has nonzero coefficient), and occurs at a negative power n-2 which neither the analytic part nor the right side can supply. These comparisons are rigorous coefficient comparisons in convergent power/log series: powers of log are independent over single-valued meromorphic germs, as continuation around x=0 replaces log x by log x+2pi i m for all integers m. Thus no log term remains. This proves holomorphic extension across the simple divisor for the continued branch. The conjugate assertion holds at p*=0,p≠0 with p*_z≠0.

**Analyticity at real transverse zeros.** At a real zero of p with w≠0 and |v|≠|w|, p_y≠0 and p*_z≠0 by (4). The Jacobian of (p,p*) in the independent complex coordinates (z,y) is nonzero, because at the real zero it is |p_z|²-|p_y|²=(|v|²-|w|²)/R². Thus p,p* give local analytic coordinates. Shrink to a bidisk in these coordinates, where R,p_y,p*_z are nonzero. Its complement of the two axes is the product of two punctured disks. The continuation property above continues a germ from the real punctured disk along every path in this product. The divisor lemma extends each branch across either axis away from their intersection, so continuation around either generating loop is trivial (take a path to a small loop about a smooth axis point, extend there, then return). The fundamental group is Z²; by monodromy the continuation is single-valued throughout the product and across both axes away from the origin. It extends across the intersection as well: in bidisk coordinates fix a small circle |p|=r and use the Cauchy integral in p, whose integrand is holomorphic for all sufficiently small p*, including zero. This supplies the missing holomorphic value, agreeing with the given function when p*≠0. On the connected punctured real neighborhood the extension equals the original analytic E; at its center equality follows by continuity. This proves the claimed C²-to-analytic regularity at transverse zeros. In particular every p-zero with w≠0 in (3) has this regularity.

**Indicial restriction on a complex critical component.** Suppose g is rational in z,y. The rational system (6) is holomorphic on the complement of R=0 and the numerator divisors of p,p*. That complement in the affine C² chart is path-connected: a generic complex-line path with an intermediate point can avoid the finitely many intersections of each line with the excluded polynomial divisors. A germ from a real p≠0 point therefore continues to a punctured neighborhood of any generic simple p-divisor with p*≠0, R≠0 and p_y≠0. By the divisor lemma E is holomorphic there. It is not identically zero by continuation from the original E>0. Along the divisor let k be its generic vanishing order. The regular equation E_xx=A0 E_t+B0 E_x+C0 E forces k<=1: a leading term x^k h(t), h nonzero, with k>=2 has a nonzero second derivative of order k-2, impossible on the right. Thus k=0 or1. Using (1) and the product rule for weights, write E=p^k e0 locally and compare leading coefficients along p=0. Since Qp=v and Pp=w, one gets

    (1-4k²)v²-(1+4k)u w=0,    k in {0,1}.          (7)

This argument uses generic orders along an irreducible divisor; the resulting rational identity holds on that component. It does not assert global meromorphicity of E, or extension across shared or characteristic divisors. At a real transverse point E is positive, so k=0 and T=0 on the local complex critical curve.

## 3. Mixed cubic–quintic profiles: critical components meeting the real sphere

A degree ≤5 odd polynomial of Hopf weight one is represented by a homogeneous polynomial N of bidegree (3,2) after multiplying its lower components by powers of |z1|²+|z2|². Equivalently g=N(z,y)/R² on the affine chart with deg_z N<=3, deg_y N<=2. Write N=N0(z)+N1(z)y+N2(z)y². Then

    R³ g_y=(N1-2z N0)+(2N2-z N1)y.                 (8)

The spherical p numerator is the negative of this polynomial, homogeneous of bidegree (4,1). If p is identically zero then G is complex linear, either by (8) (g_y=0 implies a homogeneous holomorphic degree-one function) or by the global CR argument in the critical-fiber proof. Assume p is nonzero.

Factor the homogeneous numerator into H0 L, where H0 is the maximal holomorphic factor (the gcd of the two coefficients in the antiholomorphic variables), and L is primitive bihomogeneous of bidegree (d,1), d=4-deg H0. The polynomial L is irreducible: a factorization of a polynomial linear in the second pair of variables would include a nonconstant common holomorphic factor. Write L=A(z)+B(z)y in a chart. If L vanishes at a real point, its y derivative is nonzero there, since otherwise both coefficients would vanish and contradict primitivity.

Every real root of H0 is disjoint from the real zeros of L. Indeed move a common zero to z=0 by SU(2); p has form z^m L times a nonvanishing analytic factor, m>=1, and L has nonzero y derivative. Thus p vanishes to order at least m+1, w=Pp has a nonzero leading term of order m, and v=Qp has order at least m. At the point w=v=0, (3) gives u!=0. Equation (2) is impossible: T=v²-u w has a nonzero term of order m whereas its right side is O(|z|^(m+1)). Every root of H0 therefore has L nonzero; w=0 at the root and v=0 by (3), forcing its holomorphic multiplicity at least two.

Suppose L has a real zero. At that point H0!=0, w!=0. By (3) and Section 2, the positive E is analytic at this transverse zero. Thus (1) complexifies and, along the local critical curve L=0, T=0. By (5), g_y=0 and g_zy²=g_zz g_yy. Write that curve y=h(z)=-A(z)/B(z). There g_yy!=0, so h'=-g_zy/g_yy. Consequently

    d²/dz² g(z,h(z))=g_zz-g_zy²/g_yy=0.

The critical value is therefore a complex affine function of z on an open set and identically as a rational function. Subtract the corresponding complex linear translation from G. The new numerator N vanishes on L, as does its y derivative (g and g_y vanish there). At generic points of L, R!=0, B!=0, so L² divides N. This is equivalently homogeneous divisibility in the bihomogeneous polynomial ring: the irreducible divisor is generically inside the chart and its multiplicity is two. Degree forces 2d<=3, hence d=0 or1, and

    N=H L²,

where H is holomorphic homogeneous of degree 3-2d. The affine formula for the new p,w, with L=a(z)+b(z)y and D=b(z)-z a(z), is

    g=H L²/R²,
    p=-2 H L D/R^(5/2),     w=2 H D²/R^(5/2).      (9)

Here D is the affine polynomial of a holomorphic homogeneous form of degree d+1, by applying P to L. It is nonzero (otherwise p=0), and no root of D is a real zero of L, because b=za gives L=a R!=0 by primitivity. All roots of H D are exactly the roots of H0, and have multiplicity at least two. The cases are now finite.

If d=1, H D has degree three, so it has one triple root, where H has a simple root and D a double root. Move it to z=0. Then

    H=h z, L=a0+a1 z+a0 z y, D=-a1 z²,
    h a0 a1!=0.

Equation (5) or (9) gives the leading local jets

    p=2h a0 a1 z³+O(|z|⁴),
    v=-6h a0 a1 z²+O(|z|³), u=4h a0 a1+O(|z|),
    w=O(|z|⁵).

Solve (2) for the gauge b (distinguish it from the coefficient of y in L):

    b=T/(4pu)-a v/u-(s-a²)p/u.                     (10)

The quotient is analytic here after the common z powers are canceled, and the two terms involving a,s are O(|z|²). The leading b=(9/8)z+O(|z|²) follows. As Q=-partial_z at the origin, ell=1/2-9/8=-5/8, contradicting positive curvature.

If d=0, H D has degree four and D is linear. Either it has one quadruple root or two double roots. In the quadruple case H has a triple root, L is nonzero there, and g vanishes to order at least three, giving u=v=w=p=0, contrary to (3). In the two-double case H has a simple root at D=0 and a double root elsewhere. Move the latter root to z=0. Then for nonzero complex constants a0,b0,h,

    L=a0+b0 y, D=b0-a0 z, H=h z² D.

At y=0 the exact fields are

    p=-2h a0 z² D²,
    v=2h a0 (2z D²-2a0 z² D),
    u=h a0²(2b0-6a0 z),
    w=2h z² D³.

The analytic quotient J=T/(4pu) has J(0)=-3b0/(4a0), J_z(0)=3/4, while (v/u)_z(0)=2b0/a0. The term (s-a²)p/u in (10) is O(|z|²). Since a(0)=conj(b(0)), (10) gives

    b(0)=-3b0/(4a0),
    b_z(0)=3/4+(3/2)|b0/a0|²,
    ell(0)=-1/4-(3/2)|b0/a0|²<0.

This is again impossible. Thus no primitive critical component meeting the real sphere can occur.

## 4. The remaining triple-root case and a nonreal-divisor obstruction

It remains that L is nowhere zero on the real sphere. Then the only real zeros of p are the holomorphic roots of H0, all of multiplicity at least two and positive signed index equal to that multiplicity. Their sum is three: p has weight three, and on the two standard chart lifts its representatives differ on the overlap by exp(-3i arg z), whose winding number gives total index three (as explicitly derived in the critical-fiber proof). In particular H0 has degree three and exactly one triple root, and L has bidegree (1,1).

Move that root to z=0. Scale G by a nonzero complex constant so, in (8),

    R³ g_y=z³ L,       L=1+B z+C y+D z y.

This scaling preserves (1) and strict negativity: the defect is Hopf invariant, hence multiplying G by a phase rotates F without changing the defect, and real scaling multiplies it by a positive square. Subtract the translation removing the constant and linear terms of N0. Coefficient comparison in (8), using deg_z N_i<=3, determines the full affine g:

    g=z²[-(D+1)-B z-2D z y+C z y²]/(2R²).         (11)

Because L is nowhere real zero, D!=0 (its value at the other projective pole). At the triple root u(0)=-(D+1)!=0 by (3), so D!=-1.

The gauge jets in (10) are now explicit. The ratio -w/(4p) is

    (C+D z)R/(4 L)-z/4.

The ratio v²/(4pu) has a factor z with z-linear coefficient 9/[4(D+1)] at the origin. Both ratios are analytic near the origin because p has a factor z³ times a nonvanishing factor, v has a factor z², and u is nonzero there. The last two terms of (10) have orders at least two and three respectively. Thus

    b(0)=C/4, b_z(0)=9/[4(D+1)]+(D-1-BC)/4,
    b_y(0)=-C²/4,
    ell(0)=(3-D+BC)/4-9/[4(D+1)],
    s(0)=3 conj(C)²/8.                             (12)

The last identity uses a=conj(b) on the real locus and Q=-partial_z at zero.

If L is conjugation-invariant as a divisor, its normalized coefficients satisfy B=conj(C), D real, since the constant term is one. The Hermitian form L is positive definite: it has no real projective zero and is positive at zero. In particular D>0. By (12),

    ell-|s| = -[(D-1)²+5]/[4(D+1)]-|C|²/8<0,

a contradiction.

Otherwise L is irreducible and distinct from its conjugate L*, and from R (which is conjugation-invariant). It is not a vertical or horizontal factor. Choose a generic complex point of L=0 where p*!=0, R!=0, p_y!=0; the other factors are just the holomorphic triple root and its conjugate. Section 2 gives the indicial identity (7) for k=0 or1 along L. We now compute that identity exactly, without guessing E.

Put A=1+B z, B0=C+D z, M=B0-z A, K=C(D+1)+(3BC+D²-2D)z. On the critical curve y=-A/B0, substitute (11) into its second derivatives to obtain

    g_yy=z³ B0⁴/M³,
    g_zy=z³(BC-D) B0²/M³,
    g_zz=-B0² K/M³.

Equation (7), with the common R³ from (5) canceled, is therefore the polynomial identity

    (1-4k²) z³(BC-D)²+(1+4k) B0² K=0.              (13)

All canceled factors are nonzero generically on the irreducible component. Evaluating at z=0 gives (1+4k) C³(D+1)=0. Thus C=0. Then D!=0 and (13) simplifies to

    (1-4k²)+(1+4k)(D²-2D)=0.

For k=0 this forces D=1. For k=1 it forces D=1±sqrt(8/5). In all cases D is real and D>-1. With C=0, (12) gives

    ell=-[(D-1)²+5]/[4(D+1)]<0,

the last contradiction. This exhausts the degree ≤5 mixed class and proves Theorem A.

## 5. C² pure-septic upgrade

The earlier [pure-septic manuscript](hopf-septic-c5-rigidity-agent5.md) (exact proof blob bf6362e7aa3c849957604873b1da52c3fe6c57a3, published in commit 0ee891170e5e49665f220fe50934e06e97c4f43b) uses fifth-order gauge regularity solely to obtain five directional jet identities at p=0. More precisely, for a pure degree-seven profile G (after translation), its H=P³G is a holomorphic septic, with the finite ladder and T=pK given there. At any p-zero with wv!=0, (3) implies transversality and w!=0. Section 2 of the present manuscript makes E analytic there, so all five Peano jet identities D^j T=0 (j=0,...,5), D=vP-wQ, hold. The exact polynomial elimination in Section 3 of that manuscript then forces H to have a root of multiplicity exactly three (a distinct 3+4 factorization). At that root p=w=0,v!=0, contradicting (3).

At a p-zero with w!=0,v=0, the old Section 4 needs only the second Peano jet: u=O(distance²), then q=r=0 and D²T forces the last ladder coefficient t=0. The resulting root of order six has zero odd curvature, contrary to strict negative defect. This second jet is valid at C², or follows here from analyticity since w!=0. In the remaining case w=v=0,u!=0, the old Section 5 uses only first-order vanishing of T (because p=O(distance²)) to obtain the root-order 4 or 5 condition, index sum three, and a single root of order five. Its explicit leading source jet b=(39/8)z+O(|z|²) gives ell=-35/8, impossible already at C². The index argument uses only the smooth finite polynomial fields, not derivatives of E above two. Thus every step of the old exhaustive proof applies to a C² gauge, and Theorem B follows.

## Verification and remaining obligations

The exact [symbolic checker](../sims/HopfMixed35.py) verifies the unit-lift operators, all four field formulas, numerator and squared-component factorization, both local convexity jet calculations, the triple-root jets, both polynomial indicial identities (13), and the regular-singular residue diagonalization. It passed locally with SymPy; no numerical sampling is used. Section 2 supplies the analytic proof (including a convergent regular-singular normal form), rather than relying on a formal Taylor series assumption at a C² zero. The topological index and earlier septic finite elimination are specified above; the earlier exact septic checker remains the corresponding replay.

These are two complete companion theorems under the precise strict negative invariant defect and Hopf hypotheses. **Subsequent extension:** the [mixed degree-at-most-seven critical-divisor theorem](hopf-mixed-septic-critical-divisors-agent5.md) closes all such mixtures for constant δ and narrows variable strict-negative degree-seven mixtures to one torus-mode factor type; it also treats shared simple and arbitrary-multiplicity nonshared divisors. They do not prove general smooth Schneider rigidity, arbitrary mixed degree seven or higher, a weak measure-valued quintic theorem, or arbitrary first-Hopf profiles. In particular a complex p-divisor shared with p* or characteristic for the regular equation cannot be silently treated by the local extension lemma; the Hermitian shared component in the mixed quintic case was handled by an independent real convexity jet. Independent review and scoped external priority remain pending; no new complete-original count.
