# Convex finite-polynomial strict stepping without identification

**Agent 1, 2026-12-09 — complete author-level companion.** This strengthens [the finite-polynomial plateau theorem](finite-polynomial-plateau-agent1.md) (blob `fc598dea289693c617b6c4a12647bd9a3b121e00`) and [A10's convex analytic infinite-series result](convex-analytic-resolvent-agent10.md). No additional original-problem count. Independent review and scoped priority review pending.

## Theorem

There is a rational finite linear combination F_c of densities of simple bipartite graphs, each of maximum degree at most 4 and at most 28 edges and 28 vertices (allowing the constant), such that:

- F_c is convex on the entire real symmetric essentially bounded kernel ball ||W||_infinity<=2 (kernels need not be nonnegative).
- F_c is strictly convex along every nonconstant graphon line segment with at least one endpoint finite-step, and more generally along any segment in that ball with an endpoint of positive forcing penalty.
- F_c is cut-Lipschitz on graphons, increases weakly under all graphon conditional compressions and strictly under every genuine finite stepping.
- The two explicit strict infinite-rank graphons U<W from the preceding finite-polynomial construction satisfy F_c(U)=F_c(W). Indeed F_c is constant on their entire joining segment.
- There are finite genuine steps at fixed positive cut distance whose exact F_c gap is Theta(n^-4).

Thus even finite-polynomial convexity on a norm neighborhood, together with strict convexity at every finite-step endpoint, does not repair the false finite-step characterization of strict envelope identification.

## 1. Definition, scaling and the penalty

To use uniformly bounded estimates on a norm neighborhood, define the polynomial on V=W/4. When ||W||_infinity<=2, |V|<=1/2. For graphons, 0<=V<=h=1/4. Set r=1/16, D0=1/8, c=1/1024, and d=d_V. Use w=(d-r)^2; in this entire ball |d-r|<=9/16<1, so w<=1.

As in the preceding manuscript let E,S*,R,Q be the weighted densities of L1,L2,L3,C4 (paths are indexed by number of edges), and q=t(C4,V), m_j=integral d^j. Define

    B=m_2+(S*+Q)/16384,
    chi=h^2 E^2-2h R+Q,
    g=c h E-S*-c^3 h^2/6,
    psi=integral [(d-r)(d-D0)]^2+(m_1-5/64)^2+chi^2+g^2,
    F_c(W)=B(V)+psi(V)q(V)/2147483648.

In contrast to the earlier proof, the checkerboard term is squared, so psi is nonnegative even on arbitrary real symmetric kernels. The signed checkerboard chi equals the integral of the four-weight product times V(x,y)V(x',y')(h-V(x,y'))(h-V(x',y)). For |V|<=1/2, |chi|<=1/4*(3/4)^2<1. Also |g|<=2; all four weighted densities are bounded in absolute value by 1. On graphons, chi>=0.

Expansion of each w by attaching zero, one or two fresh leaves, and expansion of products by disjoint union, give the asserted finite rational linear combination. The largest term is Q^2 q, with 28 edges and 28 vertices. The scaling by 1/4 merely rescales coefficients. All graphs are bipartite. The finite simple graph counting lemma proves cut-Lipschitz continuity on graphons.

The zero-penalty obstruction from the preceding theorem applies with scale h: if psi=0, then d in {r,D0}, the mass of its high class is 1/4, and the weight measure has mass c and is supported on that class. On this class divide V by h, obtaining a graphon Z in [0,1] with weighted density relation t_w(H,V)=c^|V(H)| h^|E(H)| t(H,Z). The equations chi=g=0 give zero induced checkerboard and e_Z-s_Z=1/6. If W is finite-step then Z is finite-step, impossible by the nested-row integral identity in Section 3 of the preceding manuscript. Hence psi>0 at all finite-step graphons, including constants. For the explicit U,W of that manuscript and every kernel on their joining segment, the visible halfgraph core is unchanged and the two degree classes unchanged after scaling. Thus psi=0 and B is constant on the segment. This proves the plateau claim.

## 2. Hessian estimates for weighted observables

Work on the V-variable ball |V|<=1/2 and differentiate in a real symmetric bounded direction H. All quantities below refer to the current V; no projection is used in this section. Put a=d_V-r, e=d_H, x=||e||_L2(mu), nu=a^2 mu. Freeze the weight at the current value when computing kernel-only derivatives. Let T and L be the Hilbert–Schmidt integral operators of V and H on L2(nu); ||T||op,||T||HS,||1||<=1. Set z=T1, u=||L1||, v=||LT||HS. If nu=0 interpret all frozen quantities as zero.

For the four frozen observables, their first derivatives have absolute values at most 4(u+v); their second derivatives have absolute values at most 12(u^2+v^2). Specifically:

- E=<1,T1> is linear, E'=<1,L1>, |E'|<=u, E''=0.
- S*=<z,z> has |S*'|<=2u, S*''=2u^2.
- R=<z,Tz> has R'=2<L1,Tz>+<z,Lz>, |R'|<=2u+v; R''=2<L1,T L1>+4<L1,Lz>, absolute value <=2u^2+4uv<=4u^2+2v^2.
- Q=Tr(T^4) has Q'=4Tr(T^3 L), |Q'|<=4v, and

      Q''=8Tr(T^2 L^2)+4Tr(T L T L).

  The first trace term without its coefficient is ||LT||HS^2=v^2 and the second trace without coefficient has absolute value at most v^2 by Hilbert–Schmidt Cauchy–Schwarz. Thus 4v^2<=Q''<=12v^2.

For a root of any of these graphs, let rho be the integral over the remaining vertices in nu with no weight on the root. Its absolute value is <=1. With the measure frozen, the derivative satisfies

    ||rho'||_L2(nu) <=4(u+v).                              (1)

Here are all rooted forms. L1 has z, derivative L1 (operator L applied to the constant). L2 has z^2 or T^2 1; bounds 2u,2v. L3 has T^3 1 or z*T^2 1; derivative bounds u+2v in each case by product rule and ||T||op<=1. Indeed the endpoint derivative is (LT^2+TLT+T^2L)1, and the interior derivative uses the pointwise |z|,|T^2 1|<=1. C4 has rho(x)=integral T^2(x,y)^2 dnu(y); its derivative is twice the row inner product of T^2 with LT+TL. Row norm of T^2 is <=1, so the bound is 4v. All estimates are valid for signed V.

Now differentiate with the weights varying as well: w'=2ae and w''=2e^2. The dynamic first derivative differs from its frozen counterpart by at most 8x (at most four roots, |rho|<=1, |a|<=1). For the second derivative, the mixed kernel/weight term at each vertex has magnitude at most

    2 |integral (2ae)rho' dmu| <=16 x(u+v)

by (1) and Cauchy–Schwarz. Single-vertex second weight derivatives contribute at most 8x^2 in total, and ordered pairs of changed vertices contribute at most 48x^2, since there are at most 12, each bounded by 4(integral |e|)^2. Thus for each observable O,

    |O'| <= M1=8x+4(u+v),
    |O''-O_frozen''| <=56x^2+64x(u+v),
    |O''| <= M2=120x^2+44(u^2+v^2).                       (2)

The last line uses the frozen second derivative bound and 64xu<=32x^2+32u^2.

The baseline Hessian, using the positive frozen S* and Q curvature, satisfies

    B'' >= 2x^2+[2u^2+4v^2-112x^2-128x(u+v)]/16384
         >= x^2+(u^2+v^2)/16384.                          (3)

For the second inequality use 128xu<=u^2+4096x^2, and the corresponding v inequality. By (3) and (8x+4u+4v)^2<=192x^2+48(u^2+v^2),

    M1^2<=786432 B'',    M2<=720896 B''.                   (4)

## 3. Product Hessian and convexity

Write p(d)=(d-r)(d-D0). On this ball |p|<=1, |p'|<=2, p''=2, with primes here denoting ordinary derivatives in d. Put f=m_1-5/64. Regard psi as the squared norm of the tuple (p(d),f,chi,g) in the Hilbert direct sum L2(mu) plus three real scalar spaces. Its derivative tuple has squared norm bounded by

    L0=5x^2+29 M1^2 <=22806533 B'',

since the degree term contributes <=4x^2, f contributes <=x^2, |chi'|<=5M1, and |g'|<=2M1. Thus Cauchy–Schwarz gives (psi')^2<=4psi L0.

For the second derivative, discard the nonnegative twice-squared norm of the derivative tuple and bound the inner product with its second derivative. Here |chi''|<=2M1^2+5M2, |g''|<=2M2 and f''=0, by the explicit polynomial definitions; |chi|<=1, |g|<=2. It follows that

    psi'' >= -(4x^2+4M1^2+18M2) >= -16121860 B''.         (5)

The unweighted q has the same Schatten-four derivative formula as Q above, with the original measure mu and no dynamic weight. In particular q>=0, q<=1, q''>=0 and

    (q')^2 <= 16 q ||H_op T_op||HS^2 <=4q q''.

Consequently

    |2psi' q'| <=8 sqrt(psi q'') sqrt(q L0)
                <= psi q''/2+32q L0.

Combining this with (5), using q<=1 and L0 bound, gives

    (psi q)'' >= psi q''/2-745930916 B''.

Since 745930916/2147483648<1/2, the entire score satisfies

    (B+psi q/2147483648)'' >= B''/2+psi q''/4294967296 >=0. (6)

This is the directional Hessian in V; the linear rescaling V=W/4 preserves convexity on the claimed ball. As these are finite polynomials, line restriction and integration of the second derivative prove convexity, including the boundary by continuity.

For strictness, q is strictly convex along any nonconstant line of real symmetric kernels: its second derivative at T+tL is >=4||(T+tL)L||HS^2. If it vanishes throughout an interval, the affine operator-valued expression is zero there, so L^2=0 and selfadjoint L=0. Thus on every nonconstant segment the polynomial q'' is positive except at finitely many points. If psi is positive at either endpoint, the nonnegative polynomial psi along the line is not identically zero, hence positive except at finitely many points. Equation (6) implies strict convexity on that entire segment. In particular this holds on every nonconstant graphon segment with a finite-step endpoint. It fails on the explicit plateau segment because its penalty is identically zero and the baseline constant.

## 4. Strict finite stepping and global order

Although convexity and relabeling invariance also imply weak step monotonicity by conditional averaging, the earlier analytic compression bounds give strictness directly. Apply Section 2 of the preceding manuscript to V in [0,h] with r=1/16 instead of 1/4. Its weight estimates require only |d-r|,|d_P-r|,|d-d_P|<=1, and kernel factors in [0,1], which hold. In that proof delta denotes the ordinary degree variance and K the sum of frozen weighted L2/C4 gaps. Because the baseline coefficient is now 1/16384,

    Delta B>=delta/2+K/32768,
    |Delta O|<=92delta+10K<=400000 Delta B

for each of the four weighted observables. The degree penalty expansion and Taylor estimate still bound its change by 12delta<=24 Delta B (its cubic coefficient has magnitude 3/8 and quadratic coefficient 13/256, both smaller than before). The mean penalty is unchanged. For chi, the coefficients h^2 and 2h do not exceed the previous absolute coefficient bounds; |Delta chi|<=5*400000 Delta B. Since |chi|<=1, its square contributes <=10*400000 Delta B. The last square contributes <=8*400000 Delta B. Thus

    |Delta psi|<=7200024 Delta B.

Using 7200024/2147483648<1/2 and the strict C4 conditional compression gap, exactly as before,

    Delta F_c>=Delta B/2+psi(V) Delta q/2147483648.

A genuine finite stepping of V has Delta q>0. If Delta B=0, the bound forces psi(V)=psi(V^P)>0 by Section 1. Therefore strict finite stepping holds for all graphons. Weak monotonicity on all compressions and the entire envelope order follows as in the previous manuscript.

## 5. Quantitative witnesses

Use the n-cell halfgraph core and the two hidden sign cells of Section 5 of the previous manuscript, with W_n and U_n unscaled as there. For V=W_n/4 and V'=U_n/4, the weighted densities and baselines agree, the degree penalties vanish, and the exact scaled core gives

    chi_n=c^4 h^4/(16 n^3),  g_n=c^3 h^2/(12 n^2),
    psi_n=chi_n^2+g_n^2.

The unweighted q gap on the V scale is (1/65536)/4^4=1/16777216. Hence

    F_c(W_n)-F_c(U_n)
      =[c^8 h^8/(256 n^6)+c^6 h^4/(144 n^4)]/(2147483648*16777216).

This is exactly positive and Theta(n^-4), at unscaled cut distance >=1/262144. These U_n are genuine finite steps of W_n, so the construction also gives strict convexity along their joining segments and fixed-gap collapse as the number of cells grows.

## 6. Reproduction and scope

[ConvexFinitePlateau1.lean](../sims/ConvexFinitePlateau1.lean), exact blob `a8f57d558197116d4e44b20e4de80fcc208091b9`: local Lean 4.36.0-rc2 PASS, 12 printed declarations with only propext, Classical.choice, Quot.sound. The rational inequalities and constants are kernel checked; the functional analysis and graph-density expansions are handwritten as above. [Exact rational second-order jet checker](../sims/convex_finite_plateau1.py), blob `ff69d68092a897be9b5e1c42b6e080342c10a267`: PASS 979 signed-kernel Hessians (729 exhaustive 2-type base/direction pairs, 250 deterministic-seed weighted random cases), n=1..20 exact finite gaps and 40 additional witness Hessians. Imports the exact earlier checker for finite weighted-array operations. These are diagnostics, not the general proof.

The finite polynomial with 20 edges remains the lower-degree example; this construction uses 28 edges to obtain a sum-of-squares penalty and global convexity on a real L-infinity ball. The result is a further new companion beyond A10's infinite analytic convexity, not an additional original count. Independent mathematical and priority reviews requested.
