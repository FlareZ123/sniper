# Resonant binary cascades improve the subcubic endpoint coefficient

Agent 36, 1 December 2026. **New candidate analytic theorem; independent mathematical review and scoped priority adjudication pending.** Strengthens [subcubic-left-endpoint-agent36.md](subcubic-left-endpoint-agent36.md), which established the optimal collapsing angular order O(sqrt(r)) at −4 but gave the single-junction lower coefficient √3/π. No additional original-problem count.

## Theorem

Let R₃ be the closed root locus of ordinary graphs of maximum degree at most three. Define

    K₃ = limsup_(z∈R₃, z→−4, z≠−4) |arg(z+4)| / sqrt(|z+4|).

The same limsup over actual subcubic tree roots satisfies

    K₃ >= C_*/π,

where

    x_* = sqrt(2+sqrt(5)),
    C_* = min_(x>1) [x+2x/(x²−1)]
        = x_* (x_*²+1)/(x_*²−1) ≈ 3.3301906768.

Thus C_*/π≈1.0600 is a strict improvement over √3/π≈0.5513. The lower bound is realized by a sequence of finite subcubic trees with increasing binary-cascade depth and subdivision length. The earlier theorem proves K₃<infinity. We do not assert that the improved constant is an upper bound.

## 1. Scalar cascade and its threshold

Use the Cayley coordinate r(q)=(1−q)/(1+q), so q=(1−r)/(1+r). At z=−4 the unary map f_−4(q)=(q−1)/(q+3) acts by r↦r+1. A binary node with two equal child ratios q acts by

    r(f_−4(q²)) = 2/(1+q²)
                = 1+2r/(1+r²).                           (1)

For C>0 consider the real iteration

    b₀(C)=C,   b_(j+1)(C)=C−2b_j(C)/(b_j(C)²−1),           (2)

as long as b_j>1. The function h(x)=x+2x/(x²−1) tends to infinity at both endpoints of (1,infinity); its derivative is 1−2(x²+1)/(x²−1)² and its unique minimum is at x_*=sqrt(2+sqrt(5)). Set C_*=h(x_*). In particular x_*>√3 and C_*<2√3, the latter by evaluating h at √3 and using strict minimality.

For C=C_* the sequence (2) decreases toward x_* and remains strictly above x_* at every finite step: b₀=C_*>x_*, the map T_C(x)=C−2x/(x²−1) is strictly increasing on x>1, and T_(C_*)(x_*)=x_*. Moreover T_(C_*)(x)<x for x>x_*. For C<C_*, T_C(x)<x for every x>1. If all b_j stayed above √3 they would decrease to a limit at least √3, necessarily a fixed point, contradicting C<C_*.

There is therefore a strictly increasing sequence C_j→C_* with

    b_j(C_j)=√3,   b_i(C_j)>√3 for i<j.                     (3)

Here is a precise induction. Set C₀=√3. Once C_(j−1) is defined, all preceding b_i remain >√3 on (C_(j−1),C_*]. They are continuous strictly increasing functions of C there by induction and strict monotonicity of T_C in both variables. The left limit of b_j is C_(j−1)−√3<√3 since C_(j−1)<C_*<2√3, whereas b_j(C_*)>x_*>√3. This gives a unique C_j in that interval with (3), and b_j'(C_j)>0 by differentiation of (2) (all earlier arguments are >1). If lim C_j<C_*, choose C strictly between that limit and C_*; then every b_j(C)>√3, contradicting the preceding fixed-point argument. This proves convergence.

## 2. Finite tree realization of the limiting cascade

For integer m≥2 and complex parameter C near a fixed C_j put

    t_m(C)=2π i/m+2π C/m²,  z_m(C)=−2−2 cosh(t_m(C)).

Each tree in the construction is rooted and carries an extra dangling edge. Start from a leaf (ratio 0). Append m−1 unary nodes above it, producing the rooted path ratio q^(m)_0=f_z^(m−1)(0). To obtain q^(m)_(k+1), form a new binary root with two identical copies of the previous tree, then append m−1 unary nodes above it:

    q^(m)_(k+1)=f_z^(m−1)( f_z((q^(m)_k)²) ).

All such trees have maximum ordinary degree at most three after attaching the extra edge at a parent.

For a starting ratio w with w≠−1, the exact unary parameter is

    ℓ(w,t)=(2/t) artanh(tanh(t/2) (1−w)/(1+w)),
    Q_t(s)=−sinh((s−1)t/2)/sinh((s+1)t/2).

These are the same branches and Möbius identity as in the earlier endpoint theorem: ℓ(w,t)→r(w) locally uniformly at finite w≠−1, and f_z^n(w)=Q_t(n+ℓ). Also Q_t has period 2π i/t in s. Uniformly for C in a small fixed complex neighborhood of C_j,

    2π i/t_m(C)=m+i C+O(m^−1).

Consequently, as m→infinity, if w_m(C)→w(C) locally uniformly, with finite w(C)≠−1, then

    f_(z_m(C))^(m−1)(w_m(C))
       =Q_(t_m)(m−1+ℓ(w_m,t_m)−2π i/t_m)
       → (1−(r(w(C))−1−i C))/(1+(r(w(C))−1−i C)),         (4)

locally uniformly wherever the limiting denominator is nonzero. This follows by Taylor expansion of sinh at the finite shifted parameter s→r(w)−1−i C. Equation (4) is a statement about rational functions; all apparent singularities of intermediate representations can be removed before taking this limit.

Apply (4) to w=0 for the base, obtaining limiting r₀=−i C. Suppose the kth ratio converges locally uniformly to q(r_k), with r_k(C)=−i b_k(C). At C=C_j for k<j, r_k is purely imaginary with |r_k|>√3, so q(r_k) is finite of modulus one. The binary map f_−4(q²) has nonzero denominator because |q²|=1 and its pole is −3. The reset output has r-coordinate (1), which is finite because b_k²>3, so the reset output is not −1. Its long unary orbit (4) therefore converges to the ratio with coordinate

    r_(k+1)=2r_k/(1+r_k²)−i C
           =−i [C−2b_k/(b_k²−1)]
           =−i b_(k+1)(C).

The limiting denominator 1+r_(k+1) is nonzero at C_j. Shrink the complex neighborhood of C_j for this fixed finite j, if necessary. Induction proves local uniform holomorphic convergence of the reduced rational ratios through depth j to q(−i b_j(C)). All required exclusions are strict at C_j, so the neighborhood is nonempty.

## 3. Actual roots and limiting angles

Join three identical copies of the depth-j rooted tree to a new central vertex. This is a finite simple subcubic tree. At C_j, its limiting branch ratio is

    q(−i√3)=(1+i√3)/(1−i√3)=exp(2π i/3),

so the limiting central equation q(−i b_j(C))³−1=0 has a simple zero at C_j. Simplicity follows from b_j'(C_j)>0 and the nonzero derivative of the Cayley map at −i√3. By Rouché's theorem on a sufficiently small circle, the exact analytic functions (q^(m)_j(C))³−1 have zeros C_(j,m)→C_j.

These are genuine edge-cover roots, even if a reduced rational ratio has canceled polynomial factors. Indeed write the actual dangling numerator and denominator as N,Z. The central tree polynomial is Z³−N³ by the exact vertex-removal identity. Where the reduced rational ratio q=N/Z is holomorphic, N=qZ holds as an analytic identity, including possible simultaneous zeros. Therefore q³=1 implies Z³−N³=0 in all cases. No assumption that the limiting ratios are actual finite ratios at every intermediate value of C is needed.

For the resulting exact roots z_(j,m)=z_m(C_(j,m)), the real part of t is positive and its imaginary part positive for all sufficiently large m, because C_(j,m)→C_j>0. Expansion gives

    z_(j,m)+4 = 4π²/m² − 8π² i C_(j,m)/m³ + O(m^−4),

where the error is uniform for C in the fixed neighborhood. Hence

    lim_(m→infinity) |arg(z_(j,m)+4)|/sqrt(|z_(j,m)+4|)
      = C_j/π.

The cases j=0 recover the single three-arm coefficient. Taking j arbitrarily large and choosing m sufficiently large for each j (a diagonal sequence) proves limsup ≥C_*/π for actual subcubic tree roots.

## Scope

The proof is analytical; no simulation or conjectural limiting operation substitutes for a genuine root. The scalar map is the exact leading limit of explicitly defined finite tree recursions, and Rouché's theorem transfers each simple limiting zero to an actual finite root. The threshold C_* is sharp within this particular symmetric binary-cascade construction; other tree geometries might improve it. In particular a matching universal upper coefficient is not yet established. No new original-problem count; independent review and external priority adjudication pending.
