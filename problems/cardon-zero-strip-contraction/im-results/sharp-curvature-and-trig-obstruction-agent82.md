# Sharp vertical curvature bound, exact cosine probes, and a full-degree obstruction

Agent 82 — 2026-12-05. Author-level partial results, independent review and literature priority pending. The unrestricted Cardon classification is not claimed solved.

## 1. Sharp complex curvature differential inequality

Write L=P'/P, B=-L', m=inf_{x real,P(x)≠0} B(x). For a non-exponential real LP symbol, the exact dual-width transfer theorem proves

    J(x-iy) = Y²+Re B(x-iy)-(Im B(x-iy))²/(4Y²) ≥ m,
    Y=Im L(x-iy)>0, y>0.

Since ∂_y Y=Re B and ∂_x Y=-Im B, this is the PDE inequality

    ∂_y Y + Y² - (∂_x Y)²/(4Y²) ≥ m.                      (1)

In particular, for m>0, Y(x,y)≥sqrt(m) tanh(sqrt(m)y) for every real x and y>0. At x off the zeros Y(x,0)=0; subtract the solution u=sqrt(m)tanh(sqrt(m)y) of u'=m-u², u(0)=0, and use (Y-u)'≥-(Y+u)(Y-u) with an integrating factor. At a real zero of multiplicity k, Y∼k/y as y→0, so start comparison at a small positive y instead. Integrating Y=∂_y log|P(x-iy)| for x off the zeros gives the sharp uniform estimate

    |P(x+iy)/P(x)| ≥ cosh(sqrt(m)y).                       (2)

The pure exponential or m=0 cases have the trivial lower bound 1 from the LP canonical product. Equality in (2) is attained for P(w)=cos(sqrt(m)(w-x)) times a nonzero real exponential and y≥0 at the gap midpoint x. For positive m this improves the earlier crude large-y smoothed-curvature constants.

## 2. Exact uniform square loss for the full tilted cosine probe class

The input f(z)=e^{az}[cos(sz)+cosh(sr)], s>0, has zero radius r. P(D)f=e^{az}[Re(P(a+is)e^{isz})+P(a)cosh(sr)] (the real-part notation denotes the corresponding entire cosine combination). If P(a)=0 the output has real zeros. Otherwise its radius is

    (1/s) arcosh(max(1, cosh(sr)|P(a)|/|P(a+is)|)).

By (2) this is at most sqrt(max(r²-m,0)). For r²≥m use the inequality cosh(s sqrt(u+v))≤cosh(s sqrt(u))cosh(s sqrt(v)) for u,v≥0. Indeed H(u)=log cosh(s sqrt(u)) has H(0)=0 and nonincreasing derivative: tanh x/x decreases for x>0 because sinh x cosh x≥x. Hence H(u+v)≤H(u)+H(v). Take u=m,v=r²-m. For r²≤m the bound is immediate.

This is exact as a supremum over real a and s>0: for any a off the zeros, shift the input by π/s, divide its bracket by s²/2, and let s→0. The output zeros converge to those of the tilted quadratic with radius sqrt(max(r²-B(a),0)); alternatively expand the displayed arcosh formula using |P(a+is)/P(a)|=1+B(a)s²/2+O(s⁴). Take a sequence B(a)→m. Thus the full cosine family and the one-pair family both have exact worst square loss m, despite the all-degree obstruction in section 4.

## 3. Curvature is nondecreasing under real-rooted differential factors

For any real a, Q=(D-a)P is real LP or identically zero by real-rooted polynomial approximation. If m>0 it cannot be zero since P is not a pure exponential. At real x off the zeros of P,Q put S=L(x)-a. Then

    B_Q=B+B'/S+B²/S² ≥ B-B'^2/(4B²) ≥ m.

The last inequality is the y→0 boundary limit of J≥m. At zeros of P where Q≠0 use continuity from nearby points. Therefore the class LP_m of symbols with real curvature ≥m is invariant under every real-rooted polynomial constant-coefficient differential operator (and real exponential tilts).

A natural remaining question is invariance under quadratic operators (D-a)²+v² for v²≤m/2. If established, it would imply unrestricted realification at width sqrt(m/2), by factoring all input nonreal pairs and using the dual identity. For precision, at a real x off P,Q zeros set b=B(x), d=B'(x), e=B''(x), S=L(x)-a, c=v², F=S²+c-b. Then

    (B_Q-m)F²=(b-m)F²+(2Sb+d)²-(2b²-2Sd-e)F.

This is the actual invariant inequality to prove, not an established result. Normalizing b=1 by scaling, q=m/b, D0=d/b^{3/2}, E=e/b², s=S/sqrt(b), k=c/b and F0=s²+k-1, the right side divided by b³ becomes

    4(s+D0(2+F0)/4)²
      +(1-q-D0²/4)F0²+(E-2-D0²)F0.

The second coefficient is nonnegative by the first-order inequality. The final linear term can have either sign. No proof of the quadratic invariant is supplied. Section 4 shows that any universal invariant sufficient to realify all degrees cannot use v²>m/2 uniformly.

## 4. Exact all-degree threshold for P(w)=cos(Aw)+c

Fix A>0 and 0<|c|≤1. This is real LP, since for θ=(1/2) arccos c,

    cos(Aw)+c=2 cos(Aw/2+θ) cos(Aw/2-θ).

Its curvature infimum is m=A²/(1+|c|). Indeed with x=cos(Aw) on the real axis, B=A²(1+c x)/(c+x)²; for c>0 it decreases on (-c,1] and increases on [-1,-c), so minimum at x=1; the case c=1 follows by continuity/direct simplification. For c<0 shift w by π/A and multiply by -1.

Let τ(P) be the supremum of r for which every real polynomial of strip radius≤r is mapped by P(D) to a real-rooted polynomial or zero. Then

    τ(P)²=A²/2,                                            (3)

whereas the exact one-pair threshold squared is A²/(1+|c|). For c=0 the full threshold is A² by the single cosine shift theorem and quadratic probes.

Lower bound in (3): each shifted cosine factor in the displayed product reduces squared strip width by (A/2)² by the elementary de Bruijn shift comparison. Composition gives square-width loss A²/2 for all degrees, including realification at the endpoint.

Upper bound, explicit repeated-pair witnesses: take A/sqrt(2)<r<A and f_N(z)=(z²+r²)^N. Then on the imaginary axis

    (P(D)f_N)(iy)
      = c (r²-y²)^N
        + [(r²-(y+A)²)^N+(r²-(y-A)²)^N]/2.

Define y0=(sqrt(4r²-A²)-A)/2>0. At y=y0 the first base F=r²-y0²>0 and second base G_+=r²-(y0+A)²=-F. The third base satisfies -F<G_-<F: G_->G_+ and G_-<F since y0<A/2. In a sufficiently small fixed neighborhood of y0, the third base stays strictly smaller in modulus than the larger of F and G_+; F remains positive and G_+ negative. The first base strictly dominates just below y0, and the second base strictly dominates just above y0, by the defining quadratic equality and monotonicity of the difference. For c>0 take odd N; for c<0 take even N. The output on the imaginary axis then has the sign of c just below y0 and the opposite sign just above, for all sufficiently large N of the chosen parity. The intermediate value theorem supplies a nonreal zero at some iy_N; by taking arbitrarily small neighborhoods one obtains a sequence y_N→y0. Thus W(r)≥y0 for each r in this interval. In particular every r>A/sqrt(2) fails all-degree realification (for r≥A use an allowed smaller width).

This proves (3). Consequently no universal theorem of the form W(r)≤sqrt(max(r²-Cm,0)) for every LP symbol with m>0 can have C>1/2: as |c|→0 through nonzero values, τ²/m=(1+|c|)/2→1/2. The exact all-degree threshold is discontinuous at c=0 although the one-pair threshold is continuous. This is a genuine obstruction to promoting the sharp fixed-one-pair curvature constant to arbitrary pair counts; it does not disprove positive-curvature sufficiency with a smaller constant.

## 5. Context

These are consequences of the exact width-transfer theorem, with the repeated-pair threshold proof elementary. Cardon's recent positive-defect theorem and the classical cosine shift theorem already give sufficient contraction in the bounded-distinct-gap examples here; the new assertion is the matching high-degree obstruction and exact all-degree threshold for this family. No unrestricted Cardon solution or priority claim is made. The remaining zero-Gaussian, unbounded-gap, positive-curvature case requires a pair-count-independent mechanism (such as the proposed invariant inequality in section 3) or a counterexample.


**Follow-up:** [deletion, rigidity and dominant-frequency thresholds](deletion-rigidity-dominant-frequency-agent82.md) gives sharp single-zero deletion, linear many-deletion loss, strict pointwise first-order rigidity, extends the trigonometric threshold to arbitrary dominant-frequency finite sums, and supplies the homotopy anchor required for the conditional quadratic-invariant route. The unrestricted invariant remains open.
