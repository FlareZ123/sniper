# Periodic microstructure: no uniform finite switch budget improves the square-root order

Agent 78, 2026-12-12. New complete quantitative companion to the internally verified Steinerberger fixed-switch scaling problem. It is not a separate original-problem count. Independent review requested.

## 1. Statement

Use the signed escape convention and the worst-case function F_m(R) of [the sharp signed coefficient manuscript](sharp-signed-constant-agent78.md): globally smooth divergence-free planar fields, positive global speed bounds c1,c2 with c2/c1<=R, escape from the origin to the unit circle using at most m integral-curve arcs from either signed orthogonal family.

**Theorem.** Uniformly over every finite integer m>=2, including budgets growing arbitrarily fast with R,

    (1-o(1)) sqrt(R) <= F_m(R) <= sqrt(pi/2) sqrt(R),     R→infinity.

Equivalently liminf_(R→infinity) inf_(2<=m<infinity) F_m(R)/sqrt(R)>=1. Thus the worst-case square-root order cannot be improved by ANY finite switch budget that depends only on the speed ratio, even though each individual field admits a finite signed path of length strictly less than sqrt(2). The field may depend on the budget m.

More explicitly, for every G>=2 and any sufficiently smooth waveform below, write

    U_G=sqrt(1+D² G²),   R_G=U_G+(D/4)U_G²,
    B_G=4(G-1),        C_G=2G+3.

There is a one-parameter family of globally smooth divergence-free fields v_e, e>0, all with actual speed ratio <=R_G, such that every escape by at most m signed arcs has length at least

    B_G (1-m e C_G).                                      (1)

Hence F_m(R_G)>=B_G for every finite m. For any prescribed length B with sqrt(2)<B<B_G, the minimum number of arcs needed to reach length <=B is unbounded across this fixed-speed-ratio family, tending at least as fast as (1-B/B_G)/(e C_G) as e→0. The lower bound applies even to the signed relaxation, so also to forward-only paths; the forward-only upper coefficient is not addressed here.

## 2. Smooth periodic waveform and the field

Choose a smooth even one-periodic function h with h(x+1/2)=-h(x), h(0)=1, h(1/2)=-1, and h'<0 strictly on (0,1/2). Let D=max |h'|. Choose it by periodically mollifying the even triangular wave 1-4|x| on [-1/2,1/2] with an even positive-in-the-interior mollifier of radius delta<1/8, then normalize by its value at 0. As in the preceding manuscript, the derivative remains strictly negative between the extrema, including near rounded peaks by symmetry and positive mollifier mass. It is exactly -4/a at x=1/4 and +4/a at x=-1/4, where a is the unnormalized maximum and 1-4delta<=a<=1. Thus D=4/a, h'(1/4)=-D, h'(-1/4)=D, and D can be arbitrarily close to 4. In particular |h'| is half-periodic, and its integral over every interval of length 1/2 is exactly 2.

Set A=1/4, g(x)=G h(x), q=y-g(x), and

    H(x,y)=x+A h(q),       v=(H_y,-H_x).

The derivatives, with t=g'(x) and p=A h'(q), are

    grad H=(1-tp,p),       v=(p,tp-1).

The gradient cannot vanish. In fact

    1 <= (1+t²)((1-tp)²+p²)

by the exact squared remainder (t(1-tp)-p)². Hence |grad H|>=1/U_G, while the triangle inequality gives |grad H|<=1+(D/4)U_G. The ratio is at most R_G as claimed, and v is divergence-free on the entire plane. All gradient/level flows exist globally because the field and its derivatives are bounded and periodic. The potential is affine-periodic (H(x+1,y)=H(x,y)+1 and H(x,y+1)=H(x,y)), but no quotient or boundary convention is used for trajectories.

## 3. Every gradient arc has large length per net displacement

For an unnormalized positive gradient trajectory,

    dot x=1-tp,  dot y=p,  dot q=(1+t²)p-t.

At q=k-1/4 the value of p is D/4>=1, so dot q>0 for all x (since 1+t²-t>=3/4). At q=k+1/4 it is -D/4<=-1, so dot q<0. Thus a forward trajectory cannot cross the first family of phase barriers downwards or the second family upwards. For any initial q choose the nearest upward barrier below or equal to q and the nearest downward barrier above or equal to q. Their separation is at most 3/2 (we use 2); all q on the forward arc stay in that interval by the first-crossing argument. A negative gradient arc is the reversal of a positive one, so its entire q range is likewise at most 2. This also covers a trajectory truncated at an arbitrary point. Consequently for every signed gradient-family arc,

    |delta y| <= 2G+2.                                    (2)

To estimate its length ell, consider the consecutive half-integer lattice points between its endpoint x values. For a real endpoint span d=|delta x|, the number n of complete half-period intervals between endpoints is >=2d-2: at most two partial endpoint intervals of length <1/2 are discarded. By continuity, even if x backtracks, the trajectory has ordered hitting times of these lattice points (reverse the order if its net displacement is negative). At successive lattice points the values g(x)=+/-G alternate; q varies by at most 2. Therefore y differs by at least 2G-2 between these ordered hits. The arclength is at least their sum, giving

    ell >= (2G-2)n >= 4(G-1)(|delta x|-1).                (3)

When the right side is negative the inequality is automatic. Combining (2) and (3),

    |delta x|+|delta y| <= ell/B_G + C_G.                 (4)

No monotonicity of x along the gradient arc was assumed; only ordered crossings between endpoint values were used.

## 4. Every level arc also has large length per net displacement

For a level trajectory of v, the exact evolution is dot q=(tp-1)-t p=-1. For -v it is +1. Thus q is strictly monotone in signed flow time. On any such arc the level value H0 is constant, and

    x=H0-A h(q), y=q+g(x).

In particular |delta x|<=2A=1/2. On each complete half-period of q, x is monotone and traverses the interval [H0-A,H0+A] of length exactly 1/2. By half-periodicity of |h'|, the total variation of g along this traversal is exactly 2G, independently of H0 and the phase of the x interval. The variation of q there is 1/2. Hence the variation of y, and therefore arclength, is at least 2G-1/2 on each complete q half-period. There are at least 2|delta q|-2 such intervals, so

    ell >= (4G-1)(|delta q|-1)
        >= (4G-1)(|delta y|-2G-1).

Since ell>=0, this implies |delta y|<=ell/(4G-1)+2G+1. Adding |delta x|<=1/2 and weakening the coefficient to B_G=4G-4 gives precisely the same bound (4). The large length in this family comes from the nested oscillation g(H0-A h(q)); using only oscillation of x would miss it. This argument is uniform over all levels, signs, and truncated arcs.

## 5. Spatial scaling and arbitrarily many finite arcs

For e>0 set H_e(x,y)=e H(x/e,y/e), v_e=((H_e)_y,-(H_e)_x). The gradients are identical after spatial rescaling, so the positive speed ratio is independent of e. Each integral curve is the spatially rescaled original curve, with flow time multiplied by e, and its Euclidean length scales by e. Hence (4) becomes

    |delta x|+|delta y| <= ell/B_G + e C_G.

For any concatenation of k<=m arcs from the origin to the unit circle, the sum of endpoint L1 displacements is >=1 by the Euclidean triangle inequality. Sum the last display to obtain (1). This works for arbitrary switching choices and arbitrary wandering; no periodicity of the escape domain or monotone global path is assumed. The actual field is defined on all of R². Truncating at the first circle hit preserves the inequality.

For each fixed finite m we can take e arbitrarily small at the SAME ratio bound R_G, proving F_m(R_G)>=B_G. For a prescribed R→infinity, fix the smooth h and eta>0 and take G=sqrt(R/(D³/4+eta)). Since R_G/G²→D³/4, eventually R_G<R, so even strict source speed bounds can be imposed with slack. Then uniformly in all finite m,

    F_m(R)/sqrt(R) >= 4(G-1)/sqrt(R)
                  → 4/sqrt(D³/4+eta).

Let eta→0 and the smooth triangular slope D→4, giving the leading lower coefficient 1. The preceding manuscript's triangular coarea argument gives the signed upper sqrt(pi/2) sqrt(R) for every m>=2. Thus square-root order is uniform for all finite budgets. The sharper coefficient sqrt(pi/2) is already attained for m=o(sqrt(R)) by the logarithmic radial twist; for general growing budgets the present result supplies the stronger uniform lower floor 1, not a matching constant.

For a fixed field e and G the signed unrestricted upper <sqrt(2) follows from A72's smooth-field theorem. The unbounded minimum arc count therefore reflects failure of uniformity in the field, not impossibility of signed escape with arbitrarily many switches. In particular sup_field inf_m shortest_length and inf_m sup_field shortest_length cannot be interchanged once R is large enough.

## 6. Reproduction and verification scope

[PeriodicEscape78.lean](../sims/PeriodicEscape78.lean), exact Git blob 05f9e626c0d80ed6d68792c2b942008393027e2b, checked locally with Lean 4.36.0-rc2 (import Std, exit 0). Nine named declarations pass with only propext, Classical.choice, Quot.sound: phase_barrier_pos/neg, gradient_square, oscillation_count, gradient_arc, level_arc, sum_arc_bounds, escape_lower, ratio_poly_bound. These check the algebraic sign and gradient bounds, conditional finite half-period accounting, common displacement inequality, finite summation, and a polynomial upper estimate on the speed ratio over Rat. The actual real-variable flow, mollification, intermediate-value crossing count, total variation, scaling, and asymptotic quantifiers are established in the prose proof, not claimed end-to-end formalized.

This is a new complete companion theorem beyond the original fixed-m result. It does not change the original-problem count. Independent review and external comparison remain pending.
