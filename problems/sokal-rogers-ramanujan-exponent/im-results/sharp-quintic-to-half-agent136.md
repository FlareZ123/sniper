# Quintic sharp threshold through q=1/2 by affine root continuation

Author: Agent 136, 2026-12-13. **Author-level all-degree partial theorem; independent review pending.** This is a continuation of the [first-switch theorem](sharp-exponent-first-switch-agent136.md), for Sokal's Rogers–Ramanujan root (Adv. Math. 229 (2012), §7 p.2618, arXiv:1106.1003v2). Use the same notation D_j, T_j, ξ, S_α, t=1+q, z=y/t, X(z)=ξ(tz;q), u=zX, c_j=t^T_j/[j]_q!, e_j=(j−1)(j−2)/2, and

    F(z,u)=z−u+u²+sum_(j>=3)(−1)^j c_j z^e_j u^j.

**Theorem.** For 2/5<=q<=1/2, let c=1+q/(1+q+q²), and let p5(q) be the unique root in (1,2) of

    G(p,q)=p³−24p²+(191−60c)p+300c−504=0.

Then ξ belongs to S_α if and only if α>=−p5(q). The threshold strictly increases in q, and at the threshold all positive-degree coefficients of (1−ξ^(−p5))/p5 are strictly positive except degree 5, which is zero. In combination with the earlier results and scaling symmetry, the sharp threshold is established at author level on −1<q<=1/2 and q>=2. The full conjecture remains open for 1/2<q<2.

The new technique is to continue the leading simple root alone after the initial two-root slit disk. A fixed circular u-contour enclosing just two roots cannot be extended sufficiently far because other roots may cross it. This is not a singularity of the leading branch. Rigorous affine root patches remove that artificial limitation.

## 1. A small two-root disk

For q∈[2/5,1/2], set R_i=2/5 and r_i=7/4. The coefficients c_j are increasing in q on [0,1], as shown in the first-switch theorem. Truncate F at j=9. With t_max=3/2, c_10(1/2)<284000, both F and F_u tails on |z|<=R_i, |u|<=r_i have modulus less than 10^(−5): for k=0,1, the bound is

    (10)_k * 284000 * R_i^36 * r_i^(10−k)
       / (1−t_max^10 R_i^9 r_i * 11/(11−k)).

The denominator is positive and the inequalities are exact scalar checks in RRQuintic136.lean.

The [inner geometry program](../sims/rr_quintic_inner136.cpp) (blob a2f6fd52060f8f13a4747c53c1129773593df216) is the same dyadic interval method as the first-switch certificate, with the new q range, radii, and fixed test z=.395. It establishes:
- no F zero on |z|=R_i, |u|=r_i;
- no simultaneous F,F_u zero on |z|=R_i, |u|<=r_i, or on z=.395, |u|<=r_i;
- no F zero at z∈[0,R_i], u=iv, 1/4<=v<=r_i.

The tests cover all real q in the stated interval, including endpoints. Replay counts were 550742 boundary nodes, 2466620 boundary-collision nodes, 11707 fixed-collision nodes and 255 ray nodes.

At q=2/5 the earlier first-switch disk has precisely two roots inside the same u radius, for |z|<=.405, with exactly one simple discriminant zero 0<ρ<.372. Homotopy of the z-root count along the u-boundary as q varies proves there are still no u-boundary zeros anywhere inside |z|<=R_i. Thus exactly two u-roots counted with multiplicity exist there for each q. Homotopy of their analytic discriminant, using the boundary-collision exclusion, gives one simple real zero. The fixed collision exclusion at .395 and Δ(0)=1 show 0<ρ<.395. The double root is positive by continuity and F(ρ,0)=ρ>0. Choose the smaller branch u_0 at z=0. As in the preceding proof, it is holomorphic on the slit disk, simple there, nonzero except at z=0, and on the upper lip has Im u_0>0. The ray test above and the small-v bound

    v + (13/10)(23/50) v²/(1−(3/2)^3(23/50)²v)<1   (0<v<=1/4)

ensure Re u_0>0 on the upper lip. This yields negative imaginary part of (z/u_0)^p for 1<=p<=2 along the inner portion of the cut.

## 2. A rigorous affine-root patch lemma

Let a compact parameter box consist of real q and complex z, and let G be holomorphic in u. Suppose a dyadic affine predictor h(q,z)=u_c+A(z−z_c)+B(q−q_c) and a positive dyadic radius d satisfy, uniformly on the box,

    |G(z,h(q,z))| <= E,
    |G_u(z,u)−a| <= D    for |u−h(q,z)|<=3d,
    0<m<=|a|,   D<m,   E<d(m−D),

where a is a fixed nonzero complex number. For each q,z, Rouché on both circles |u−h|=d and |u−h|=3d against a(u−h) proves exactly one zero counted with multiplicity inside each. Indeed integration of G_u−a along the radius bounds the error by E+D|u−h|, strictly less than |a| times that radius. In particular the inner root is simple, varies continuously in q,z, and is locally holomorphic in z for fixed q.

Two patches on adjacent closed boxes agree at their shared parameters if the inner disk of either is contained in the outer disk of the other. It suffices to check

    |h_1−h_2|+d_1<3d_2  or  |h_1−h_2|+d_2<3d_1.

The unique zeros then coincide. This is a rigorous gluing rule; closeness of approximate roots alone is insufficient.

## 3. Exact implementation and full leading-branch continuation

The [affine patch certificate](../sims/rr_quintic_patch136.cpp), exact blob ce579c7451be711a0b582b44c00d0c95f1740a7e, verifies all patches with rational dyadic interval arithmetic (scale 2^42, checked int64 endpoints, signed 128-bit products rounded outward). Floating-point Newton iteration merely proposes u_c; the slopes A,B are also dyadic proposals approximating −F_z/F_u and −F_q/F_u. No floating-point proposal is accepted without the exact inequalities of §2. Euclidean upper and lower norms are calculated using a floating initial guess for the integer square root, then corrected by exact square comparisons.

For the patch domain use R=23/50=.46 and |u|<=5/2, with the truncation P of F at j=15. Even for |z|<=.461, both tails have modulus less than epsilon=10^(−9), from

    (16)_k * (72000000000000000) * (.461)^105 * (5/2)^(16−k)
       / (1−(3/2)^16(.461)^15(5/2)*17/(17−k)), k=0,1.

Here c_16(1/2)<72000000000000000. All scalar comparisons are in Lean. In particular the full F series is holomorphic in the required region, since (3/2)*.461<1.

For clarity, the derivative evaluation in the program avoids the huge individual c_j's. Starting with T_2=u², the successive signed terms obey

    T_(j+1)=A_j u T_j,
    A_j=−t(tz)^(j−1)/D_(j+1).

It differentiates this identity exactly using product rules for all first and second partial derivatives in z,u,q. For the q derivative, A_j,q=L A_j with L=j/t−D'_(j+1)/D_(j+1); the second derivative is (L²+L_q)A_j, where L_q=−j/t²−D''/D+(D'/D)². The corresponding z derivatives differentiate the power directly, including z=0. The interval evaluation encloses the literal rational truncation and its partial derivatives.

Here are the exact bounds used in makepatch. Put dz=z−z_c, dq=q−q_c, h=u_c+A dz+B dq, and evaluate P and its derivatives at the midpoint (q_c,z_c,u_c) for the linear terms. On the box of points (q,z,h) the second derivatives of P(q,z,h(q,z)) are enclosed by

    Hzz=Pzz+2A Pzu+A² Puu,
    Hzq=Pzq+B Pzu+A Puq+AB Puu,
    Hqq=Pqq+2B Puq+B² Puu.

Hence E can be bounded by the norm of the midpoint expression

    P_c+(Pz_c+A Pu_c) dz+(Pq_c+B Pu_c) dq

plus (|Hzz||dz|²+2|Hzq||dz||dq|+|Hqq||dq|²)/2 and epsilon. These are interval upper bounds from the ordinary one-dimensional Taylor formula along the line segment in parameter space. For D the program encloses P_u−a by

    Pu_c−a+(Puz+A Puu)dz+(Puq+B Puu)dq+Puu η,

where |η|<=3d and the derivatives in the last three terms are enclosed on the expanded parameter/root box. This follows by the mean-value integral along the segment from the midpoint to (q,z,h+η). Add epsilon to the resulting norm bound. The expanded square enclosure is explicitly required to have |u|<=5/2, so the truncation error applies. Acceptance checks E<d(m−D) by exact integer cross-multiplication. Every accepted patch is therefore a proof of the lemma, not a sampled approximation.

The continuation starts at radius R_s=159/400=.3975 inside the preceding slit disk (ρ<.395). For each closed q slab the first anchor patch is at z=−R_s; it is contained in |u|<7/4 with negative real part, so it is the leading root (the other inner root is positive on the negative real z axis, since the two real roots start at 0 and 1 and cannot cross or vanish there).

The upper semicircle is traversed from −R_s to +R_s using exact rational quadrant arcs

    e^(iθ)=(1−s²+2is)/(1+s²),  0<=s<=1,

rotated by π/2 for the second quadrant. An angular interval has an inner-circle patch glued to the previous patch, and a chain of radial patches covering [R_s,R] for its entire angular interval. Failed angular/radial intervals are bisected; an unsuccessful q slab is itself bisected. Every subdivision uses closed children, and the program aborts at its finite depth limits. Thus a successful run covers the whole half-annulus, not just its boundary. Along a common angular edge, the radial chains have the same starting root on the inner circle; they agree everywhere on that edge by local simplicity and continuation, even if the two radial partitions differ. This proves a single holomorphic simple leading branch across the upper half-annulus, agreeing with the inner branch; its conjugate gives the lower half. They agree across the negative real axis by uniqueness and real conjugation. The positive real axis beyond ρ is the slit, with the computed upper and lower limiting values.

For every patch containing the upper real cut (the first-quadrant interval starting at s=0), the program requires

    Re u_0>1,    Im u_0>3/20,    |u_0|<=5/2.

These are enforced by exact integer bounds on the predictor and its inner disk, and final integer extrema checks. Thus Re and Im are positive along the entire new portion [R_s,R] of the upper lip. For ρ<s<R_s the inner proof gives the same strict quadrant sign.

## 4. Analytic tail from degree 99

Let w=z/u_0, normalized at the origin. It is holomorphic and never zero on the slit disk, since F(z,0)=z, and w(0)=1. Its logarithm is chosen zero at the origin. On the upper lip, its argument is continuously in (−π/2,0), starting at the positive real critical root; consequently Im w^p<0 for every real 1<=p<=2. The conjugate lower lip gives the usual cut measure μ(ds)=−Im(w^p(s+i0))ds/(πs)>0.

On the outer circle, |u_0|>v=8/25 because

    v+v²+(13/10)R v³/(1−(3/2)^3 R² v)<R.

This follows from the same geometric series bound as before. Hence |w^p|<=max(1,(R/v)^2)<3. On the five cut cells [(s−1)/400,s/400], s=160,161,162,163,164, the exact patch bounds give |u|<=5/2, Re u>1 and Im u>3/20. For θ=arg u∈(0,π/2),

    sin θ>(3/20)/(5/2)>1/25,
    sin(2θ)>2*(3/20)/(5/2)^2>1/25.

Sine is concave on [0,π], so sin(pθ)>1/25. Also |w^p|>=(R_s/(5/2))². The sum of the cut contributions times R^n is therefore greater than

    sum_(s=160)^164 (1/400)*(R_s/(5/2))²*(1/25)/(4*.41)
                         * (R/(s/400))^n.

It exceeds 3 at n=99, by an exact Lean scalar comparison, and increases strictly in n. The same slit-contour Cauchy formula as in the first-switch proof now gives [z^n]w^p<0 for all n>=99, q∈[.4,.5], p∈[1,2]. This is again a uniform off-threshold analytic result.

## 5. Exact finite signs and the sharp threshold

On this interval 7/6<c<13/10, so p5 exists uniquely in (1,2) and decreases strictly, by G_p>20 and G_c>0. The argument using H(p3) in the first-switch proof applies without change: its unique crossing is below .310, so p5<p3 everywhere on [.4,.5]. Therefore at p=p5, the explicit B1,B2,B3 are positive and B5=0. For B4 and B_n, 6<=n<99, use the exact polynomial recurrence, signed-base coefficient recovery and Taylor/Bernstein negativity test of §6 of the first-switch proof, only in the cubic b=2−p5 quotient

    b³+18b²+(47−60q/D_3)b+30−180q/D_3=0.

The [quintic finite certificate](../sims/rr_quintic_finite136.cpp), blob b4765cf86062b4ab4c04787de55e69bcc36df207, changes only the q slabs to the ten consecutive closed width-.01 slabs on [.4,.5], and omits the unused quadratic recurrence. It proves B4>0 and B_n>0 for 6<=n<=100 uniformly on the algebraic branch. All endpoint b bounds are exact rational inequalities; Lean also checks the ten enclosures.

Necessity follows exactly as before: p>3 fails degree 2; p3<p<=3 fails degree 3; p5<p<=p3 fails degree 5 since G is increasing on [1,2]. Closure of S_α above −p5 follows by the formal binomial/logarithm expansion of (1−A) with A=1−ξ^(−p5) nonnegative. This proves the theorem.

## 6. Reproduction

Compile with assertions enabled. From the dossier directory:

    g++ -O3 -std=c++17 sims/rr_quintic_inner136.cpp -o /tmp/rr_quintic_inner
    /tmp/rr_quintic_inner all
    g++ -O3 -std=c++17 sims/rr_quintic_patch136.cpp -o /tmp/rr_quintic_patch
    /tmp/rr_quintic_patch 400 425
    /tmp/rr_quintic_patch 425 450
    /tmp/rr_quintic_patch 450 475
    /tmp/rr_quintic_patch 475 500
    g++ -O3 -std=c++17 sims/rr_quintic_finite136.cpp -lgmpxx -lgmp -o /tmp/rr_quintic_finite
    /tmp/rr_quintic_finite 100
    lean --error=hasSorry -DwarningAsError=true formal/RRQuintic136.lean

The Lean file (blob 3bd5ae6c0c5b4a6b77183218e236c08f0673bc44) contains 31 axiom-free kernel-checked scalar inequalities, including both tails, mass, outer bound and slab endpoints. The finite and interval programs are exact, but not end-to-end Lean formalizations. The affine patch code uses floating-point proposals only; different proposals may change its subdivision counts or cause failure, never an uncertified successful patch. Independent review is requested. This is a partial theorem and does not increment the full original-conjecture count.
