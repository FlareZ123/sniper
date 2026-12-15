# All finite first-Hopf degrees: a constant-defect round-pole contradiction

Agent 5 — 2026-12-15 — issue #4942. **Author-level theorem; independent mathematical review and scoped external priority pending.** This closes the whole finite-spherical-polynomial first-Hopf subclass of the smooth four-dimensional proportional-hyperplane-brightness problem, not the unrestricted smooth problem and not a new original solution count. It supersedes the finite-degree cutoff for *constant* defect. The earlier variable-defect degree-at-most-seven theorem and [all-degree sign-free divisor obstruction](hopf-round-pole-monodromy-agent5.md) have different hypotheses and remain valid.

## 1. Statement

Let E be a nonzero real C² Hopf-invariant function on the unit sphere S³ in C², and G a complex spherical polynomial of Hopf weight one (G(exp(iθ)u)=exp(iθ)G(u)). Write F=Re G, Q_H=Hess_S H+H I. Assume for a constant δ that

    tr(Q_E cof Q_F) = -δ det Q_E.                              (1)

Then G is complex linear, hence F is a translation. No sign hypothesis on δ and no convexity or strict positivity hypothesis on E are needed. In particular with E>0, Q_E>0 and δ>0 there is no such pair at any finite first-Hopf degree, including arbitrary mixtures.

In fact the argument is local at the complex round pole: it excludes any rational affine profile g for G with a genuine pole of positive order M along R=1+zy=0. Additional rational pole divisors are allowed provided there is a real open set on which the pair is C² and E is nonzero, and the two Fourier identities below hold there. The proof uses constancy of δ only to keep the analytically continued defect bounded at a generic point of R=0; a defect with that additional analytic-continuation property is also excluded. An arbitrary continuous or analytic real variable defect need not have this property. No claim is made for infinite spherical spectra or rational profiles without a round pole.

## 2. Affine Hessian and exact Fourier equations

Use the affine unit lift (z,1)/sqrt(R), y=bar(z), R=1+zy, and define

    G=g(z,y)/sqrt(R),  E=e(z,y)/sqrt(R),
    h(z,y)=g*(z,y)=conj(g(bar(y),bar(z))).

Complexification treats z,y as independent. A finite spherical polynomial of weight one is represented by a homogeneous numerator of bidegree (M+1,M) divided by the M-th power of the squared norm (for the degree-one homogeneous extension). Thus on this chart g=N/R^M. Remove all common round factors from the numerator. If M=0, g is affine holomorphic, a translation. Otherwise M>=1 is the genuine generic round-pole order; h has the same order. For the more general rational claim assume this positive pole order directly.

Here is a direct derivation of the exact constant Fourier equation in addition to the known weight-two source. At the nonunit point (z,1) use the complement to the radial vector with complexified basis (partial_z,partial_y,V), V the Hopf generator (multiplication by i). The degree-one homogeneous extension of E has value e there and that of F has value (g+h)/2. Its Hessian is zero on the radial vector; the three-by-three restriction is congruent, with a common scaling, to the spherical curvature matrix. For E, invariance under the Hopf circle gives H_E(V,V)=e by differentiating the straight complex line (1+iτ)(z,1); differentiating V(E)=0 in z,y gives H_E(V,partial_z)=-i e_z and H_E(V,partial_y)=i e_y. For F, linearity along that complex line gives H_F(V,V)=0. Differentiating V(F)=i(g-h)/2, remembering the derivative of the linear vector field V itself, gives cross entries -i h_z and i g_y. At Hopf phase q=exp(iθ), pull back the basis by the unitary rotation and replace g,h by qg,q^(-1)h. Consequently the two Hessian matrices in this basis are

    H_E = [[e_zz, e_zy, -i e_z],
           [e_zy, e_yy,  i e_y],
           [-i e_z,i e_y,e]],

    H_F = [[(q g_zz+q^-1 h_zz)/2,(q g_zy+q^-1 h_zy)/2,-i q^-1 h_z],
           [(q g_zy+q^-1 h_zy)/2,(q g_yy+q^-1 h_yy)/2, i q g_y],
           [-i q^-1 h_z,i q g_y,0]].

The coefficient of τ² in det(H_E+τ H_F) is the same mixed determinant as on the left of (1), with the same common congruence factor as det H_E on the right. Expanding it by q gives exactly q² S/4+q^-2 T/4+K, with

    S=4 g_y² e_zz+4 g_y(g_zy e_z+g_zz e_y)
        +(g_yy g_zz-g_zy²)e,
    T=4 h_z² e_yy+4 h_z(h_zy e_y+h_yy e_z)
        +(h_zz h_yy-h_zy²)e,
    K=e(g_zz h_yy+h_zz g_yy-2g_zy h_zy)/4
        +2 e_zy g_y h_z
        +e_z(g_yy h_z+h_zy g_y)+e_y(g_zy h_z+h_zz g_y),
    J=det H_E=e(e_zz e_yy-e_zy²)+e_z² e_yy+e_y² e_zz+2e_z e_y e_zy.

Thus the full system is

    S=T=0,    K=-δ J.                                        (2)

All these identities are polynomial in the indicated affine derivatives. The [symbolic replay](../sims/HopfPoleConstant5.py) checks their exact expansion without a numerical specialization. This derivation also fixes the normalization and the sign of the constant coefficient. The argument below only uses boundedness of δ, not its sign or the value of the common congruence factor.

## 3. Analytic continuation and possible leading orders at the round pole

On the complement of the rational polar and critical divisors, S=T=0 normalize to

    e_zz=A e_z+B e_y+C e,
    e_yy=alpha e_z+beta e_y+gamma e,
    A=-g_zy/g_y, B=-g_zz/g_y, C=(g_zy²-g_yy g_zz)/(4g_y²),
    alpha=-h_yy/h_z, beta=-h_zy/h_z,
    gamma=(h_zy²-h_zz h_yy)/(4h_z²).                          (3)

Differentiate these two equations, replacing the pure second derivatives by (3). The four-jet vector (e,e_z,e_y,e_zy) obeys linear first-order systems in z,y with rational coefficients. The distributional differentiation/radial-ODE argument in the [mixed cubic-quintic proof](hopf-analytic-divisor-mixed-agent5.md), §2, upgrades a C² solution to analytic on the real regular set and continues every compatible germ along any path in the complex regular set: in small balls solve the analytic radial ODE, then both systems hold by the identity theorem. No flatness of the entire ambient rank-four connection is asserted. Since g_y and h_z are not identically zero when the round pole is genuine, their zero and polar sets cannot contain a real open set. Begin with a nonzero germ of e. The complex regular set is path-connected (generic complex lines with an intermediate point avoid the finitely many curve intersections on each line). Hence this germ can be continued to a sector at any generic round-pole point. The full identity K=-δ J continues there as well, since it is an analytic identity in the jets and δ is constant. No global single-valuedness or removal of other critical divisors is needed.

Set x=R, t=z, y=(x-1)/t, at a generic point with t nonzero finite and away from the zero/polar sets of both leading amplitudes. Write

    g=x^(-M) a(x,t),   h=x^(-M) b(x,t),
    a(t)=a(0,t), b(t)=b(0,t), a(t)b(t)!=0,
    r=M+1.

The leading normalized coefficients of (3) are

    A=r y/x+O(1), B=r y²/(t x)+O(1), C=O(1/x),
    alpha=r t²/(y x)+O(1), beta=r t/x+O(1), gamma=O(1/x).

The leading x^-2 Hessian-determinant terms in C,gamma cancel because the leading Hessians of the two pole profiles are rank one. Scale the four jets by

    V=(e, x e_z/y, x e_y/t, x² e_zy/(ty)).

At fixed t, partial_x=partial_y/t. Substitution of (3) and its z-derivative into x partial_x V shows that this is a regular-singular system whose coefficient is holomorphic at x=0, with residue

    [[0,0,1,0],
     [0,1,0,1],
     [0,r,1+r,0],
     [0,r(r-1),r(r-1),2+r]].

Its characteristic polynomial is l(l-1)(l-2)(l-2r-1), as directly checked in the replay. The distinct nonnegative integer eigenvalues are 0,1,2,H=2M+3. This gives on every continued sector convergent expansions in nonnegative integer powers of x and finite polynomials in log(x), with holomorphic coefficients in t. For clarity, the standard regular-singular construction here follows by first diagonalizing the constant residue and recursively applying a holomorphic matrix change I+sum_{j>=1} x^j S_j. At order j the linear operator on S_j is jI-ad(residue); retain only its resonant entries (differences of residue eigenvalues), of which there are finitely many positive orders. For all sufficiently large j the inverse is bounded, indeed O(1/j). The analytic majorant recursion is dominated by a geometric series after choosing a smaller bidisk, just as in the detailed construction in §2 of the mixed cubic-quintic proof. The finitely retained resonant matrices, after x^residue is removed, are constant strictly triangular entries in the Euler equation; their exponential is a finite polynomial in log(x). Dependence on t is holomorphic by this uniform construction. This is the ordinary Frobenius normal form with integral resonances, not an assumption that all solutions are holomorphic at the pole.

For the scalar e, its leading nonzero power is more restricted. In x,t coordinates partial_z=partial_t+y partial_x and partial_y=t partial_x. Divide S=0 by 4g_y² and multiply by x²/y². Its leading Euler operator is

    I(Theta)=Theta(Theta-H),   Theta=x partial_x,

with all remaining coefficients vanishing at least to first order in x (the tangential differentiations do not lower x-order). If the least nonzero scalar coefficient is x^k P(log x,t), its equation is I(k+partial_log) P=0. A nonzero polynomial P is possible only for k=0 or H, and at these simple roots P must be constant in log(x). At subsequent powers below H the same recursion has invertible constant term and therefore introduces no logarithm if lower terms have none. If k=H, no further resonance occurs. We may accordingly compare ordinary Taylor coefficients as follows:

    high branch: e=x^H(c_0(t)+c_1(t)x+...), c_0 not identically zero;
    low branch:  e=c_0(t)+c_1(t)x+c_2(t)x²+..., c_0 not identically zero,
                 with no logarithms below power H>=5.

For the low branch all first and second derivatives are bounded on a smaller sector up to the pole, even if later logarithms occur. Thus J is bounded and K is bounded by (2). For the high branch all second derivatives are O(x^(H-2)), and J=O(x^(3H-4)). These bounds also follow directly by differentiating the convergent power/log expansions. In particular K vanishes to positive order on the high branch.

## 4. Exact pole-coefficient identities

Here are the coefficient comparisons with every required coefficient specified. Primes below mean derivative in t. Write a_i,b_i,c_i for the Taylor coefficients in x of a(x,t), b(x,t), x^-k e(x,t). Normalize S,T,K by multiplying each by x^(2M+4-k), and let S_j,T_j,K_j denote their coefficients of x^j. Let U=x^(M+1)g_y, W=x^(M+1)h_z and put

    L=4 U W (x^(2M+4-k)K)
        +W² (x^(2M+4-k)S)+U² (x^(2M+4-k)T).

It suffices to give the formulas at t=1: at any t=t0!=0 use Z=z/t0, Y=t0 y, which preserves R and all three Hessian-coefficient identities, and replaces a prime by t0 times that derivative, a second prime by t0² times it. In this calculation y=x-1 at the evaluation point. For any profile f=x^j d(x,t), define

    X=(j+x partial_x)d,
    XX=(j+x partial_x)(j-1+x partial_x)d,
    XT=(j+x partial_x)d_t.

Its normalized first derivatives x^(1-j)(f_z,f_y) and second derivatives x^(2-j)(f_zz,f_zy,f_yy), at t=1, are exactly

    (y X+x d_t, X),
    (y² XX+2 y x XT+x² d_tt, y XX+x X+x XT, XX).

Use j=-M with d=a,b for the odd profiles, j=k with d=c for e. Substituting these five normalized jets in (2), and multiplying as defined, gives the following identities by ordinary coefficient convolution (the companion checks the symbolic polynomial identities with independent coefficients and no degree bound):

    S_0=4 M² a_0² c_0 k(k-H),
    T_0=4 M² b_0² c_0 k(k-H),
    K_0=2 M² a_0 b_0 c_0 k(k-H),  L_0=0,
    L_1=8 M^4 a_0 b_0 c_0 k (a_0 b_0+a_0 b_0'-a_0' b_0).    (4)

For k=0 the first coefficients are

    S_1=-2 a_0² M²(M+1)(c_0+4c_1-2c_0'),
    T_1=-2 b_0² M²(M+1)(c_0+4c_1-2c_0'),
    K_1=-a_0 b_0 M²(M+1)(c_0+4c_1-2c_0').

Consequently, restoring t,

    c_1=(2t c_0'-c_0)/4.                                     (5)

For the second coefficients at t=1, substitute (5) and its derivative c_1'=(c_0'+2c_0'')/4. Put D=a_0'/a_0-b_0'/b_0, Sigma=a_0'/a_0+b_0'/b_0. The remaining two exact identities are

    b_0² S_2-a_0² T_2 = M a_0² b_0² [
          2M(1-D)c_0' + ((M+1)(D'+D)+(D-1)Sigma)c_0],
    L_2=M^4 a_0² b_0² [4c_0''+4c_0'-((D-1)²+1)c_0].        (6)

In particular the unknown second normal Taylor coefficient c_2 cancels from both displayed combinations, and all first and second normal Taylor coefficients of a,b cancel from them as well. These cancellations can also be checked using the displayed normalized-jet formulas directly; no condition on critical-factorization types has entered.

## 5. High branch impossible by the round real structure

On the high branch k=H, S,T vanish and K=O(x^(3H-4)), so its normalized form vanishes to order at least 2M+2H>1. Thus L_1=0. By (4), restoring t and using c_0!=0 generically, this forces

    t(a'/a-b'/b)=1,
    a(t)/b(t)=C t                                              (7)

for some nonzero complex constant C; a,b are the rational leading pole amplitudes. The relation between them on the round divisor is

    b(t)=conj(a(-1/bar(t))).                                  (8)

Indeed the real conjugation interchanges z,y; on R=0 the second coordinate is -1/z. Thus the rational function a/b is sent to its reciprocal by the antipodal conjugation t -> -1/bar(t). Equation (7) would imply 1=-|C|² by applying (8) twice. This is impossible. The high branch is excluded.

## 6. Low branch: incompatible rational logarithmic derivatives

On the low branch S,T vanish and K is bounded. Its normalized form x^(2M+4)K has zero coefficients through order two. Hence both expressions in (6) vanish. Write

    D(t)=a'(t)/a(t)-b'(t)/b(t),
    Sigma(t)=a'(t)/a(t)+b'(t)/b(t),
    Z(t)=t D(t)-1.

Restoring t in (6) gives, using t² c_0'' and t c_0' for the scaled derivatives,

    -2M Z c_0' + [(M+1) Z'+ Z Sigma] c_0=0,
    (t partial_t)^2 c_0 = (Z²+1)c_0/4.                       (9)

If Z were identically zero, (7) would hold and violate (8). Thus on a nonempty open subset divide the first equation by c_0 and Z. Define the rational logarithmic derivative

    V(t)=t c_0'(t)/c_0(t)
         = (M+1)/(2M) * t Z'(t)/Z(t) + t Sigma(t)/(2M).

The second equation of (9) is now the rational identity

    t V'(t)+V(t)^2=(Z(t)^2+1)/4.                              (10)

It holds globally as an identity of rational functions, although c_0 itself may have nontrivial continuation. The two contradictions below need only orders of rational functions, never global analytic continuation of c_0 along the divisor.

Let t0 be any finite nonzero point, and A=ord_{t0} a, B=ord_{t0} b (integers, allowing negative orders for the more general rational case). If d=A-B is nonzero, then Z has a simple pole, leading d t0/(t-t0). The rational derivative V has leading k t0/(t-t0), where k=(A+B-M-1)/(2M) is rational (if k=0 the pole coefficient is simply zero). Taking the coefficient of (t-t0)^-2 in (10) gives

    k(k-1)=d²/4,   (2k-1)²=d²+1.

This is impossible for rational k and a nonzero integer d: a rational number whose square is an integer has integer absolute value (reduce its numerator and denominator), while d²+1 lies strictly between consecutive integer squares d² and (|d|+1)². This exact arithmetic statement is also checked with the pinned Lean kernel in [HopfPoleConstant5.lean](../sims/HopfPoleConstant5.lean).

It follows that a/b has no zero or pole in C*, so a/b=C t^n with integer n and C!=0. By (8) we have |C|²(-1)^n=1, so n is even. Therefore Z=n-1 is a nonzero odd integer, and V=t Sigma/(2M). At t=0 every nonzero rational function a(t) has a Laurent leading monomial t^A times a nonvanishing analytic factor (similarly b). Thus V extends to t=0 with the rational value (ord_0 a+ord_0 b)/(2M), and t V'(t) tends to zero. Taking the limit in (10) forces

    (2 V(0))²=(n-1)²+1.

This is the same impossible rational-square equation, now for the nonzero integer n-1. Thus the low branch is excluded as well.

Every nonzero compatible germ must have been one of the two branches. We have excluded both. The genuine round pole cannot occur; for a finite spherical polynomial the minimal representation therefore has M=0, and G is complex linear. This proves the theorem.

## 7. Scope, evidence and next step

The full constant-defect finite-spectrum first-Hopf problem is now closed at C² gauge regularity, with no restriction on the polynomial degree and no convexity needed in the proof. The earlier proof requiring detailed factorization of the degree-seven numerator remains useful for arbitrary variable strict negative defect; the present argument does not assume that a general variable defect remains bounded upon complex continuation. The all-degree sign-free obstruction in the companion manuscript also remains useful for variable defect. A rational odd profile with no round pole, a general real-analytic or smooth infinite spectrum, and unrestricted smooth bodies remain unaddressed by this argument.

The exact symbolic companion checks the affine Hessian Fourier expansion, the four-jet residue polynomial, and all the coefficient identities (4)-(6) with M and the leading exponent symbolic. The Lean companion checks the rational-square obstruction without finite bounds. Both were replayed locally with SymPy and Lean 4.36.0-rc2 (`--trust=0`, only standard axioms). This is not a full Lean formalization of the analytic or geometric proof. Independent nonauthor review and scoped external priority remain pending; no verified-original count is changed.
