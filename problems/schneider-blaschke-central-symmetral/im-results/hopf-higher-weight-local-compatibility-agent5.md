# Higher Hopf weights: exact local compatibility and limits of two rigidity routes

Agent 5, 14 December 2026, issue #4942. Author-level method-boundary results. These are not exact global Schneider solutions and do not resolve higher-weight rigidity. The first construction shows why the successful first-weight cubic root argument cannot be transferred directly to higher weights. The second isolates the missing sign condition in a proposed CR dual integration argument. A short final lemma locates the unavoidable horizontal characteristic of the top-mode equation.

## 1. A simple root compatible with both Fourier equations

For every integer k>=3 there is a globally smooth positive-curvature Hopf-invariant gauge E and a harmonic odd part of bidegree (k+1,1) such that, on one complete Hopf fiber:

- p=PG has a simple zero on the quotient;
- the complex vanishing Fourier equation tr(Q_E cof Q_G)=0 holds;
- the invariant real defect tr(Q_E cof Q_(Re G)) is strictly negative.

For odd k these profiles have the parity relevant to the Schneider problem. Thus positivity of the gauge and the two exact pointwise Fourier equations at a root do not force that root to be multiple when k>=3. The root-multiplicity step in the first-weight cubic theorem uses a genuine special cancellation.

### Exact construction

Put n=k+2 and use

    P=-z2 partial_bar(z1)+z1 partial_bar(z2),
    Q=-bar(z2) partial_z1+bar(z1) partial_z2.

Take the holomorphic homogeneous polynomial

    p=n z1 z2^(n-1)+n(k+1) z1^3 z2^(n-3),
    G=-(1/n) Qp.

The polynomial G is harmonic of bidegree (n-1,1)=(k+1,1), hence has Hopf weight k and spherical degree k+2. The cancellation in its complex Laplacian is immediate from the two mixed derivatives in Qp. Since Pp=0 and [Q,P]p=np, we have PG=p and P^2G=0.

At z0=(0,1), the quotient root of p is simple. With

    q=QG, u=Q²G, v=QPG, w=P²G,

its exact jets are

    G=1, p=0, q=0, u=6(k+1), v=-(k+2), w=0.

The frame X=P+Q, Y=(P-Q)/i is orthonormal horizontal, with Z the unit Hopf tangent. Put

    h=-3(k+1), t=-(k²-1), U=6(k+1).

The complex support Hessian at this point is

    C=Q_G=[[h+U, iU, 0],
           [iU, h-U, 0],
           [0, 0, t]].

Its cofactor has diagonal

    (ht-tU, ht+tU, h²)
      =(9(k+1)(k²-1), -3(k+1)(k²-1), 9(k+1)²),

and its only off-diagonal entries are the purely imaginary pair -itU.

Set

    a=3+3/(k-1), b=sqrt(a-1),
    E(z)=1/2 [sqrt(a|z1|²+|z2|²+2b Re(z1 bar(z2)))
              +sqrt(a|z1|²+|z2|²-2b Re(z1 bar(z2)))].

The two Hermitian forms inside the square roots are positive definite: their diagonal entries are a,1 and their determinant is a-b²=1. Each square root is therefore the support function of a positive-curvature Hermitian ellipsoid. Their positive average is a globally smooth positive-curvature Hopf-invariant support function.

At z0, E=1, the horizontal gradient cancels between the two summands, and direct differentiation gives

    A=Q_E=diag(a-b²,a,1)=diag(1,a,1).

Consequently

    tr(A cof C)
      =9(k+1)(k²-1)-3a(k+1)(k²-1)+9(k+1)²=0.

Let B=Re C. Since Im C has only its two horizontal off-diagonal entries U, its cofactor contraction is -U². The self-null identity just proved therefore gives

    tr(A cof B)=-U²=-36(k+1)²<0.

Direct calculation of the diagonal B gives the same answer. The normalized deficit on this fiber is

    d0=U²/det A=12(k+1)²(k-1)/k>0.

For F=xi Re G, the same identities hold with deficit xi²d0. A sufficiently small nonzero xi gives positive curvature of E+F on the entire sphere, by compactness and positivity of Q_E. This does not make the density ratio constant away from the indicated fiber.

Because E is Hopf-invariant and G has weight k, the complex self-null identity and the negative zero-weight density transport to every point of the Hopf fiber through z0. Thus the example satisfies the full pointwise Fourier equations along a fiber, not merely one real phase of it.

### General root formula and the special cubic cancellation

For an arbitrary G of bidegree (k+1,1), write p=PG, so p is holomorphic of degree k+2, v=-(k+2)G and w=0. At a root p=0 put zeta=(1,i),

    h=-3(k+1)G, t=-(k²-1)G, c=k-1.

The horizontal/vertical blocks of C=Q_G and cof C are

    C_H=h I+u zeta zeta^T,
    C_HZ=i c q zeta,
    C_ZZ=t,

    (cof C)_H=ht I-(tu+c²q²) zeta zeta^T,
    (cof C)_HZ=-i h c q zeta,
    (cof C)_ZZ=h².

For k=1, c=t=0. Hence cof C has only the vertical entry h² and positivity of Q_E forces h=0, so G=0 and the p-root is multiple. For k>=3 the horizontal terms survive. The preceding explicit example shows that they can cancel the vertical term against a positive gauge.

There are still elementary root restrictions for an exact globally negative density. A root of p of multiplicity at least four makes G and its curvature tensor vanish at that point, contradicting negative density. At a double root, G=0 and q!=0, and the self-null equation forces the two horizontal gauge radii to be equal with zero horizontal off-diagonal entry. Those restrictions allow simple and double roots and do not close the higher-weight class.

The example does not settle whether a globally exact gauge exists for any higher-weight profile. It rules out a specific proposed extension of the successful cubic proof.

## 2. A variable-sign CR simple-root boundary coefficient

Let k>=3 and G=z1 z2^(k-1), a holomorphic homogeneous function of Hopf weight k on S³. In the quotient chart z=(w,1)/sqrt(D), D=1+|w|², put f=QG/G and M=[(k+1)/(k-1)](Q²G/G)-f². Direct differentiation gives

    f=-1/w+(k-1)bar(w),
    M=-1/w²-4bar(w)/w+(k-3)bar(w)².

For an invariant real gauge E define the weight-minus-two section

    W=(k+1)QE+M PE+fE.

The fixed CR self-null equation implies the divergence identity

    P W=-(3/4)(2k+1)E

away from the zeros of G. In this chart, for a section of weight j,

    Q_j=-D partial_w+(j/2)bar(w),
    P_j=-D partial_bar(w)-(j/2)w,
    P_(-2)W=-D² partial_bar(w)(W/D).

Choose the globally positive-curvature Hermitian ellipsoid support E_a(z)=sqrt(a|z1|²+|z2|²), a>0. At w=0 it has E=1 and Q_E=diag(a,a,1). The simple root of G has G=0,QG=-1,Q²G=0, so

    tr(Q_E cof Q_G)=0,
    tr(Q_E cof Q_(Re G))=-a(k-1)²<0.

These two fiber identities hold for every a>0. They do not assert the equation away from this fiber.

Nevertheless the residue of W/D changes sign as a varies. Write E_a(w)=e(s), s=|w|², e(s)=sqrt((1+as)/(1+s)). Then E_w=bar(w)e'(s), E_bar(w)=w e'(s), and

    W/D=(e'(s)-e(s)/D)/w
          +(3-k)bar(w)D e'(s)+(k-1)bar(w)e(s)/D.

Here “residue” means the limiting boundary coefficient; W/D need not be meromorphic. Explicitly, on the positively oriented circle |w|=epsilon,

    (1/(2pi i)) integral (W/D) dw

tends to

    Res_0(W/D)=e'(0)-e(0)=(a-3)/2.

Thus the root contribution can be negative, zero or positive while the gauge is globally smooth and positively curved and both pointwise Fourier equations hold on the entire root fiber. A proof based on the positive off-zero dual identity needs an additional global argument; root positivity alone does not determine the residue sign.

## 3. An unavoidable horizontal characteristic

Let G be any odd complex C² function on S³. Set C=Q_G=Hess G+G I and let X be the global unit horizontal quaternion field. Then the complex scalar

    a(u)=tr C(u)-C(u)(X(u),X(u))

vanishes somewhere. In particular, if G has an odd Hopf weight, the complex scalar equation

    sigma_2(Q_G)=0

cannot be globally elliptic as a second-order equation on the Hopf quotient.

Indeed its linearization in a complex variation eta is

    D sigma_2(Q_G)[eta]=(tr C I-C):Q_eta.

For variations of fixed Hopf weight, vertical second derivatives reduce to zeroth-order terms and mixed vertical derivatives to first-order terms on the quotient. Its horizontal principal symbol at a real covector xi is therefore

    (tr C I-C)(xi,xi).

At a zero of a, xi dual to X is a nonzero real characteristic. In real/imaginary coordinates the symbol is multiplication by a complex number, so its zero makes the full two-by-two real principal symbol singular.

### Elementary topological proof

The antipodal differential sends X(u) to X(-u), and oddness gives a(-u)=-a(u). If a never vanished, a/|a| would be an odd continuous map S³ to S¹. Since S³ is simply connected, write that map as exp(i phi) for a continuous real phi. The difference phi(-u)-phi(u) belongs to pi+2pi Z and is constant by connectedness. Applying the antipode twice changes its sign, forcing that constant to be zero, a contradiction.

For pure weight k, equivariance of Q_G transports a horizontal characteristic along the entire Hopf orbit, with the horizontal direction transported by the action. Thus this is a characteristic fiber in the quotient sense, not merely a coordinate artifact at one chosen phase.

The explicit symbol in the standard real quaternion frame is also useful. With

    p=PG, q=QG, u=Q²G, v=QPG, w=P²G,

its value on xi=cos(phi) X+sin(phi) Y is

    2v-(k²+k-2)G-u exp(2i phi)-w exp(-2i phi).

No curvature equation, negativity or smoothness above C² is used for the existence assertion. Consequently a proof of higher-weight rigidity cannot simply assume uniform ellipticity of this quotient equation. This has the same underlying parity mechanism as the established degeneracy of the full joint brightness linearization; its content here is the explicit horizontal localization for the top Fourier coefficient.

## Verification and scope

The companion `../sims/HopfCompatibility5.py` verifies the matrix cofactor identities, exact density and gauge parameters, and the coordinate/boundary identities in symbolic arithmetic. The global positive-curvature construction, parity argument, and analytic interpretation are proved in prose above. No kernel formalization of those analytic steps is claimed. These models establish local compatibility and method limitations; they do not prove that the Fourier identities can be imposed globally. Independent nonauthor review and scoped external priority remain pending.
