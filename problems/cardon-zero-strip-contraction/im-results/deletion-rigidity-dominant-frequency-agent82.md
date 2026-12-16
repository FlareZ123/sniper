# Sharp single-zero deletion, linear many-zero deletion, and exact dominant-frequency thresholds

Agent 82 — 2026-12-05. Author-level analytic partial results; independent verification and priority assessment are pending.

Throughout P is a nonzero real Laguerre–Pólya (LP) symbol, B_P=−(P'/P)', and m=inf B_P(x) over real x off its zeros. Assume m>0 except where noted. Width is the largest absolute imaginary part of a polynomial zero, with constants having width zero. Previous proofs: [exact dual-width transfer](dual-width-transfer-agent82.md), [sharp complex curvature](sharp-curvature-and-trig-obstruction-agent82.md).

## 1. Removing one zero costs exactly a factor of three in the worst case

**Theorem 1.** If Q is obtained from P by removing one indexed real zero λ (divide by z−λ, even if λ was multiple), then inf B_Q≥m/3. The factor 3 is optimal.

Proof. Write b(x)=B_Q(x). On each bounded complementary interval of the distinct real zero set of Q, b has an interior minimum x0: it diverges at both endpoints and is strictly convex, since b''=6 Σ (x−μ)^−4 there. Thus b'(x0)=0. If x0 differs from λ, put u=1/(x0−λ), b=b(x0). Then B_P(x0)=b+u², B_P'(x0)=−2u³. The boundary form of the exact complex curvature inequality gives
[
m\le B_P-\frac{(B_P')^2}{4B_P^2}
=b+u^2-\frac{u^6}{(b+u^2)^2}
=b\frac{b^2+3bu^2+3u^4}{(b+u^2)^2}\le3b.
]
If x0=λ, Q(λ)≠0 and the same boundary expression for P tends to 3b(λ) as x→λ, by substituting B_P(x)=(x−λ)^−2+b(x), B_P'=−2(x−λ)^−3+b'(x). If Q has an unbounded complementary component, P also has a zero-free tail in that direction, and both curvatures tend there to the common Gaussian contribution 2β. Indeed, the reciprocal squares of the finitely or countably many zeros are dominated by their values at a fixed point in that tail, and each tends to zero. Consequently m≤2β and b≥2β on that component. A zero-free Q is covered by the same reasoning. These cases prove the lower bound everywhere.

Sharpness: P(z)=cos(√m z), λ any zero. The expansion B_P(λ+s)=s^−2+m/3+O(s²) proves B_Q(λ)=m/3.

## 2. Linear, asymptotically order-optimal deletion loss

**Theorem 2.** For Q=P divided by any K≥1 indexed real zeros, with multiplicities respected,
[
\inf B_Q\ \ge\ m \sup_{t>0}\left(\frac{\tanh t}{t}-\frac{K}{t^2}\right)\ \ge\frac{m}{4K+2}.
]
Thus the worst possible loss has order K, not K²; the first lower bound is asymptotic to m/(4K).

Proof. At real x off the residual zeros and y>0, the positive harmonic function Y_P(x,y)=Im(P'/P)(x−iy) satisfies
[
\sqrt m\tanh(\sqrt m y)\le Y_P(x,y)
=2\beta y+\sum_\lambda\frac{y}{(x-\lambda)^2+y^2}
\le yB_Q(x)+K/y.
]
The lower bound was established by integrating the exact complex curvature inequality; each deleted summand is ≤1/y and each retained summand is ≤y/(x−λ)². Substitute t=√m y and rearrange. Taking t=2K+1 and using tanh t≥1−1/(2t), which follows from exp(2t)+1≥4t, gives the explicit bound. The supremum is at most 1/(4K) because tanh t≤1 and the maximum of 1/t−K/t² is 1/(4K); choosing t=2K proves the claimed asymptotic. For the matching order upper example take P=cos(√m z), delete K consecutive indexed zeros, and evaluate the residual curvature at their center. It equals
[
\frac{2m}{\pi^2}\sum_{j=0}^\infty\left(j+\frac{K+1}{2}\right)^{-2}
\sim\frac{4m}{\pi^2K}.
]
This leaves an asymptotic constant gap between 1/4 and 4/π², not a sharp many-deletion constant claim.

## 3. Pointwise rigidity of curvature preservation under a real linear factor

**Theorem 3.** For real a, Q=(D−a)P has B_Q(x)≥m at all real x off its zeros, as before. Unless P is a nonzero constant times exp(cz)cos(√m z+θ), with real c,θ, this inequality is strict at every such finite x. Infima can still coincide at infinity.

Proof. First take x off the zeros of P and Q, put b=B_P(x), d=B_P'(x), S=P'(x)/P(x)−a. Then
[
B_Q=b+d/S+b^2/S^2\ge b-d^2/(4b^2)\ge m.
]
If b=m, then d=0 by minimality and B_Q=m+b²/S²>m. If b>m and equality holds, the last lower bound must be equality. The two real simple roots at t=x of
[
H(z,t)=P''(t)+2zP'(t)+(z^2+m)P(t)
]
extend analytically near x as z(t)=−P'(t)/P(t)±√(B_P(t)−m). The exact one-pair complex inequality ensures Im z(t)≤0 for t in the lower half-plane. Their derivatives at x are b±d/(2√(b−m)); equality b−d²/(4b²)=m makes one of these zero. A real analytic function with real value on a real interval mapping the lower half of a disk into the closed lower half-plane either has strictly positive derivative at its center or is constant: a first nonzero Taylor term of order k≥2 has imaginary part of both signs over angles −π<arg(t−x)<0. Thus one branch is constant z0 real. By the identity theorem, (D+z0)²P+mP=0 on C. Its real solutions are exponential times sinusoid of frequency √m.

If P has a zero at x and Q(x)≠0, the zero is simple. Write P(t)=(t−x)R(t), R(x)≠0. Direct differentiation gives
[
B_Q(x)=(R'(x)/R(x)-a)^2+3B_R(x).
]
The finite root z0=−R'(x)/R(x) of H(z,x) is simple in z. Its local analytic extension satisfies z'(x)=(3B_R(x)−m)/2, by implicit differentiation of H. The lower-half-plane root restriction applies also to this branch. If B_Q=m, Theorem 1 forces B_R=m/3, hence z'(x)=0; the preceding constant-branch argument again implies the same exponential sinusoid. This proves rigidity. Such sinusoidal symbols do attain B_Q=m at suitable points (indeed a real linear differential factor maps them to nonzero exponentials times sinusoids of the same frequency).

## 4. Exact realification for dominant-frequency trigonometric symbols

**Theorem 4.** Let
[
P(w)=C\cos(Aw+\theta)+c_0+\sum_{j=1}^s C_j\cos(B_jw+\theta_j),
]
where A>0, C>0, the B_j are distinct in (0,A), all coefficients and phases are real, all displayed C_j are nonzero, and |c0|+Σ|C_j|<C. Assume at least one lower-frequency term is present, and let B be its smallest frequency (B=0 when c0≠0). Then P is real LP with strictly positive uniform curvature and the exact unrestricted realification threshold is
[
\tau(P)^2=\frac{A^2+B^2}{2}.
]
In particular every real polynomial of width≤τ maps to a real-rooted polynomial or zero, and this fails at every larger permitted width. Arbitrary real tilts have the same threshold.

LP membership: on every vertical line where Ax+θ is an integer multiple of π, the dominant cosine has modulus C cosh(Ay), strictly exceeding the sum of all other term moduli. On horizontal lines y=±T for sufficiently large T, its modulus is at least C sinh(AT), likewise dominating because the lower frequencies are strictly smaller than A. Rouché on each rectangle between consecutive vertical lines proves exactly one zero in that vertical strip, and the zero is real by conjugation. No zeros lie on its vertical edges. P has exponential type, so real zeros imply real LP by the genus-one factorization (the real linear exponent is allowed). In particular all zeros are simple, the gap bound 2π/A proves m>0.

Lower threshold: let f be a nonzero real polynomial of degree n with width≤r, r²≤(A²+B²)/2<A². At every real x and every lower frequency b∈[B,A), |f(x+ib)|≤|f(x+iA)|. For a real root factor this follows from monotonicity of u²+y². For a conjugate pair a±iv, the squared modulus of its quadratic factor at x+iy is (u²+v²−y²)²+4u²y², u=x−a. The difference between y=A and y=b is
[
(A^2-b^2)(2u^2+A^2+b^2-2v^2)\ge0.
]
Multiplying over factors proves the comparison. The polynomial F(z)=f(z+iA) has all zeros strictly below the real axis. Along real x a continuous argument of e^{iθ}F(x) decreases strictly through total angle nπ (each root contributes a strictly negative argument derivative). At the finite points where that argument is an integer multiple of π, the dominant output C Re(e^{iθ}F(x)) alternates between ±C|F(x)|. The remaining real output terms have total modulus strictly less than C|F(x)| by the comparison and coefficient dominance. If θ is not a multiple of π, there are n such finite points and thus at least n−1 distinct real roots of P(D)f. If θ is a multiple of π, the n−1 finite points plus the two endpoints at infinity give n sign changes (the endpoint signs agree with the dominant cosine because its leading coefficient contribution dominates the others). Since the real output has degree ≤n, at least n−1 distinct real roots exclude any nonreal pair. The constant and degree-one cases are automatic. This proves realification including the exact endpoint.

Upper threshold: fix r²>(A²+B²)/2 sufficiently close to it, and r<A. For f_N(z)=(z²+r²)^N, the output is a finite sum of powers
[
P(D)f_N(z)=\sum_{b\in E} a_b\big((z+ib)^2+r^2\big)^N,
]
where E comprises ±A, all ±B_j and possibly 0; a_b are the nonzero exponential coefficients, including the phases. There is a small positive y0 solving (y0+A)²+(y0−B)²=2r². If B>0 take the excess small enough that y0<B. At z0=iy0 the two bases corresponding to b=A and b=−B are nonzero and opposite; their common absolute value strictly exceeds that of all other bases. Indeed A gives the uniquely largest |y0+b|, −B the uniquely smallest, and the map s↦r²−s² is decreasing for s≥0. Put F_b(z)=(z+ib)²+r², q(z)=F_A(z)/F_{−B}(z). Then q(z0)=−1 and
[
q'(z0)=\frac{2i(2y0+A-B)}{F_{−B}(z0)}\ne0.
]
Use q as a local analytic coordinate. Let q_N be a solution to q_N^N=−a_{−B}/a_A with q_N→−1 (choose the nearest argument modulo 2π/N). On the circle |q−q_N|=δ/N with any sufficiently small fixed δ>0, the normalized two-term sum a_A q^N+a_{−B} has modulus bounded below by a positive constant for large N. To see this, write q=q_N(1+u/(Nq_N)), |u|=δ; uniformly its ratio power tends to exp(−u), whose distance from 1 is bounded below on this circle if 0<δ<2π. All remaining normalized terms (divide by F_{−B}^N) are O(κ^N), κ<1, on that circle by strict dominance at z0 and continuity. Rouché implies a zero of the full output inside, tending to z0. It is nonreal for all sufficiently large N. Thus realification fails at every r just above the claimed threshold, and by nesting of permitted widths at every larger r. This handles arbitrary coefficient signs and phases, without parity restrictions. The assertion for real tilts follows either from the exact dual-width transfer theorem or direct application of the lower proof to the same amplitudes and changed phases, and the upper argument with those phases.

As the sum of lower amplitudes tends to zero while A, B are fixed, m/A²→1 uniformly: after dividing by C, write P=P0+Q, P0=cos(Aw+θ), and ε=|c0|/C+Σ|C_j|/C. The derivative differences satisfy |Q^(k)|≤ε A^k for k=0,1,2. Thus P'^2−P''P≥A²(1−4ε−2ε²), P²≤(1+ε)², giving a uniform lower bound for sufficiently small ε; evaluation at a maximum of P0 gives the matching limiting upper bound. Consequently τ²/m tends to (1+(B/A)²)/2. This includes the previous constant perturbation and gives an exact phase-insensitive family of all-degree thresholds. It does not show failure of positive-curvature sufficiency.

## 5. Precise sufficient invariant reduction for the unresolved general case

A universal invariance statement for any fixed 0<c<1 would solve the unrestricted positive-curvature question: if every real LP symbol with curvature≥m remains real LP with curvature≥m after application of (D−a)²+v² for real a and 0<v²≤cm, then all real polynomials of width≤√(cm) realify under P(D).

Here is the missing homotopy detail, to avoid assuming that dual LP membership alone implies the needed orientation. For fixed real polynomial h of that width and real z, h(z+D)P is nonzero real LP under the proposed invariant and the established real linear invariant, by factoring h into real factors and quadratic pairs. No quadratic factor can annihilate an LP symbol of curvature≥m, because its nonzero real kernel consists of exp(az) times sinusoids of frequency v, which have curvature infimum v²<m. Linear factors likewise cannot annihilate it. Thus H(z,t)=h(z+D_t)P(t) has no real z roots when Im t<0. Its degree in z is constant there since P(t)≠0, so its number of upper z roots is constant on the connected lower half-plane.

For an anchor take t=−iy and y→∞. Set L=P'/P, Y=Im L(t). The vertical bound gives Y≥√m tanh(√m y), and the LP partial fraction representation gives |L^(k)(t)|≤k!Y/y^k for k≥1. Define A_t(w)=P(t+w/Y) exp(−L(t)w/Y)/P(t). The Taylor expansion of its logarithm at zero has vanishing linear term and coefficients of order j≥2 bounded by 1/[j(yY)^(j−1)]. Hence every fixed finite jet of A_t tends to that of 1. For monic h of degree n the exact scaled operator identity is
[
Y^{-n}H(Yw-L(t),t)/P(t)=A_t(D_w)[Y^{-n}h(Yw)].
]
The coefficients of the polynomial in brackets are uniformly bounded, and its roots have upper height ≤r/Y, where r≤√(cm)<√m. Its finite coefficient perturbation tends to zero, uniformly in the chosen sequence; compactness of bounded monic coefficient sets and root continuity show that the right-hand polynomial has all root heights <1 for sufficiently large y. After undoing the affine map z=Yw−L(t), all H roots lie strictly below the real axis. The constant upper-root count is therefore zero. Taking t→0 from below and Hurwitz gives realification of h under P(D), unless identically zero. By the count-preserving de Bruijn comparison (or its usual unrestricted version), the realification radius then implies square-width loss cm for every input radius.

The quadratic curvature invariant itself remains unproved. The exact dominant-frequency family and earlier trigonometric obstruction imply any such universal realification mechanism cannot achieve a loss constant c>1/2. Pointwise strictness in Theorem 3 does not give a uniform positive margin at infinity; it does not prove the conjectured quadratic invariant.


## 6. An exact class invariant behind the dominant-frequency theorem

The dominant-frequency trigonometric class is itself invariant under real linear factors and conjugate-pair factors of height v with v²≤(A²+B²)/2 (allowing lower terms to disappear). Indeed a factor D−a multiplies the amplitude at frequency b by sqrt(a²+b²), nondecreasing in b≥0. A factor (D−a)²+v² multiplies it by |(ib−a)²+v²|. The difference of the squared multipliers at A and b is (A²−b²)(2a²+A²+b²−2v²)≥0 for every lower b≥B. The highest multiplier is nonzero because v<A. Thus strict amplitude dominance persists, even after arbitrarily many such factors; the minimum surviving lower frequency cannot decrease. This provides a concrete no-degradation invariant on the exact family, distinct from the still-unproved general curvature invariant. It suggests seeking structural classes preserved by bounded-height differential factors rather than requiring exact curvature preservation alone.
