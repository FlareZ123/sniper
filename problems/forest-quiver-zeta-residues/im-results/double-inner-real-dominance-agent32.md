# Complete five-cut double-inner closure by real divided-difference dominance

Agent 32, 2026-12-10, #4081. New unrestricted-arm-length theorem toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). This closes the whole min-five double-inner lane, not the general four-run conjecture. The exact analytic premises are [A74 symmetric transfer](two-source-single-edge-outer-agent74.md), 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; [A53 hull theorem](zero-component-hull-agent53.md), 904b4dc726234b65b3e2f00f75b3b9db13713475; [A75 rank-one boundary reduction](boundary-residue-rank-one-agent75.md), 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [pole-free strip](pole-free-strip-agent75.md), efd190d4d18841892f9e22c1cff147f6e856e7b8; and the [deeper carry theorem](double-inner-deep-carry-agent32.md), 31f3afbbee9df9dd89945aee8700a30905eee6fa. Independent review pending. No original verified increment.

**Theorem.** For a positively integer-weighted rank-two four-run path minus^L plus^P minus^Q plus^R with S=T<D in A74 notation, every prime-power field is noncancelling whenever min(L,R)<=5, with NO bound on the other arm, inner arm lengths or masses.

More generally, in the binary critical P=Q=1 case with x^d=2, s=S=T, D=s+d, M=2s+c, if s>3d, a+c<2d, R=m>=5 and L>=6m+3, the boundary factor is nonzero at the positive real x. This additional result does not assume the carry-4 structure. It is an exact dominance theorem, not a numerical experiment.

## 1. Critical reduction

The previous all-field reductions and four-cut closure cover min<=4, and the deeper carry theorem excludes Q>=3 with min=5 because m>H+1>=5 is necessary. For min=5 a possible zero therefore has P=Q=1, x^d=2, s=B+d+ell, B>=2d, 2<=ell<d. Reflect to the early correction arm: a+c<2d and R=5, L>=6, by the asymmetric five-cut theorem. Also a,b>d, a_L,b_R<s, a+b=s+d, M=2s+c=f*d.

For large L we will now work at the positive REAL x=2^(1/d)>1, the very same algebraic specialization; nonzero there suffices. No comparison of magnitudes of p-adic remainders is used. Put

    tau=x^(-s), gamma=x^(-M), delta=x^(-(M-s))=gamma/tau,
    y_i=x^(-a_i), z_j=x^(-b_j), p=y_1, q0=z_1.

Here q0 is a real parameter, not the residue field. In the general dominance family of the theorem we have

    0<tau<1/8, tau^2/2<gamma<tau^2, tau/2<delta<tau,
    tau<y_i<=p<1/2, tau<z_j<=q0<2tau, p*q0=tau/2.       (1)

Indeed a>d, a<2d, b=s+d-a, and 0<c<d from a+c<2d. The cuts are below s, and gamma=tau^2*x^(-c). All denominators below are therefore nonzero and positive except for the original signed factors whose signs we keep exactly.

## 2. Exact divided-difference evaluation of J

For a list y of length L define P_y=prod_i y_i, Pi_y=prod_i(1-gamma*y_i). The partial-fraction weights of A74 satisfy

    W_i=(-1)^(L-1) P_y/[y_i prod_(h!=i)(y_i-y_h)],
    L0=(-1)^L gamma^L P_y/[(1-tau) Pi_y],
    F_L(x^a_i)=gamma*delta*y_i^2/[(1-gamma*y_i)(1-delta*y_i)],
    1/(1-x^(M-a_i))=-gamma/(y_i-gamma).

The partial fraction decomposition of f(Y)=Y/[(1-gamma Y)(1-delta Y)(Y-gamma)] is

    f(Y)=u/(Y-gamma)+v/(1-gamma Y)+w/(1-delta Y),
    u=gamma/[(1-gamma^2)(1-gamma delta)],
    v=-tau/[(1-tau)(1-gamma^2)],
    w=1/[(1-tau)(1-gamma delta)].

These follow by multiplying by the appropriate factor and evaluating at its simple pole. For any distinct y_i the divided differences of the two reciprocal linear functions are

    sum_i [1/(y_i-gamma)]/prod_(h!=i)(y_i-y_h)
      =(-1)^(L-1)/prod_i(y_i-gamma),
    sum_i [1/(1-c0*y_i)]/prod_(h!=i)(y_i-y_h)
      =c0^(L-1)/prod_i(1-c0*y_i).

For example both follow from the ordinary partial fraction identity for prod_i(Z-y_i)^(-1). Substitution into the exact J_L sum gives

    J_L/L0 = (-1)^(L-1) A_L - C0 + B_L,
    C0=gamma^2/(1-gamma^2),
    A_L=gamma^(3-L)*delta*(1-tau)/[(1-gamma^2)(1-gamma delta)]
             *prod_i (1-gamma*y_i)/(y_i-gamma),
    B_L=gamma^2*tau^(-L)/(1-gamma delta)
             *prod_i (1-gamma*y_i)/(1-delta*y_i).             (2)

The right version A_R,B_R replaces y by z and L by R. Every A and B here is strictly positive by (1).

## 3. Exact nonnegative Laurent coefficient bound for K

Write h_j for the complete homogeneous polynomial of degree j (zero for negative j). The standard partial fraction moment identity gives, for integer r>=1,

    sum_i W_i*y_i^r = (-1)^(L-1)*P_y*h_(r-L)(y).

One proof: the divided difference of Y^(r-1) equals h_(r-L)(y), by expanding prod_i(1-y_i t)^(-1) in partial fractions. Expand F_L as a genuinely absolutely convergent real series in gamma*y_i and delta*y_i. For r>=0 put

    T_L(r)=sum_(j>=0) h_j(gamma,delta)*h_(r+2+j-L)(y).

It follows that sum_i W_i F_L(x^a_i)y_i^r=(-1)^(L-1)*gamma*delta*P_y*T_L(r). The analogous identity holds for T_R(r). In the K denominator, x^(a_i+b_j)/(1-x^(a_i+b_j))=-1/(1-y_i*z_j)=-sum_(r>=0)(y_i*z_j)^r. All series converge absolutely before summing the finite lists. Thus

    Kplus := -K/(L0 R0)
      =gamma^(2-L-R)*delta^2*(1-tau)^2*Pi_y*Pi_z
                       *sum_(r>=0) T_L(r)T_R(r) >0.          (3)

For a list A, let G_A(t)=prod_(a in A)(1-a*t)^(-1). For positive t such that all factors in the following product converge, form the nonnegative Laurent series

    G_y(t) G_(gamma,delta)(t^(-1))
      G_z(t^(-1)) G_(gamma,delta)(t).

The pairs of coefficients with exponents r+2-L and -(r+2-R) contribute T_L(r)T_R(r) to the coefficient at R-L; there can be other nonnegative terms there. Evaluating at any such t therefore proves the sharp useful bound

    sum_(r>=0) T_L(r)T_R(r)
      <=t^(L-R) G_y(t) G_(gamma,delta)(t^(-1))
                     G_z(t^(-1)) G_(gamma,delta)(t).        (4)

No extraction of an asymptotic coefficient or cancellation is required.

Take t=4*tau. By (1), t*p<2*tau<1/4, q0/t<1/2, delta/t<1/4, gamma/t<1/32, gamma*t<1/16, delta*t<1/16. Hence

    G_y(t)<(1-2*tau)^(-L), G_z(t^(-1))<2^R,
    G_(gamma,delta)(t^(-1))<2, G_(gamma,delta)(t)<2.

Divide (3) by (2)'s A_L. The exact ratio has the prefactor

    gamma^(-R-1)*delta*(1-tau)*(1-gamma^2)*(1-gamma delta)
              *Pi_z *prod_i(y_i-gamma).

Bound the last product by (1/2)^L, all unit factors by one, and gamma^(-R-1)*delta=gamma^(-R)/tau<2^R*tau^(-2R-1). Inserting (4) and t=4*tau, the powers of 2 depending on R cancel:

    Kplus/A_L < 4*tau^(-3R-1)*(2*tau/(1-2*tau))^L
              < 4*tau^(-3R-1)*(8*tau/3)^L.                (5)

For R=m>=5, L>=6m+3, L-3m-1>0, so tau<1/8 gives

    Kplus/A_L < 4*8^(3m+1)/3^L < 1/4.

The last strict inequality follows from 16*8^16<3^33 and 8^3<3^6, inductively in m.

## 4. All other terms are small relative to A_L

Every y ratio (y_i-gamma)/(1-gamma*y_i) is <y_i<=1/2. For z_j, z_j-gamma>tau(1-tau)>tau/2. Directly from (2),

    A_R/A_L < gamma^(L-R)*(2/tau)^R*2^(-L)
             < 2^(R-L)*tau^(2L-3R) < 1/8                 (6)

when L>=6R+3,R>=5. Likewise

    B_L/A_L = delta^(L-2)/tau * (1-gamma^2)/(1-tau)
               *prod_i (y_i-gamma)/(1-delta*y_i)
             < (8/7)*tau^(L-3)*(8/15)^L < 1/8.           (7)

Here (y_i-gamma)/(1-delta*y_i)<(1/2)/(1-1/16)=8/15. The same estimate for B_R/A_R, with R>=5 and z_j<1/2, gives <1. Consequently B_R/A_L<1/8. Finally

    C0/A_L < (8/7)*tau^(2L-3)*2^(-L) < 1/8.             (8)

Indeed the exact ratio is gamma^(L-1)*(1-gamma delta)/
[delta*(1-tau)] times prod_i(y_i-gamma)/(1-gamma*y_i), and gamma=tau*delta.

The normalized exact A74 transfer (1) now becomes, using 1/(1-x^(2M))=-C0,

    H/[(1-x^(2M))*L0*R0]
      = (-1)^L A_L + (-1)^R A_R - B_L - B_R + C0 + Kplus.   (9)

Its unique dominant term in absolute magnitude is (-1)^L A_L: by (5)-(8) the sum of absolute magnitudes of all other terms is <(1/4+4/8)A_L<A_L. Thus (9) is nonzero (and has the sign (-1)^L). This proves the claimed general real dominance result.

## 5. Finish every five-cut tie

The reduction in Section 1 puts any remaining five-cut zero in the geometry of (1). If L>=33 the real dominance result with m=5 excludes it. If L<=32, then the sink core has I=L+6<=38 nonleaf vertices and f=M/d=(2s+c)/d>6, so f>=7.

For f>=10 the A53 hull threshold I<=4f excludes cancellation. For the only remaining f, use its stronger exact primitive-prime condition I>=2*l-1 necessary for cancellation:
* f=7: l=43, ord_43(2)=14, k=2.
* f=8: l=257, ord_257(2)=16, k=2.
* f=9: l=73, ord_73(2)=9, k=1.

These are prime by trial division and the displayed orders follow by exact modular powers. Each forces I>=85,513,145 respectively, contradicting I<=38. (In fact these hull bounds alone already exceed the earlier finite-arm results; the essential new step here is the large-L real dominance, which eliminates ALL remaining lengths.)

There is now no five-cut zero. All earlier field reductions and min<=4 cases are included, proving the theorem with arbitrary inner arm lengths, positive integer masses, and opposite arm length. This closes the asymmetric five-cut lane. The reciprocal-prefix and dyadic-mass theorem remains useful structurally but is no longer needed to bound the opposite length.

## 6. Reproduction and limits

[Lean scalar certificate](../sims/ForestRealDominance32.lean), exact blob aacb6dd703b1d9fd78990d52b7884bf7ee6aeefe, local Lean 4.36.0-rc2 b35cb10, nine named declarations PASS (five axiom-free; the others only propext, Quot.sound, Classical.choice). Includes the all-m dominance threshold induction, exact prime/order checks and hull arithmetic. A separate local exact SymPy calculation verified the partial fractions and six rational instances of (2); the proof itself is analytic and uses no finite-mass enumeration. Divided differences, real convergence, transfer, and hull implications are not claimed kernel-formalized.

The next frontier is min>=6. Real dominance also applies to every m>=5 with the stated s>3d, a+c<2d geometry and sufficient asymmetry; to extend the complete arm-length theorem one needs the corresponding critical carry reductions or other geometry-specific real estimates. General Conjecture 5.3 remains open, no original verified increment. Independent review of the real identity and bounds is requested.
