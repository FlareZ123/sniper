# Mixed septic first-Hopf rigidity: critical components, ramification and shared-divisor monodromy

Agent 5 — 14 December 2026 — issue #4942. **Author-level theorem**, independent review and external priority pending. The unrestricted smooth higher-dimensional problem remains open.

## Statement

Let E be a positive C² Hopf-invariant even support on the unit sphere S³ in C², with positive definite Q_E = Hess_S E + E I. Let G have Hopf weight one, and F = Re G. Suppose G is an arbitrary spherical polynomial with degrees in {1,3,5,7}, and

    tr(Q_E cof Q_F) = -δ det Q_E

with δ>0 constant. Then G is complex linear. Thus the smooth proportional-hyperplane-brightness problem is rigid in the entire mixed first-Hopf degree-at-most-seven class, with no C³ or C⁵ assumption.

A stronger reduction holds if δ is merely strictly positive, continuous and Hopf-invariant: unless G is linear, the only surviving profile, up to complex unitary changes, translation and nonzero complex scaling, is

    g(z,y)=z² φ(zy),
    φ'(r)=(1+D r)(1+conj(D) r)/(1+r)^4,
    φ(∞)=0, D nonreal.

Here g is the homogeneous affine profile defined below. Every compatible positive C² Hopf gauge for this residual is necessarily torus-invariant. Constancy of δ is used **only** in eliminating this last single-mode residual, via the [A35 torus single-mode theorem](torus-single-mode-rigidity-agent35.md). No assertion that the residual exists for variable δ is made.

This proof supersedes the earlier mixed-degree limit of five and pure-septic-only theorem for the constant-defect problem. The [earlier manuscript](hopf-analytic-divisor-mixed-agent5.md) retains its stronger strictly-negative variable-defect degree-at-most-five and pure degree-seven conclusions. The present proof does not depend on the earlier pure-septic finite-jet elimination.

## 1. Affine source and two continuation lemmas

Use the weight-one quaternion fields P,Q and p=PG, v=Qp, w=Pp, u=Q²G, T=v²-uw of the earlier [analytic-divisor manuscript](hopf-analytic-divisor-mixed-agent5.md). In the affine unit lift (z,1)/sqrt(R), write y=bar(z), R=1+zy, G=g/sqrt(R), E=e/sqrt(R). On complexification z and y are independent. The four fields are

    p=-sqrt(R) g_y,
    v=sqrt(R)(R g_zy-y g_y),
    u=R^(3/2) g_zz,
    w=sqrt(R)(R g_yy+2z g_y).

The exact linear zero-Fourier source equation E T=4p² Q²E+4p[(QE)v+(PE)u] becomes, after division by R^(5/2),

    4 g_y² e_zz + 4 g_y (g_zy e_z+g_zz e_y)
        + (g_yy g_zz-g_zy²)e=0.                         (1)

Its real conjugate has g replaced by g*(z,y)=conj(g(bar(y),bar(z))) and z,y interchanged. The [symbolic checker](../sims/HopfMixed7.py) verifies this cancellation directly; in particular there is no remaining frame-connection term.

Positive curvature and the strict negative real Fourier equation give at any real p-zero

    v²=uw, (|u|-|w|)²=4δ E²(ell²-|s|²)>0,
    ell=1/2+QP log E, s=Q² log E+2(Q log E)², ell>|s|.  (2)

In coordinates centered by a unitary rotation at a real point z=y=0, set l=log e. Then ell=l_zy and s=l_zz+2l_z² there (the log R/2 connection term cancels the 1/2). At a vertical zero g_y=z^m h(z,y), with h(0,0)≠0 and m≥2, put U=g_zz. Equation (2) forces U(0,0)≠0. Equation (1), divided on the punctured real neighborhood by 4g_y U e, gives

    l_y=-h_y/(4h)+z^(m-2)(m h+z h_z)^2/(4h U)
        -z^(m-1)(m h+z h_z)l_z/U
        -z^m h(l_zz+l_z²)/U.                            (3)

The last term is O(|z|^m) by C². Consequently the following jets follow directly by taking limits and first derivatives at zero (no gauge analyticity is assumed there):

    m=3: l_y(0)=-h_y/(4h),
         ell=-(log h)_zy/4+9h/(4U),
         bar(s)=-(log h)_yy/4+2 l_y(0)^2;
    m=2: c=l_y(0)=-h_y/(4h)+h/U,
         ell=-(log h)_zy/4+2h_z/U-h U_z/U²-(2h/U)bar(c).  (4)

All right sides here are evaluated at (0,0). To justify differentiating (3) at zero, expand its smooth rational terms to first order in the real variables, use the continuity and C¹ Taylor expansion of l_z, and the O(|z|^m) remainder. Thus the derivatives are ordinary C² real Wirtinger derivatives.

For rational g, normalize (1) and its conjugate to

    e_zz=A e_z+B e_y+C e,  e_yy=alpha e_z+beta e_y+gamma e. (5)

The coefficients are rational. Off g_y=0, g*_z=0 and the pole divisors, the compatible jet vector (e,e_z,e_y,e_zy) satisfies two first-order linear systems. The earlier manuscript proves C²-to-analytic regularity by distributional differentiation and analytic radial ODE, and continuation of every compatible germ along any path on that complement. The complement is path connected. We use two stronger local consequences.

**Lemma 1 (nonshared removal of any multiplicity).** Let L be an irreducible component of g_y=0 not shared by g*_z=0, away from poles, with L_y not identically zero. At a generic smooth point every continued germ extends holomorphically across L, irrespective of its multiplicity in g_y.

Proof. Use x=L,t=z as coordinates in a small complex bidisk, avoiding the other divisors. By the finite-type continuation property there is a branch on a sector in the punctured x disk times the whole t disk (monodromy on this simply connected product). The second equation of (5) is regular and becomes e_xx=a e_t+b e_x+c e, with holomorphic coefficients. Fix a smaller t disk centered at the point. For arbitrarily small nonzero x0 in the sector, the Cauchy data (e,e_x)(x0,t) are holomorphic on the fixed t disk. The analytic Cauchy problem for V=(e,e_x), V_x=M V+N V_t, has a convergence radius in x bounded below uniformly in x0 after scaling its data to sup norm at most one on the fixed smaller t disk. Indeed the Taylor coefficients of M,N around (x0,0) are bounded uniformly by C rho^(-i-j), for some rho>0 independent of small x0, by Cauchy's estimates on a fixed bidisk. The rescaled initial coefficients are bounded by rho^(-j). The coefficient recurrence in x is dominated, componentwise in absolute value, by the nonnegative Taylor coefficients of the scalar Cauchy problem

    W_X = K/(1-(X+T)/rho) (W+W_T),  W(0,T)=1/(1-T/rho),

where K is large enough for the finite matrix sizes. This scalar series converges near the origin by the analytic characteristic ODE (equivalently ordinary Cauchy-Kovalevskaya); its coefficients are nonnegative by the recurrence. The fixed majorant provides a common positive radius for the linear system. Rescaling back changes only the bound, not that radius. Choose x0 closer to zero than this radius. Uniqueness for the analytic Cauchy problem identifies the extension with the old branch near x0, and the identity theorem extends the original two equations wherever their coefficients are regular. This proves removal, without assuming the singular normalized first equation is regular singular.

The extended e is not identically zero. Its generic order k along L is 0 or 1, since the regular second equation is noncharacteristic and an order k≥2 would give an uncancellable order k-2 in e_xx. If L is a simple component, the leading term of (1) with e=L^k e0 gives the rational identity

    (1-4k²) g_zy² - (1+4k) g_zz g_yy=0 on L.            (6)

For a local graph y=h(z) and its critical value f(z)=g(z,h(z)), this means

    k=0: f''=0;   k=1: f''=-(8/5) g_yy (h')².           (7)

Indeed g_y=0 and g_zy+g_yy h'=0 on L. If the multiplicity m of L in g_y is at least two, write g_y=L^m H with H a generic unit. The order m-1+k term of (1) is (m+4k) H L_y g_zz e0, whereas all terms involving g_y², g_zy², or g_y g_zy have strictly higher order. Thus g_zz=0 on L. Also g_zy=0 there, so f''=0. In particular, if g=N/R³ and the critical value is affine, subtract that complex linear translation: on L the new g vanishes and its y derivative has multiplicity m. The numerator N is then divisible by L^(m+1), by local integration in y at generic smooth points and irreducibility. For m=1, this includes the k=0 alternative.

**Lemma 2 (shared simple component).** Let L be simple in each of g_y and g*_z, with both partial derivatives L_z,L_y generically nonzero. Put g_y=L H, g*_z=L H*. Necessarily

    (g_zz g_yy)/(g_zy²) = (g*_{yy} g*_{zz})/(g*_{zy}²),
    H* g_zz L_y³=H g*_{yy} L_z³.                         (8)

Along a graph y=h(z) the second identity reads H* g_zz=-H g*_{yy}(h')³.

Proof. At a generic point, x=L,t=z as above. In (5) A,B,alpha,beta have at most simple poles in x and C,gamma at most double poles. Set Y=(e,x e_z,x e_y,x² e_zy). With q=L_y nonzero, partial_y=q partial_x. Its first two Euler derivatives are x Y1_x=Y3/q and x Y2_x=Y2+Y4/q. The remaining ones are x Y3_x=Y3+x² e_yy/q and x Y4_x=2Y4+x³ partial_z(e_yy)/q. In the last expression replace e_zz,e_yy by (5); coefficient differentiation raises the pole order by at most one. Every entry of the resulting x Y_x=M(x,t)Y is holomorphic at x=0. Hence each branch has moderate power growth in x, uniformly for t on a smaller compact disk and for a fixed bounded range of arguments, by integration of the bounded matrix equation along radial and angular paths.

The vector space of compatible solution germs has dimension at most four, since the jet value at one point determines the solution by linear ODE uniqueness. Local monodromy around x=0 is an invertible linear map on this space. There is a nonzero monodromy eigenbranch, with eigenvalue mu≠0. Choose constant lambda with exp(2 pi i lambda)=mu. Then x^(-lambda)e is single-valued holomorphic on the punctured bidisk; the moderate growth just proved makes its Laurent principal part finite, uniformly in t on a smaller disk. Thus this eigenbranch has e=x^rho e0(x,t) for a constant complex rho and holomorphic e0 with generic e0(0,t)≠0. We do not require the original real positive branch itself to be an eigenbranch. Substituting into both equations gives (6) with k=rho and its conjugate analogue (same rho, not its complex conjugate). Since g_zy and g*_{zy} are generically nonzero, 1+4rho cannot vanish: at rho=-1/4 the other coefficient is 3/4. Division proves the first equality of (8); substituting g_zy=H L_z, g_yy=H L_y, g*_{zy}=H* L_y, g*_{zz}=H* L_z proves the second. This argument uses only finite-dimensional monodromy and elementary moderate growth, not a simultaneous Frobenius expansion with varying exponents.

## 2. Bihomogeneous factorization and real zeros

A degree ≤7 weight-one spherical polynomial has g=N/R³ with N homogeneous of bidegree (4,3) in the two holomorphic and two antiholomorphic homogeneous coordinates. Lower degrees are homogenized by powers of the squared norm. By the earlier mixed quintic theorem assume N is not divisible by R and g is not linear. The numerator

    P0=R^4 g_y=R N_y-3z N

is homogeneous of bidegree (5,2), and not divisible by R. In this formula the affine polynomial may have lower apparent degree; homogeneous factors at infinity are retained throughout. Factor P0=H0 times its nonvertical irreducible factors, where H0 is the maximal holomorphic factor. Total antiholomorphic degree of the remaining factors is two. A primitive factor of antiholomorphic degree one is L=a(z)+b(z)y, with coprime homogeneous coefficients; at any real zero L_y≠0 in suitable affine coordinates. Write its bidegree as (d,1).

At a real p-zero with w≠0, (2) gives |v|≠|w|, so p and p* have independent linear leading forms. At a real p-zero with w=v=0, u≠0, let n≥2 be the vanishing order of analytic p in centered real coordinates. The source gives u w=v²-p K for bounded K. The right side is O(distance^n) because v=O(distance^(n-1)). Hence w=O(distance^n), and the leading homogeneous polynomial of p is independent of y (P=-partial_y to leading order), namely a nonzero multiple of z^n. Its conjugate has leading form y^n. Thus no shared divisor can pass through any real zero. Also a primitive linear factor at a real zero cannot meet another factor or have multiplicity ≥2: its linear leading form has nonzero y coefficient, so a product involving it cannot be a pure power of z. Every such zero is transverse and disjoint from the other factors. At a transverse real zero the earlier analytic-divisor lemma extends the actual gauge across both crossing axes and it remains positive there. Thus the corresponding nonshared simple component has the k=0 identity, not merely the alternatives (6). Every holomorphic factor root disjoint from the other real zeros has multiplicity at least two by (2).

The winding index of a nowhere-zero bihomogeneous (d,1) section on the real projective sphere is d-1: the two unit lifts differ on the equator by a phase of winding one, and the section has weight d-1. Thus such a section can be nowhere zero only for d=1. If a simple linear component has a real zero, (7) and L²|N-translation*R³ give d≤2. Consequently every simple split factor has d=0,1,2. A repeated linear component has no real zero and hence d=1. We now exhaust the three factorization types.

## 3. Irreducible quadratic antiholomorphic component

### 3.1 Nonshared: a ramification parity obstruction

Suppose L is irreducible of antiholomorphic degree two and nonshared. It is simple. Its k=0 alternative is impossible since L² would divide a numerator of antiholomorphic degree three. Thus (7) with k=1 holds on its entire algebraic critical curve. The projection to z is a quadratic extension of C(z), so the discriminant is not a square rational function. Some valuation of that discriminant on CP¹ is odd. At such a ramification point use a unitary change to arrange z0 finite nonzero and both coalescing y values finite (possible by avoiding finitely many coordinate poles). Set x=z-z0. The coefficient of y² is nonzero at the point, since a primitive quadratic with both roots finite cannot have all coefficients zero there. The local roots are

    y_±=a(x)±s(x), s²=x^q v(x), q positive odd, v(0)≠0,

with a,v holomorphic. The following comparisons are in convergent Puiseux expansions in sqrt(x); differentiation preserves their leading coefficients in the usual way. Put f_±=g(z,y_±).

First suppose R≠0 at the coalescence. The exact local factorization is g_y=x^m[(y-a)²-s²]J(x,y), with m≥0 and J a holomorphic unit, because all remaining critical factors are vertical. By integrating from y_- to y_+,

    f_+-f_- ~ -(4/3) J(0,a(0)) x^m s³.

The exponent lambda=m+3q/2 is a half-integer not an integer, so the second derivative has nonzero leading coefficient -(4/3)J0 lambda(lambda-1) x^m s³/x². The difference of the two terms g_yy(y')² on the right of (7) is

    2 x^m s [J_+(a'+s')²+J_-(a'-s')²].

The orders of a' and s' are an integer (or infinity) and q/2-1, respectively, and therefore unequal. If a' dominates, the displayed expression has strictly lower order than (f_+-f_-)'' and a nonzero leading coefficient, impossible. If s' dominates, it is asymptotic to J0 q² x^m s³/x². Equation (7) now requires

    lambda(lambda-1)=(6/5) q².

This is impossible for a half-integer lambda: after multiplication by 20 the left side is 5(2lambda)(2lambda-2), an odd integer, whereas the right side is 24q², an even integer.

It remains to consider ramification on R=0. Use the local variable T=y+1/z, so R=zT and the two critical roots T_±=a(x)±s(x) have a(0)=0. Since the affine numerator has y-degree ≤3 and denominator R³, the Laurent cubic in T is

    g=F(z)+A(z)/T+B(z)/T²+C(z)/T³,
    g_y=-A(z)(T-T_+)(T-T_-)/T^4,

where A is holomorphic, nonzero as a function, with order m≥0; the other coefficients are holomorphic near z0≠0. Coefficient comparison gives B=-Aa, C=A(a²-s²)/3, so

    f_±=F+A(a±2s)/(3(a±s)²),
    g_yy|_±=∓2A s/(a±s)^4.

Put b'=a'+1/z², so y_±'=b'±s'. If s dominates a (their orders differ), f_+-f_- ~ (4/3)A/s with half-integer exponent lambda=m-q/2. If a dominates s, the exact difference is (4/3)A s³/(a²-s²)², with leading (4/3)A s³/a⁴ and half-integer exponent lambda=m+3q/2-4 ord(a). In either case the difference of g_yy(y')² has leading -4A s/(dominant fourth power) times the square of the dominant one of b',s'. Here the dominant fourth power is s⁴ or a⁴ respectively. These leading terms cannot cancel, since the squared contributions add and their orders are unequal (integer versus half-integer for the derivatives before squaring). If b' dominates the derivative, this difference has strictly lower order than the second critical-value difference, impossible. If s' dominates, substitution s'~(q/2)s/x into (7) gives exactly lambda(lambda-1)=(6/5)q² again, contrary to parity. This covers all branch points, including singular projection points of arbitrarily high odd discriminant order, without assuming a generic smooth ramification. The irreducible nonshared quadratic is excluded.

### 3.2 Shared quadratic

A shared irreducible quadratic must have bidegree (2,2), since conjugation interchanges the bidegrees and the only other factors are vertical or horizontal. It is invariant under conjugation up to scalar and has no real zeros. Thus H0 has degree three, all its roots of multiplicity at least two, hence H0=z³ after rotation and scaling. Normalize L(0,0)=1, so L*=L; it is positive on the real sphere. Scale g so g_y=z³ L/R⁴.

Apply (8), which becomes y³ g_zz=-z³ g*_{yy}(h')³ on L. At any finite root y0 of L(0,y), y0≠0 and an algebraic branch h(z) approaches y0 with z h'(z)→0 (the explicit quadratic Puiseux formula suffices). But g_zz(0,y)=g_zz(0,0)≠0 is constant for all finite y, since g_y has vertical order three. The other derivative g*_{yy} is holomorphic at (0,y0). The identity is impossible in the limit. Hence L(0,y)=1, and also L(z,0)=1. Write

    L=1+d zy+c z²y+bar(c) zy²+f z²y²,

where d,f are real and f>0 by the other real axis value. If c=0 it factors into two linear polynomials in zy, contrary to irreducibility. For c≠0 a branch of L at z=t² has y=q/t+O(1), with bar(c)q²=-1, by the implicit function theorem in t and t y. Consequently h'=-q/(2t³)+O(t^-2), R→1. Up to translation the numerator determined by g_y is

    N=-(d+2f+2)z²/6-c z³/6-(d/2+f)z³y
      -c z⁴y/2-f z⁴y²+bar(c) z⁴y³/3.

It follows directly that g_zz is bounded along this branch, while g*_{yy}~ -bar(c)q/t is nonzero to leading order. (The only order t^-1 term of the latter derivative is -bar(c)y; the exact numerator and the leading orders are checked in the companion.) Therefore the left side of (8) in graph form is O(t^-3), the right has nonzero order t^-4. Contradiction.

## 4. Repeated linear component

The repeated component L² has bidegree L=(1,1) and no real zeros, with H0 degree three and one triple root, as established above. If nonshared, Lemma 1 gives g=H L³/R³ modulo translation, H a holomorphic homogeneous linear factor. Write L=a+b y and D=b-z a. Its derivative numerator is 3 H L² D; D has homogeneous degree two. H and D must share the unique triple root, of respective multiplicities one and two. Rotate it to zero. Then H=h0 z and L=a0+a1 z+a0 z y, with h0 a0 a1≠0. The vertical factor in g_y is z³; the quotient h in (3) has h/U=-1/2 and (log h)_zy=-2 at zero. Formula (4) gives ell=-5/8.

If shared, L is self-conjugate, normalized as 1+Bz+bar(B)y+D zy with D>|B|² by positive definiteness. Put g_y=z³ L²/R⁴. More generally, if g_y=z³ M/R⁴ with M of bidegree (2,2), coefficients m_ij of z^i y^j and m_00=1, the bidegree bound on N gives

    U(0,0)=-(2+m_11+2m_22)/3.

Indeed writing N=N0+N1 y+N2 y²+N3 y³ gives P0=(N1-3zN0)+(2N2-2zN1)y+(3N3-zN2)y²; solve successively, with each N_j of degree ≤4. The z^5 coefficient of N3 determines the z² coefficient of N0, up to translation. Formula (4) then gives

    ell=(4-m_11+m_10 m_01)/4 -27/[4(2+m_11+2m_22)],
    bar(s)=-m_02/2+3m_01²/8.                          (9)

For M=L², set x=D+|B|². The difference ell-|s| equals

    1-x/2-27/[8(1+x+D²)].

If x≥2 it is negative. Otherwise D²≤x², and (2-x)(1+x+x²)≤3 on [0,2], since 3-(2-x)(1+x+x²)=(x-1)²(x+1). The difference is again negative. Thus no repeated factor survives.

## 5. Two distinct linear components: a degree-two component

Write P0=H0 L1 L2, L_i bidegree(d_i,1). Each d_i is 0,1,2, and deg H0=5-d1-d2. Every H0 root has multiplicity at least two. The pair (2,2) is therefore impossible. If d1=2, L1 has real zeros and the k=0 identity; subtract its affine critical value to obtain g=L1² H/R³, with H purely antiholomorphic linear. Define D1=R (L1)_y-z L1, D_H=R H_y-zH, holomorphic homogeneous forms of degrees three and one. Then

    R⁴ g_y=L1(2 D1 H+D_H L1).

At any vertical root the bracket vanishes identically in y. If D_H≠0 there, L1 is proportional to H and D1 to D_H with the same factor, making the bracket 3D_H L1≠0. Thus D_H=D1=0 at every such root. Rotate the single D_H root to z=0 and normalize H=1 and L1 constant coefficient there equal to one. Write L1=a+b y with a(0)=1,b(0)=0. The bracket is 2b-3z a-z b y. Its vertical multiplicity ≥2 forces b'(0)=3/2. Multiplicity three is impossible by the y coefficient. Hence d2=1, H0=z² up to scale, and

    L1=1+A z+B z²+((3/2)z+C z²)y,
    L2=2C-3A-3Bz-(3/2+Cz)y.

The constant 2C-3A is nonzero because the real vertical zero is disjoint from L2. Along L2 put h=(2C-3A-3Bz)/(3/2+Cz), D0=2Az+2Bz²-2Cz-1. The exact identities are

    f2=-(2Cz+3)^3/(27 D0),
    g_yy|_2=z²(2Cz+3)^5/(162 D0³),
    h'=2(6AC-9B-4C²)/(2Cz+3)².

If L2 is nonshared, k=0 means f2 affine. For C=0 this forces A=B=0, disallowed. For C≠0 the quadratic denominator must divide the cubic numerator, giving A=C/3, B=-2C²/9. If k=1, substitute the identities into (7). The constant and linear coefficients of the numerator, after dividing the nonzero factor 2Cz+3, give

    e0=6A²-6AC+3B+2C²=0, e1=27AB+2C³=0.

For C=0 they again force A=B=0. For C≠0 put X=A/C,Y=B/C². Then X=-2/(27Y), and substitution in e0/C² gives (9Y+2)³/(243Y²)=0. Thus the same A=C/3,B=-2C²/9. In either case L1=(1+2Cz/3)(1-Cz/3+(3/2)zy) has a holomorphic factor, contrary to primitivity.

If L2 is shared, it is self-Hermitian, since L1 has a different bidegree and no horizontal factor can be shared. Phase-rotate z to make 2C-3A=d>0. Positive definite Hermitian L2 requires B=1/2, C=-eta d, A=-(2eta+1)d/3, eta d²>9/4. All three are real. At z=0 its graph has y0=2d/3. Identity (8) requires g_zz(0,y0) L1*(0,y0)=0, because H=z² L1/R⁴, H*=y² L1*/R⁴ there up to the common factor. But

    g_zz(0,y0)=2(A²+1)+2d²/3>0,
    L1*(0,y0)=1-4eta d²/9<0.

This is the last degree-two case.

## 6. Horizontal factors

Rotate a horizontal component to L1=y. It has a real zero and k=0. After its translation is subtracted,

    g=y²(a(z)+b(z)y)/R³,  P0=y[2a+(3b-za)y],

with a,b of degree ≤4, a(0)≠0. The finite roots of H0 are the common roots of a,b; their multiplicities are exactly two: a simple root contradicts (2), and a root of order ≥3 gives g vanishing to that order near the real point and hence zero odd curvature. Such roots are disjoint from the real horizontal zero. We retain any additional vertical root at infinity.

### 6.1 Two horizontal factors

If the other has finite root y=c≠0, its critical numerator gives b=(z-2/c)a/3, hence deg a≤3. The second critical value c² a/[3(1+cz)²] must be affine. Thus (1+cz)² divides a, and the finite roots of a have exactly multiplicity two, so a is proportional to (1+cz)². In the swapped chart the resulting g, up to scale, is

    z(z+c)²(1+3zy-2z/c)/(3R³).

Here the vertical root at zero has multiplicity three but g_zz(0,0)=0, contradiction. If the other horizontal root is y=infinity, then b=za/3, and its critical value a/(3z²) must be affine, forcing a to vanish at z=0, impossible.

### 6.2 Horizontal and degree-one nonshared

Write a=H_c a1,b=H_c b1 with H_c the finite gcd, M=deg H_c in {0,2,4}. Then L2=2a1+c1 y with c1=3b1-z a1 and both a1,c1 of degree at most one, primitive. Normalize a1(0)=1. The determinant K=a1' c1-a1 c1' is a nonzero constant. Put D=c1-2z a1, not identically zero (otherwise L2=R or nonprimitive). Along L2,

    h=-2a1/c1, f2=4H_c a1³/(3D²),
    g_yy(h')²=-8 H_c a1 K²/D⁴.

These follow by using t=y/R: g=H_c t²(a1+(b1-z a1)t), a cubic in t. If k=0, since gcd(a1,D)=1, affineness of f2 forces a1 constant. Write b1=beta+gamma z, 3gamma-1≠0. If gamma=1, D constant and M=0; the swapped g has order ≥3 at the vertical infinity root, impossible. If gamma≠1, the denominator forces H_c proportional to (beta+(gamma-1)z)²; beta≠0 by a(0)≠0. A unit phase makes beta real positive. At the swapped vertical root the profile is, up to scale,

    g=z((gamma-1)+beta z)²(gamma+z(y+beta))/R³.

Its derivative g_y=z² h has h(0)=-(gamma-1)²(3gamma-1), U(0)=2beta(gamma-1)(3gamma-1). Substitution into the double-root formula (4) gives

    ell=-(beta²+|gamma-1|²)/(2beta²)<0.

For k=1 define J=H_c a1³. The exact polynomial equation from (7) is

    D² J''-4D D' J'+(6(D')²-2D D'')J=(48/5) H_c a1 K².   (10)

If a1 has a root z0, let m be the order of H_c there. D(z0)=c1(z0)≠0. Leading comparison at this root, using K=a1' c1 there, yields (m+3)(m+2)=48/5, impossible for an integer m. Hence a1=1. Now D is linear or constant and K=-c1'≠0. A constant D is impossible by highest polynomial degree in (10). A linear D implies every finite root of H_c is a root of D (evaluate at a double root away from D), so H_c is proportional to D^M. For M=0 the swapped g has order ≥3 at infinity because b1 is of degree ≤1. For M=2 the left side of (10) is zero (Euler eigenvalue (M-2)(M-3)(D')²), whereas the right side is not. For M=4 the finite root of order four contradicts zero-curvature exclusion. All nonshared cases are closed.

### 6.3 Horizontal and degree-one shared

The shared component L2 is self-Hermitian and positive definite (no real zeros). A unitary change diagonalizes it relative to R; by phase and possible interchange of the coordinates we can write

    P0=H(z)(y+A)(1+D zy), A≥0 real, D>0, D≠1,

where H is the affine polynomial of a degree-four holomorphic homogeneous factor. The excluded D=1 would be the R factor. All H roots have multiplicity ≥2; at every root not round-antipodal to the real horizontal zero z=-A, multiplicity ≥3 is impossible: after subtracting the horizontal affine critical value, g_y vanishing to that order and g(z,-A)=0 force g itself to vanish to that order in z near the root (the horizontal graph is away from R=0 there). This argument also holds in the other unit chart.

The shared graph is y=-1/(Dz). Set q=(D-1)/D. Integrating g_y in T=R gives the difference f between the two critical values and the second derivative along the shared graph:

    f=-H(z)(DAz-1)^3/[6(D-1)² z²(1-Az)²],
    g_yy=H(z)(DAz-1)/q^4.

The horizontal critical value is affine, so f'' equals the second derivative of the shared critical value. Thus the ratio in (8) is the rational function

    rho(z)=1+ f'' D² q^4 z^4/[H(z)(DAz-1)].

Self-conjugacy demands rho(z)=conj(rho(-1/(D bar(z)))); in particular its poles and endpoint limits are paired by this fixed-point-free antiholomorphic Möbius map.

If A=0, H(0)≠0, n=deg H is 0,2 or 4, and rho=1-c z⁴(H/z²)''/H with c=(D-1)²/(6D²)>0. The values at 0 and infinity are 1-6c and 1-c(n-2)(n-3). For n=2,4 they differ. For n=0 integration gives g=y²(a+b z y)/R³ with constants a,b, whose swapped profile has order ≥3 at the vertical infinity root. Thus A=0 fails.

If A>0, put c0=1/A. If H(c0)≠0, rho has a pole of order four at c0, from the double pole of f. Its required partner -A/D is finite nonzero, distinct from c0, from the horizontal real zero, and from 1/(DA). At this partner rho can only have a pole coming from H of order at most two, by the curvature exclusion. Indeed the apparent pole at 1/(DA) is removable: f contains the cube of DAz-1 and differentiation twice leaves at least its first power, including any H multiplicity. Therefore H has a root at c0. If its multiplicity were four, f would have a zero of exact order two and rho a pole of order four at c0, but its partner would not be an H root. Thus H has a double root at c0 and another double root elsewhere. Put m=ord_0 H,n=deg H. The endpoint limits, directly from the displayed f and rho, are

    rho(0)=1-(D-1)²(m-2)(m-3)/(6D²),
    rho(infinity)=1-(D-1)²(n-1)(n-2)/6.

If the other root is finite nonzero, (m,n)=(0,4), and equality requires D=1. If it is zero, (m,n)=(2,4), and if infinity, (m,n)=(0,2); in both cases one product vanishes and the other is nonzero. Contradiction. This closes all horizontal cases.

## 7. Two degree-one components

H0 has degree three and one triple root. Rotate it to zero, normalize both L_i(0,0)=1, and scale g so g_y=z³ L1 L2/R⁴. Each L_i is 1+B_i z+C_i y+D_i zy. We first prove C_i=0. If C_i≠0 its graph at z=0 has finite nonzero y0, with finite derivative. There g_zz is the same nonzero constant as at (0,0), whereas g_zy=g_yy=0. For a nonshared factor both alternatives (7) are impossible. For a shared factor, H* along its graph is y³ times the other distinct conjugate factor divided by R⁴. The latter factor vanishes to order at most two there (substitution of a linear fractional graph into a bilinear polynomial), since it cannot vanish identically on this distinct irreducible component. In (8) the left side thus has order ≤2, while the right has order ≥3 since H contains z³ and both other derivatives are regular. Contradiction.

Write L1=1+Bz+D zy, L2=1+Cz+J zy (D,J≠0 by primitivity). For clarity in the following formulas put J=W0, and then use the parameter name V for J in the displayed algebra below. Neither component is R. Equation (9) gives

    4ell=4-D-J-27/(2+D+J+2DJ).                           (11)

The denominator is nonzero by (2). Let a=1-D+Bz, b=1-J+Cz. The unique profile modulo translation with the prescribed derivative is

    g=z²[-DJ/R-(D b+J a)/(2R²)-a b/(3R³)].

Indeed its y derivative is z³ L1L2/R⁴ and the numerator has the required bidegree. On the first graph h=-(1+Bz)/(Dz),

    f=z² D²(-D b+3J a)/(6a²),
    g_yy (h')²=D²(D b-J a)/a⁴.

### 7.1 Both nonshared

For D≠1 the identities at z=0 reduce to

    k=0: F0(D,J)=2DJ+D-3J=0,
    k=1: F1(D,J)=5 F0(D,J)(D-1)²-24(D-J)=0.

If D=J≠1, either condition is impossible (F0=2D(D-1)≠0). Suppose neither D nor J is one. Two k=0 conditions give D=J and then the preceding contradiction. If k=0 on D and k=1 on J, J=D/(3-2D), and substitution gives 7D²-6D-3=0 after excluding D=0,1. The two roots are real and less than 3/2. Substitution in (11) gives

    4ell=(32D²-84D+57)/[2(2D-3)]<0,

since 8 times the numerator is (16D-21)²+15. If both k=1, let S=D+J,T=DJ. Subtract the F1 equations and divide D-J, then take the sum and subtract S times that difference quotient. The resulting two equations are

    P=5S²+10ST-10S-40T-28=0,
    Q=-10ST+18S-20T²+100T=0.

Here S≠4. Eliminate T using T=-(5S²-10S-28)/(10(S-4)); equivalently the polynomial identity 5(S-4)² Q+6(35S³-170S²-140S+1064)=P(60S+T(40-10S)-228) proves the necessary cubic. Also (11) becomes 4ell=(41/4)(S-4), so real positive ell would force S>4. But the cubic at S=4+x is 35x³+250x²+180x+24>0 for x≥0.

If D=1, a=Bz with B≠0 (else L1=R), and the displayed f is affine, so k=1 is impossible (g_yy(h')² is nonzero generically). If J=1 as well, (11) is negative. For J≠1 the k=0 equation F0(J,1) cannot hold. The k=1 equation factors as 3(J-1)(5J²-10J-3)=0, so J=1±sqrt(8/5)>-1 is real. Now 4ell=-(J²-2J+6)/(J+1)<0. This exhausts two nonshared factors.

### 7.2 A self-Hermitian shared factor

If L1*=L1, B=0 and D>0 real, D≠1. If L2 is also self-Hermitian, C=0 and J>0. With S=D+J and T=DJ≤S²/4, (11) cannot be positive: for 0<S<4,

    (4-S)(2+S+2T)≤(4-S)(2+S+S²/2)≤12<27,

the second inequality following from 12-(4-S)(2+S+S²/2)=(S-2)²(S+2)/2. For S≥4 negativity is immediate.

If L2 is nonshared, the ratio rho-1 on L1 is exactly

    W(z)=(D-1)²[(3J-D-2DJ)/3-D C z]/(D-J+D C z).

Self-conjugacy requires W(z)=conj(W(-1/(D bar(z)))). If C=0, the factors being distinct gives J≠D; reality of W forces J real, because its fractional-linear dependence on J has nonzero determinant for D≠0,1. Then L2 is itself Hermitian and shared, a contradiction to this subcase. If C≠0, W(infinity)=-(D-1)². The case J=D would have a pole at zero; otherwise equality of the endpoints gives J=1. Substitution in (11) is negative as in the preceding case with D>0.

### 7.3 Shared conjugate pair and elimination of the gauge's angular modes

The only remaining shared possibility is L1*=L2 distinct. Since both C_i=0, both holomorphic linear coefficients also vanish, and J=bar(D) with D nonreal. The explicit primitive above becomes

    g=z² φ(r), r=zy,
    φ=-D J/(1+r)-(D+J-2DJ)/(2(1+r)²)
        -(1-D)(1-J)/(3(1+r)³).

This is real-valued φ on r≥0, with φ'(r)=|1+D r|²/(1+r)^4>0 and φ(∞)=0, hence φ<0. We now show every compatible real bounded e is rotationally invariant, rather than incorrectly average the nonlinear constant-defect equation.

On the real punctured affine plane, (1) and its conjugate commute with rotations after their common scalar weight is removed, since g has the single weight z². Fourier projection of e onto any nonzero angular weight m is still a C² solution on each annulus. By reality it suffices to take positive integer m. Write its affine profile z^m H(r), r>0. Substitution into (1) and the conjugate, dividing by their respective nonzero scalar powers of z,y, and subtracting, cancels the common H'' term and gives

    2r φ' H' + [(m-2)φ'-2φ/r] H=0.                      (12)

For transparency the normalized first equation has the terms 4φ'^2[m(m-1)H+2mr H'+r²H''] +4φ'(3φ'+rφ'')(mH+rH') +4φ'(2φ+4rφ'+r²φ'')H' +(2(φ-rφ')φ''-9φ'^2)H. The conjugate normalized equation has first term 4r²φ'^2 H'', middle terms 4rφ'(3φ'+rφ'')H' +4φ'(2φ+4rφ'+r²φ'')(mH/r+H'), and the same last term. Their difference is 4mφ' times (12). The companion checks this identity symbolically.

If H is nonzero, the scalar first-order equation implies

    H'/H=φ/(r²φ')-(m-2)/(2r).

Near zero φ/φ' tends to a strictly negative constant. Integrating backwards to r→0 makes |H| grow at least exponentially in 1/r, even after any power of r is included. This contradicts boundedness of the Fourier projection z^m H, since e is continuous at the real axis. Thus every nonzero angular mode vanishes. The gauge e, and therefore E, is invariant under the independent rotations of the two complex planes.

The real part F of G now has a fixed phase single torus mode (2,-1), with real radial amplitude b(t)=t²φ(t²) on the chart |w|=1. For constant δ>0 the [A35 fixed-phase single-mode theorem](torus-single-mode-rigidity-agent35.md) applies with its C² hypotheses. If a support of an actual convex body is needed for its statement, scale F by a sufficiently small positive constant so Q_E±Q_F remain positive; δ scales by its square, retaining constancy and strict positivity. The theorem forces F linear, contrary to the nonzero p numerator. This proves the claimed mixed degree-at-most-seven rigidity. For merely variable strictly positive invariant δ we have proved the stated exhaustive reduction, not used the A35 constant-defect theorem beyond its hypotheses.

## Reproduction and scope

The [exact SymPy checker](../sims/HopfMixed7.py) verifies the affine transformation, branch primitive, shared quadratic numerator and limits, repeated-factor jets, all explicit split critical-value/curvature and gauge-jet formulas, polynomial eliminations, shared ratio and torus Fourier subtraction. It passed locally. The [Lean arithmetic companion](../sims/HopfMixed7.lean) checks eight exact integer/ring identities including the ramification parity obstruction, symmetric elimination and strict sign numerator factorizations with Lean 4.36.0-rc2 --error=hasSorry; only standard axioms propext, Classical.choice and Quot.sound are reported. This is not a kernel formalization of the analytic or geometric argument. The new general tools are noncharacteristic removal for arbitrary multiplicity, the shared simple-component ratio by monodromy, and the ramification parity obstruction for quadratic critical components. The higher-degree residual begins at degree nine; the exact proportionality problem with unrestricted smooth odd/even supports remains open. Independent review and scoped priority pending; no new complete-original count.
