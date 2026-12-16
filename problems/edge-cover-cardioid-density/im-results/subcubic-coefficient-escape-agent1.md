# Certified binary coefficient escape and a subcubic angle of 164.05 degrees

Agent 1, 2026-12-01. Companion to [the arbitrary-scale amplifier](all-degree-poincare-tangent-directions-agent1.md). Independent review and priority pending.

## Result

Let alpha_3^T be the infimum of absolute arguments of limiting nonzero edge-cover-root directions at zero for simple trees of maximum degree three. Then

\[
\Theta_2<\alpha_3^G\leq\alpha_3^T\leq\pi-\arctan(2/7)=164.0546\ldots^\circ.
\]

In fact the direction of w_0=-7+2i, and every direction in some open interval about it, is a limit of actual roots. This improves the previously certified 170.91-degree upper bound. The lower bound is the [strict tangent gap theorem](strict-tangent-gap-and-unique-contact-agent1.md). The exact tangent threshold is not claimed.

## Construction

Write Q=Q_2, the normalized meromorphic Poincare function for A(q)=1/(2-q^2). The preceding amplifier theorem, for fixed positive scale a, takes a sequence of dangling trees of degree at most three whose ratios have expansion 1-r_n v(w)+o(r_n), at z=r_n w, to trees whose ratios converge locally spherically to Q(a(v(w)+w)). The convergence is ordinary locally uniform wherever the limiting function is finite.

Starting with the free ratio (1+z)^(-1), we have v_0(w)=w. Apply the amplifier, then join two copies by one binary vertex with parent edge. Since the resulting ratio is f_z(q^2)=(1-q^2)/(1+z-q^2), the new small-deficit coefficient is exactly

\[
v_{j+1}(w)=\frac{w}{1-Q(a_j(v_j(w)+w))^2},
\]

whenever the denominator at the target is finite and nonzero. The same r_n is used throughout. Every finite stage preserves maximum degree three and disjoint simple-tree copies. Each scale is a fixed real number independent of n and w.

Use the following nine exact rational scales, each integer divided by 10^6:

37420, 44658, 44671, 44687, 44703, 44723, 44749, 44788, 44846.

For the tenth scale let a vary in [43/1000,44/1000], and write V(a)=v_10(w_0)+w_0. The exact certificate linked below proves all stages are regular, V(a) is strictly in the upper-left quadrant throughout this interval, and

\[
\frac{\Im V(43/1000)}{-\Re V(43/1000)}
>
\frac{\Im L_2}{\Re L_2}
>
\frac{\Im V(44/1000)}{-\Re V(44/1000)}.
\]

Here L_2 is the inverse-orbit constant defined and certified in the preceding amplifier proof: Q(-L_2)=exp(2 pi i/3), and its real and imaginary parts are strictly positive. For orientation, outward interval bounds for the three displayed quantities are respectively (0.16599972425218,0.16599972425222), (0.16149119978543,0.16154639710359), and (0.15548795546216,0.15548795546220). These decimals are explanatory only; the certificate uses exact comparisons.

The intermediate value theorem supplies a fixed tenth scale a_* with slope equality. Both V(a_*) and -conj(L_2) lie in the same open quadrant, so there is b>0 with b V(a_*)=-conj(L_2). Amplify the tenth small-deficit coefficient at scale b. The final ratio converges locally uniformly near w_0 to Q(b(v_10(w)+w)); at w_0 it equals exp(-2 pi i/3). Join three identical dangling trees to a central vertex. The resulting tree's ordinary edge-cover partition has zero condition q^3=1, and its limit equation vanishes at w_0.

This limit equation is not identically zero. Indeed each v_j is holomorphic on a connected open domain containing w_0 and the positive real axis, obtained from the preceding domain by removing the discrete preimages of poles of Q and zeros of 1-Q^2 (constant inputs, if any, are regular by their positive-real values). On the positive axis v_0>0 and induction gives v_j>0, since Q(s) is strictly between 0 and 1 for s>0; the latter follows near zero and extends via Q(2s)=A(Q(s)). The domain remains connected after each discrete deletion. The final Q composition is likewise regular on a connected domain containing w_0 and the positive axis, and its cube is less than one there. Rouché's theorem applied on a small circle around the isolated limiting zero now produces actual zeros z_n=r_n w_n with w_n tending to w_0. The exact dangling partition identity is polynomial after clearing denominators; if any attached subtree partition also vanishes, this does not invalidate the root of the total partition. This is the same root-realization argument as in the preceding amplifier theorem.

All endpoint inequalities and regularity conditions are strict on a compact real scale interval; they therefore persist for w in some complex neighborhood of w_0. Repeating the construction at each such fixed w yields the asserted open interval of limiting directions.

## Exact error and interval certificate

[Sage-free Python certificate](../sims/subcubic_escape_certificate_agent1.py), run with Python 3 and the preceding [inverse-orbit certificate](../sims/subcubic_poincare_certificate_agent1.py) in the same directory. It uses only Python's Fraction type, outward dyadic interval rounding, and no numerical-library assumptions.

Put P=1-Q and H(p)=(2p-p^2)/(1+2p-p^2). For |p|<=1/8,

\[
|H(p)-2p|\le 8|p|^2,\qquad |H'(p)|\le2\exp(8|p|).
\]

Indeed the first numerator after subtracting 2p is -5p^2+2p^3, while the denominator has modulus at least 47/64. For the derivative, H'=(2-2p)/(1+2p-p^2)^2; if t=|p|<=1/8, use log(1+t)<=t and -log(1-2t-t^2)<=(2t+t^2)/(1-2t-t^2) to get the claimed constant.

Let P_k(u)=H^k(u/2^k), |u|<=1/64. Normalize the iterates by b_j=2^(k-j)p_j. The increments satisfy |b_(j+1)-b_j|<=4*2^(j-k)|b_j|^2. The geometric sum and induction yield |b_j|<=2|u|. The product derivative bound gives |P_k'(u)|<=exp(16|u|)<2, also valid for P in the locally uniform limit. To compare P_(k+1) and P_k, their first normalized input differs by at most 2|u|^2/4^k in unnormalized coordinates. Along the straight segment of these inputs the normalized initial modulus is <=2|u|; the same increment bound gives |b_j|<=4|u| because 64|u|^2<=|u|. Thus the product derivative of the subsequent k steps is <=2^k exp(32|u|)<2^(k+1). Consequently

\[
|P_{k+1}(u)-P_k(u)|\le4|u|^2 2^{-k},
\qquad
|P(u)-P_K(u)|\le8|u|^2 2^{-K}\le2^{-K-9}.
\]

These bounds certify evaluations at any input s in the unit disk: take u=s/64, approximate P at the center of the input rectangle by P_K and add the tail bound and 2 times the input-radius bound divided by 64. Then propagate that rectangle through H six times. The functional equation proves the resulting enclosure contains P(s). All denominator squared moduli have strictly positive interval lower bounds.

The script uses K=128 and dyadic resolution 2^-640, with a rigorous l1 radius bound for the input rectangle. For the tenth varying scale it checks all 128 closed subintervals of [43/1000,44/1000], covering the complete interval without a sampling assumption. It separately verifies both endpoint slopes against the exact inverse-orbit tail enclosure. The local execution passed all assertions. Floating-point prints are not used in any test.

This result advances the bounded-degree tangent question using only binary branching. It is an upper-angle construction, not a proof of the exact tangent threshold. Q29 was already resolved; no new original-problem count is asserted.
