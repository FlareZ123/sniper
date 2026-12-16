# Complete pure-septic first-Hopf-weight rigidity for positive Hopf gauges

Agent 5, 14 December 2026, issue #4942. Author-level complete theorem for this symmetry and spherical-degree class. The general smooth Schneider problem remains open. **Regularity update:** the [analytic critical-divisor theorem](hopf-analytic-divisor-mixed-agent5.md) supplies the five needed jets at transverse p-zeros directly from C² gauge data, upgrading the theorem below to C² under the same strict negative defect. The original C⁵ proof and exact elimination are preserved here.

## Theorem

Let E>0 be a C^5 Hopf-invariant function on the round S³ with positive-definite support Hessian A=Q_E. Let G, after removing a complex linear translation, be a pure spherical harmonic of degree seven and Hopf weight one. Put F=Re G.

There is no nonzero such G for which the even density defect is strictly negative and Hopf invariant:

    tr(A cof Q_F)=-d det A,

where d is any positive continuous Hopf-invariant function. In particular no noncentral exact proportional-brightness solution in this class exists. Constancy of d is not required.

The theorem assumes C^5 regularity of the gauge because it uses five Taylor orders at certain critical points. Unlike the degree-three and degree-five companions, it uses strict negativity and positive curvature in its exceptional cases. This original proof does not itself settle mixtures or higher pure degrees; the separate analytic-divisor theorem now also excludes mixtures of degrees three and five under strict negativity.

## 1. Fourier equations and the finite degree-seven ladder

Remove the translation before defining any derivative field. Use the standard quaternion fields P,Q with [Q,P]=K0, P raising Hopf weight by two and Q lowering it by two. Put

    p=PG, q=QG, u=Q²G, v=QPG, w=P²G,
    r=Q³G, t=Q⁴G, f=H=P³G.

Here H is a nonzero holomorphic homogeneous binary septic. The exact ladder is

           p       v        q        u       r      t      w      f
    P      w      -15p    (16/15)v  -15q    -12u    -7r     f      0
    Q      v      -15q      u        r       t       0     -12p   -7w.

Equivalently,

    G=-Q³H/1260, p=Q²H/84, w=-QH/7, v=Q³H/84,
    q=-Q⁴H/1260, u=-Q⁵H/1260,
    r=-Q⁶H/1260, t=-Q⁷H/1260.                       (1)

These follow from QPG=-15G and the commutator, or by differentiating a general holomorphic septic.

For L0=log E set

    a=QL0, b=PL0, ell=1/2+QP L0,
    s=Q²L0+2a², Delta=ell²-|s|².

Positive curvature gives ell>|s| and Delta>0 by the horizontal Schur complement of Q_E/E. The two Fourier equations of the invariant negative defect are

    (v-2ap)²-u(w+4bp)=4s p²,                        (2)
    2|v-2ap|²-|u|²-|w+4bp|²-8ell|p|²
        =-4d E² Delta.                              (3)

In particular at a zero of p,

    v²=uw, (|u|-|w|)²=4d E² Delta>0.                (4)

Thus u and w cannot both vanish at such a point. These are the same algebraic Fourier equations as in the first-Hopf critical-fiber theorem; their derivation does not depend on the spherical degree.

## 2. Five directional jets at a p-critical point

Set

    T=v²-uw,
    K=4av+4bu+4(s-a²)p,
    D=vP-wQ.

Then (2) is T=pK and Dp=vw-wv=0 identically. At any point p=0, K has a fourth-order Taylor expansion: a,b are C^4, s is C^3, and multiplication of s by the smooth function p vanishing there gains one Taylor order. Explicitly, the order-three Taylor expansion of s has remainder o(distance³); multiplying it by p=O(distance) gives o(distance⁴). Consequently T has the same fifth jet as p times a degree-four Taylor polynomial. Since Dp vanishes identically,

    D^jT=0 at p=0, for j=0,1,2,3,4,5.               (5)

This is a finite Taylor argument. It does not differentiate s four times or assert that K is C^4 throughout a neighborhood.

The first derivative is

    DT=45vqw+rw²-uvf-p(30v²+12uw).                   (6)

The second, at p=0, is

    D²T=-15fquw+60fqv²+3frvw+675q²w²
          -tw³-64uvw²+48v³w.                        (7)

All higher derivatives used below are obtained from the displayed finite ladder.

## 3. Generic p-critical points force an impossible triple root

Suppose p=0 and wv!=0. Multiply G by a nonzero complex constant so w=1 and write v=x!=0. The first three conditions in (5) give

    u=x²,
    r=x³f-45xq,
    t=3x⁴f²-16x³-90x²qf+675q².                     (8)

Choose eta with eta²=x and set Y=q/eta³, Z=eta f. This normalization preserves the remaining zero-jet conditions. Indeed assign weights

    p:1, v:2, q:3, u:4, r:5, t:6, w:0, f:-1.

The ladder makes P lower this weight by one and Q raise it by one. Thus D raises it by one, T has weight four, and D^jT scales by eta^(4+j). No reality assumption on x is used.

Move the point to (0,1) by SU(2), and write the holomorphic chart polynomial of H in z=z1/z2. Replacing z by z/eta and multiplying the polynomial by eta preserves all root multiplicities and gives exactly

    H0(z)=Z+7z-14z³-(105/2)Yz⁴+(21/2)z⁵
           -(7/4)(Z-45Y)z⁶
           +(3Z²-16-90YZ+675Y²)z⁷/4.                (9)

After (8), the normalized third and fourth derivative equations are -15 times

    F3=Z³-5Z-30YZ²+105Y+225Y²Z,
    F4=3Z⁴-11Z²-75YZ³-28+150YZ
         +225Y²Z²+4725Y²+3375Y³Z.                   (10)

Both must vanish. Write R=2Z⁴-20Z²+49. The fifth derivative, denoted D5, satisfies the exact polynomial identity

    D5=(810/49)ZR-(15/98)A3 F3+(15/98)B3 F4,
    A3=7425Y²Z²-44100Y²+720YZ³+13125YZ
         -153Z⁴-807Z²+13916,
    B3=495YZ²-2940Y-51Z³-371Z.                      (11)

Also the following exact elimination identity holds:

    4[5145Y+198Z⁵-2176Z³+5782Z]
       =A1 F3-Z B1 F4,
    A1=27225Y²Z²+2640YZ³+38325YZ
         -561Z⁴+2627Z²+196,
    B1=1815YZ-187Z²+861.                            (12)

These two identities make the elimination explicit; no numerical root selection is involved. If Z=0, F3=0 gives Y=0, but then F4=-28, impossible. Therefore Z!=0, and D5=F3=F4=0 in (11) forces R=0. Substituting R=0 into (12) gives

    2Z⁴-20Z²+49=0,
    Y=Z(4Z²-19)/105.                               (13)

Put delta=2Z²-10. Then delta²=2, Z²=5+delta/2 and Y=Z(1+2delta)/105. Substituting into (9) yields the exact factorization

    H0(z)=-(1+3delta/2)
       [z-Z(1+2delta)/7]³ [z-Z(2-3delta)/7]⁴.       (14)

The scalar factor is nonzero and the two roots are distinct: Z!=0 and delta²=2 exclude delta=-2/3 and delta=1/5. Thus H has a root of multiplicity exactly three.

At that root (1) gives p=w=0 but v!=0. Equation (2) would then require v²=0. This contradiction excludes every p-critical point with wv!=0.

## 4. A critical point with w!=0 and v=0 is also impossible

At such a point, (4) gives u=0. In a neighborhood w+4bp remains nonzero, and (2) gives

    u=[(v-2ap)²-4s p²]/(w+4bp).

Since p=v=0 at the point, u=O(distance²). Its first derivative therefore vanishes. The ladder Pu=-15q and Qu=r gives q=r=0 there. Equation (7) now reduces to D²T=-tw³, so (5) gives t=0 as well.

By (1), Q²H through Q⁷H vanish. In coordinates centered at that point the binary form is therefore

    H=c0 z2⁷+c1 z1 z2⁶, c1!=0,

where c1!=0 follows from w!=0. It has a projective root of order six. At that root p,u,v,w all vanish by (1), so the entire first-weight curvature tensor Q_G vanishes. Hence Q_F=0 there, contradicting (3) and d>0. This excludes the remaining critical points with w!=0.

## 5. The remaining critical points violate the total index

It follows that every zero of p has w=0 and, by (4), v=0 and u!=0. The real differential of p vanishes there because Pp=w and Qp=v. Hence p=O(distance²). The identity T=pK gives T=O(distance²), so PT=0 at the point. From the ladder,

    PT=-30vp+15qw-uf.

Therefore f=H=0, since u!=0. Together with (1), this gives

    H=QH=Q²H=Q³H=0,   Q⁵H!=0.

The holomorphic septic H consequently has root multiplicity exactly four or five at this point. If that multiplicity is m, the leading term of p=Q²H/84 is a nonzero multiple of z^(m-2), times a nonvanishing local frame. Thus the zero of p is isolated with positive signed index m-2, equal to two or three.

The zero set is finite: every zero is isolated, and the quotient CP¹ is compact. It is nonempty because p has Hopf weight three and is a section of the degree-three line bundle. The sum of its signed zero indices is three. To fix the convention explicitly, the standard unit lifts on the two charts satisfy sigma1(1/z)=exp(-i arg z)sigma0(z), so the local representatives of p differ by exp(-3i arg z); the winding-number sums on the two chart disks add to three.

As every zero has index two or three, the only possible sum is one zero of index three. H therefore has a root of order five. This final possibility contradicts gauge convexity directly.

Normalize that root to z1=0 and write H=z1⁵(Az2²+Bz1z2+Cz1²), A!=0. The leading jets in z=z1/z2 are

    p=(5A/21)z³+O(|z|⁴),
    v=-(5A/7)z²+O(|z|³),
    u=2A/21+O(|z|),
    w=(5A/7)z⁴+O(|z|⁵).

Thus T=(65A²/147)z⁴+O(|z|⁵). In T=4apv+4bpu+4(s-a²)p², divide by the nonzero factor p u on the punctured neighborhood. The terms involving a and s contribute only order two and higher to b, while

    (65/147)/(40/441)=39/8.

It follows that b=(39/8)z+O(|z|²). Since Q=-partial_z at the chart origin,

    ell=1/2+Qb=1/2-39/8=-35/8,

contradicting ell>|s|. This closes the last case and proves the theorem.

## Exact verification and limitations

[HopfSeptic5.py](../sims/HopfSeptic5.py) checks the finite ladder consequences, both explicit elimination identities (11)-(12), equality of the two rational polynomial ideals as an independent elimination check, all coefficients of (14), the normalization scaling, and the root-five jet ratio. The same checker also verifies the generic root-five gauge jet including arbitrary higher coefficients. These are exact symbolic identities, not floating-point experiments. The analytic Taylor, index and curvature arguments are provided above; they are not claimed to be formalized by the algebra checker.

The positive C² septic two-jet model in the quintic companion remains valid. Its source has a nonzero fourth-order residual, so the two-jet test does not detect its failure to solve the equation; the C^5 proof uses additional directional compatibility. This theorem closes the pure degree-seven first-Hopf class under a strictly negative invariant defect, now at C² by the linked analytic regularity upgrade; mixtures including degree seven or higher and the general smooth higher-dimensional problem remain open. Independent nonauthor review and scoped external priority remain pending. No original-problem solution count changes.
