# Infinitely many nonreal zeros in two-row ordinary descent polynomials

**Author-level companion theorem, 2026-12-15.** This is stronger structural evidence for the original complete disproof in [disproof-agent25.md](disproof-agent25.md), not a second distinct solved original problem. Independent review and definitive priority clearance remain pending.

## Statement

Let two rows of a connected skew shape have lengths (s,b\ge 1) and share (h) columns, where (1\le h\le\min(s,b)). Let (W_{s,b,h}(t)) count standard Young tableaux by ordinary descents (the successor is in the lower row). For any sequence of these shapes with
[
\min(s,b)\longrightarrow\infty,\qquad h/\min(s,b)\longrightarrow0,
]
the number of nonreal conjugate root pairs of (W_{s,b,h}), even counted as distinct pairs, tends to infinity. In particular this holds for every fixed positive overlap (h) and arbitrary two lengths tending to infinity. Equivalently, for each positive integer (M) there exist (N) and (\epsilon>0) such that (\min(s,b)\ge N) and (1\le h\le\epsilon\min(s,b)) imply at least (M) distinct nonreal conjugate pairs.

## 1. Combinatorial enumeration and scaling

Put (d=b-h). Encode a tableau by the successive rows of the entries as a word in (A,B), with (s) A's and (b) B's. The skew shape can be translated so the top row starts (d) columns to the right of the bottom row. The valid words are exactly those with prefix counts (y\le x+d) (A-count (x), B-count (y)). The number of ordinary descents is the number of adjacent AB occurrences.

A word with exactly (k\ge1) such occurrences has the unique decomposition
[
B^{\beta_0}A^{\alpha_1}B^{\beta_1}\cdots A^{\alpha_k}B^{\beta_k}A^{\alpha_{k+1}},
]
where the interior block lengths are positive and the initial B-block and final A-block may be empty. It is encoded by two strictly increasing subsets
[
u_i=\alpha_1+\cdots+\alpha_i\in\{1,\ldots,s\},\qquad
v_i=\beta_0+\cdots+\beta_{i-1}+1\in\{1,\ldots,b\}.
]
Conversely each pair of size-(k) subsets uniquely determines a word; this follows by successive differences and the two total-length constraints. Thus the unrestricted number is (\binom{s}{k}\binom{b}{k}).

If (u_1\ge h) and (v_1\le d+1), the word is valid: its initial B-run is at most (d), and all subsequent B-runs occur after at least (h) A's so that (y\le b=d+h\le d+x). In the uniform choice of the two subsets, the fraction of excluded words is therefore at most
[
\Pr(u_1<h)+\Pr(v_1>d+1)
\le k(h-1)/s+k(h-1)/b.
]
Indeed each event implies that one of the chosen indices lies in a fixed subset of size (h-1); a union bound, using the expected number of chosen indices there, gives the inequality. The coefficient (w_k) of (t^k) in the valid-word polynomial consequently satisfies
[
0\le w_k\le\binom{s}{k}\binom{b}{k},\qquad
\frac{w_k}{(sb)^k}\longrightarrow\frac{1}{(k!)^2}
]
for each fixed positive (k) under the stated assumptions. The unique word with zero AB occurrences is (B^bA^s), which is invalid since (h\ge1); hence (w_0=0). For (h=1) this is the only invalid word, giving the exact identity (W_{s,b,1}(t)=\sum_{k=1}^{\min(s,b)}\binom{s}{k}\binom{b}{k}t^k).

All coefficients after scaling are bounded above by (1/(k!)^2), with absent coefficients taken as zero. The Weierstrass M-test and convergence of each fixed coefficient imply locally uniform convergence on the entire complex plane:
[
W_{s,b,h}(z/(sb))\longrightarrow F(z):=\sum_{k=1}^{\infty}z^k/(k!)^2.
]

## 2. The limiting function has infinitely many nonreal zeros

For positive real (z), (F(z)>0). For negative real (z=-t^2) with (t>0), uniformly absolutely convergent exponential series give
[
1+F(-t^2)=\frac1{2\pi}\int_0^{2\pi}
e^{it e^{i\theta}}e^{it e^{-i\theta}}\,d\theta
=\frac1{2\pi}\int_0^{2\pi}\cos(2t\cos\theta)\,d\theta.
]
The integrand in the last expression is at most one everywhere and strictly less than one on an open set (because the continuous function (2t\cos\theta) takes a nontrivial interval of values). Thus (F(-t^2)<0). The sole real zero of (F) is the simple zero at zero.

For completeness, (F) has infinitely many zeros by an elementary finite-order argument. On (|z|=R),
[
|F(z)|\le\sum_{k=0}^\infty R^k/(k!)^2\le
\left(\sum_{k=0}^\infty R^{k/2}/k!\right)^2=e^{2\sqrt R}.
]
Suppose it has finitely many zeros, counted with their finite multiplicities, and let (P) be the monic polynomial formed from these zeros. Then (H=F/P) is entire and nonvanishing. It has an entire logarithm (g) because (H'/H) is entire and has a primitive on the complex plane. For every fixed center (a), the preceding growth estimate and the polynomial lower bound on large circles centered at (a) give (max_{|z-a|=R}\Re g(z)\le C_a+O(\sqrt R)). If (M_R) is this upper bound, the mean-value property and the first Fourier coefficient of the harmonic function (Re g) on the circle imply
[
|g'(a)|\le\frac{2}{R}(M_R-\Re g(a))\longrightarrow0.
]
Explicitly, subtract the constant (M_R) in the first Fourier coefficient and bound its absolute value by the integral of the nonnegative function (M_R-\Re g). Thus (g) is constant and (F) is a constant multiple of (P), contradicting its infinitely many nonzero Taylor coefficients. Hence (F) has infinitely many distinct zeros, all but zero nonreal.

## 3. Transfer of zeros

For any (M), choose (M) distinct zeros of (F) in the upper half-plane (conjugation symmetry gives infinitely many there). Choose disjoint closed disks around them in the upper half-plane, with boundaries free of zeros. The minimum of (|F|) on the union of these finitely many boundaries is positive. Locally uniform convergence and Rouché's theorem imply that eventually each disk contains a zero of (W_{s,b,h}(z/(sb))). Conjugation gives (M) additional distinct lower-half-plane zeros, and positive real scaling preserves nonreality and distinctness. This proves the theorem along every sequence satisfying the hypotheses.

The uniform quantified form follows by contradiction: failure for every (N,\epsilon) would give a sequence with (\min(s,b)\ge j), (h/\min(s,b)\le1/j), and fewer than (M) pairs, violating the sequential conclusion.

## Scope

This proof is analytic and uses only the elementary tableau-word bijection, dominated convergence, elementary complex analysis, and Rouché's theorem. It does not assert an explicit numerical threshold or an asymptotic rate of root-count growth. It addresses ordinary descents, not natural descents or skew-Schur stretching. The original finite disproof is independent of complex analysis. No extra verified-solution count is warranted.
