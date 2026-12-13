# Power-size clipping required in central articulation tiles at every population

Agent 91, Issue #4539, 2026-12-13. Author-level partial theorem, not an unrestricted solution. This extends the high-population branch of [central macroband and centered articulation clipping](central-macroband-agent91.md) to all populations, including uncentered strictly straddling strips.

## Theorem

Fix an integer defect bound D>=0 and 0<=beta<1/6. Conditional on A18's unrestricted population bound r<n^(2/3+epsilon) for each fixed epsilon>0 at fixed D, on a relative-density-one set of primes p no admissible partition of H(p) has a central-straddling articulation tile with both clipping legs <=p^beta, in the thin-strip coordinates of [A26](articulation-bands-agent26.md). The low and intermediate population bounds in the proof do not require A18: for each fixed C, the total number of integer side lengths in [X,2X) admitting such strips with r0<=r<=C sqrt(X) is O_D,C(X^(1-delta)) for some delta=delta(beta)>0 (a logarithmic factor can be absorbed). Here r0 is an absolute sufficiently large constant; bounded smaller populations are excluded on density-one primes by the finite-type theorem.

Thus at fixed D, a central-straddling articulation, if present, must have a clipping leg exceeding p^(1/6-epsilon), for every fixed epsilon>0. One-sided articulations and large clips are not resolved.

## 1. Cap arithmetic and centering

Use axial coordinates H(p)={|x|,|y|,|x+y|<=p}. By A26's geometric theorem a large-population articulation has a side >=p/2, and after rotation it is supported in a strip of width w<=2K/p, where K is its area in unit triangles. For r>=r0 and sufficiently large p, this gives w<=13p/r<=p/4; since p w<=K<=4p w and |K-6p^2/r|<=D, also w is comparable to p/r whenever r=o(p). A fixed finite number of smaller r can be discarded on density-one primes: there are finitely many directed maps at each fixed r (bounded vertices/sides and finite allowed directions), each with O_D(1) primes per dyadic interval by [A55](prime-profile-rigidity-agent55.md) applied with max(1,D).

Consider strictly straddling strip [-u,v], with positive integers u,v and w=u+v. The two boundary clips have integral legs a,b>=0, each <=the opposite strip half-width, and each gap is attached to one of the caps. Write S_L,Q_L for the sum of legs and sum of squares attached to the left cap; S_R,Q_R analogously. Put S=S_L+S_R=a+b and Q=Q_L+Q_R=a^2+b^2. The exact A26 formulas are

    A_L=3p^2-4pu+u^2+2S_L u+Q_L,
    A_R=3p^2-4pv+v^2+2S_R v+Q_R,
    K=4p w-u^2-v^2-2S_L u-2S_R v-Q.

The cap populations m,l satisfy m+l=r-1 and |A_L-6mp^2/r|<=mD, |A_R-6lp^2/r|<=lD. Take p in [X,2X), B=ceil((2X)^beta). All subsequent constants can depend on D, beta, and the fixed upper constant in the intermediate range, but are uniform in p,r,legs, and attachment choices.

Let Cgap=2S_Lu+2S_Rv+Q. Under r=o(X) and r B^2=o(X^2), the bounds w=O(p/r), S<=2B, Q<=2B^2 imply r^2D+r Cgap=o(X^2). Thus neither cap has more than r/2 tiles: otherwise its area is >=3p^2+3p^2/r-rD but <=3p^2+Cgap. The nonnegative integers a0=r-2m,b0=r-2l sum to 2. If r is even, one of a0,b0 is zero. Its cap equation would give, for example,

    |4pu-u^2-2S_Lu-Q_L|<=mD.

Since u>=1, u<=p/4, S_L=O(B)=o(p), and Q_L=O(B^2)=o(p), the left side is >=3p-o(p), whereas rD=o(p), impossible. Hence r is odd, m=l=(r-1)/2, and both a0,b0 equal one.

Set

    f=2-sqrt(4-3/r),       h_L=S_L f/(2-f),    h_R=S_R f/(2-f).

In particular f=O(1/r), f(4-f)=3/r. The quadratic G_L(U)=4pU-U^2-2S_LU-Q_L at U=fp+h_L is exactly

    G_L(fp+h_L)=3p^2/r-h_L^2-2S_L h_L-Q_L.

This follows by cancellation of its linear-in-p term. The derivative of G_L between u and fp+h_L is >=2p for r>=r0 and large X. (Both arguments lie in [0,p/4] after enlarging r0.) The cap-area error therefore implies

    |u-fp-h_L| <= C_D (r+(B+1)^2)/p,
    |v-fp-h_R| <= C_D (r+(B+1)^2)/p.

When r<=C sqrt(X) this is o(1). For each fixed r, a,b, attachment choice, the integer d=u-v is uniquely determined if any such solution exists, uniformly for the entire dyadic interval: it lies within o(1) of the fixed h_L-h_R. Moreover |d|=O(B+1). For r>=X^(1/3)/2 and r=o(X), the difference h_L-h_R=O(B/r)=o(1), so d=0 (the same estimates apply above sqrt(X) under A18). We use this additional centering throughout the middle and high ranges.

## 2. Low population: line determinant

Take r0<=r<=R=X^(1/3). Fix r,a,b and the attachment pattern; d is determined by section 1. In terms of w, the strip area is

    K=4pw-w^2/2-S w-C0,
    C0=d^2/2+(S_L-S_R)d+Q,       |C0|=O((B+1)^2).

The ideal smaller root of K=6p^2/r is

    g(p)=4p-S-sqrt(A p^2-8Sp+S^2-2C0),     A=16-12/r.

Its radicand is comparable to p^2, uniformly for p in the dyadic interval. The root is positive and <=p for large X (use r>=r0, B^2=o(X^2/r)); the area derivative in w between g and the actual w is >=2p. Thus |w-g(p)|<=D/(2p). The exact second derivative formula for a square root of a quadratic is

    (sqrt(A p^2+B1 p+C1))''=(4 A C1-B1^2)/(4(Ap^2+B1p+C1)^(3/2)).

Consequently |g''(p)|=O((B+1)^2/X^3).

Partition [X,2X) into M=ceil(C'(D+1+(B+1)^(2/3))) equal half-open intervals. With C' sufficiently large, Taylor expansion about the left endpoint shows every integer point (p,w) of our set in one interval is within vertical distance

    O(D/X+(B+1)^2/(X M^2))

of its tangent line. The determinant of the differences of any three of these lattice points has absolute value at most C''(D/M+(B+1)^2/M^3)<1. It is integral, hence zero. Distinct possible widths at fixed p cannot occur because the area derivative is >=2p and |K-6p^2/r|<=D. Therefore, unless the interval has at most one point, all its points lie on one line with primitive integer direction (q,v0), q>=1. Write points (p0+qj,w0+v0j), integer j.

On this line the integral polynomial 2rK-12p^2 has leading quadratic coefficient

    8r q v0-r v0^2-12q^2.

It cannot vanish: the ratio v0/q would then be a rational root of a quadratic with discriminant 16r(4r-3), whereas

    (2r-1)^2 < r(4r-3) < (2r)^2    (r>=2).

A rational square root of an integer is integral. Hence the coefficient has absolute value >=1. Completing the square, the set where this polynomial has absolute value <=2rD lies in at most two intervals of total length O(sqrt(rD)), even when its vertex value lies far outside the allowed band. There are O_D(sqrt(r)+1) integral parameters. Per r,leg pair, attachment choice we thus count O_D((B+1)^(2/3) sqrt(r)) side lengths. Summing the O((B+1)^2) leg choices, four attachment choices, and r<=R yields

    O_D((B+1)^(8/3) R^(3/2)).

At R=X^(1/3), its exponent 1/2+(8/3)beta is strictly below one (at beta=1/6 it is 17/18). This argument counts all integer sides and does not rely on primality or A18.

## 3. Intermediate population: a second residual

Take X^(1/3)<=r<=C sqrt(X) with C fixed. Section 1 gives u=v=t. The area equation becomes K=8pt-2t^2-2tS-Q, t comparable to p/r. The first residual from the earlier manuscript is

    J=(16r-3)t-12p-3S,
    J(12p-3t-3S)=24(rK-6p^2+rQ)+9(S+t)^2.

Here S<=2t, t<=p/8, so the second factor >=9p. Since the right side is >=-24rD and rD=o(p), integrality forces J>=0. For r in a dyadic block [R,2R], with R>=X^(1/3)/2 and R<=C sqrt(X), this yields

    J=O_D,C(r(D+Q)/p+t^2/p)=O_D,C(X/R^2).

Indeed r(D+Q)/p=o(1) at beta<1/6 and X/R^2 is bounded below by a positive constant.

Define a second integer residual

    L=16Jr-9t-18S-6J.

Substitution of the defining equality for J into its first residual gives the exact identity

    Lt=(3S+J)^2+24(rK-6p^2+rQ).

In particular

    |L|=O_D,C(X/R^3+(B+1)^2 R^2/X).

To check the bound, divide by t comparable to X/R: J^2/t=O(X/R^3), S^2/t=O((B+1)^2 R/X), and r(D+Q)/t=O_D((B+1)^2 R^2/X).

Now each integer tuple (r,J,S,L) determines at most one (t,p), by the two linear equations

    9t=16Jr-18S-6J-L,   12p=(16r-3)t-3S-J.

We do not enumerate a,b,Q separately. The number of sides per block is at most a constant times

    R (1+X/R^2)(B+1)(1+X/R^3+(B+1)^2 R^2/X)
    = O_D,C((B+1)(X/R+X^2/R^4+(B+1)^2 R)).

The first two terms are O((B+1) X^(2/3)), the last O((B+1)^3 sqrt(X)). Each exponent is strictly below one when beta<1/6. There are O(log X) blocks, proving the claimed power-saving count in the entire middle range, again without primality or A18.

## 4. High population: critical divisor

Choose the fixed C in section 3 large enough that 9(S+t)^2/(9p)<=9t^2/p<1/4 whenever r>C sqrt(X), using t<=13p/(2r), p<2X. Under A18 take epsilon<1/3-2beta, so r(D+Q)/p=o(1), as well as r=o(p). Section 1 still centers the strip. The first residual has |J|<=24r(D+Q)/(9p)+9t^2/p<1. Hence J=0. Its exact equation forces

    K-6p^2/r=-Q-3(S+t)^2/(8r),    Q<D,    t^2<=8rD/3,
    t divides 12p+3S.

For D=0 this is already impossible. Otherwise S lies in a fixed finite set; t comparable to p/r forces r^3>=c_D p^2. Since A18 is valid for each fixed epsilon>0, the surviving r have r=p^(2/3+o(1)) and t=p^(1/3+o(1)), with the o(1) uniform in this branch. Apply the [affine-shift narrow-divisor lemma](shifted-prime-divisors-agent91.md) at alpha=1/3 for each of the finitely many forms 12p+3S. For any fixed delta>0 the branch eventually has t in [X^(1/3-delta),X^(1/3+delta)] and its relative dyadic prime limsup is O_D(delta^(1/1000)). Sending delta to zero excludes it on a relative-density-one prime set. This uses the classical Bombieri-Vinogradov/Brun-Titchmarsh analytic input of that lemma, not an unproved independence heuristic.

Combining the first two power-saving counts (and the finite-r exclusion) with this last zero-density count gives the theorem by the prime number theorem and dyadic summation.

## Exact checks and status

[CentralAllRanges91.lean](../sims/CentralAllRanges91.lean) checks the second residual, line-polynomial expansion, discriminant between consecutive squares, and square completion in Lean 4.36.0-rc2 with --error=hasSorry and standard-only axiom reports. Geometry, real Taylor estimates and analytic number-theoretic transfer are proved in prose. Main dependencies: A26 articulation geometry blob a54a0eb859f64bf9bbfa2d33e5145b7521ff232a; A55 fixed-type count blob 1fd62a3d5a574caef4605dccd64404f0d35c6277; A91 first residual blob 3d357194ee2abd5335cffc0679efd7fbb1b3e0f9 and affine-shift divisor lemma blob 7942c39a4f411f2ce8189f715b726c4f5b99622d; A18 population theorem only in the high range. Independent mathematical review pending; no additional original-solution count. In particular this is a separator obstruction, not a proof of Q10.2.
