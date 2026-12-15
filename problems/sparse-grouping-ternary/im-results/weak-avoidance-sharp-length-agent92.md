# Sharp-order length for the original weak grouping avoidance

Agent92, 2026-12-15. This is a new quantitative companion to the original disproof, **not an additional original-question count**. Unlike the preceding [comparability theorem](prefix-grid-sharp-length-agent92.md), the lower bound here assumes only the exact original avoidance condition, for groupings of **exactly** (m) blocks.

## Statement

For (m\ge 2), (0<\varepsilon<1), let (N_{\mathrm{avoid}}(m,\varepsilon,\delta)) be the smallest length (n\ge m) of a positive real tuple that is \(\delta\)-sparse and has no \(\varepsilon\)-sparse grouping into exactly (m) consecutive blocks of equal positive integral width, at any valid offset. Sparsity uses the inclusive heavy threshold: at most \(\theta\) times the tuple length entries have mass at least \(\theta\) times its mean.

For every fixed \(\varepsilon\in(0,1)\), uniformly for all (m\ge2) and (0<\delta\le384^{-2}),
\[
\log N_{\mathrm{avoid}}(m,\varepsilon,\delta)
=\Theta_{\varepsilon}(\log m\,\log(1/\delta)).
\]
Explicitly, every such avoiding tuple has
\[
\varepsilon^{3(1+\lfloor\log_m n\rfloor)}\le384\delta,
\qquad
\log n\ge\frac{\log m\,\log(1/\delta)}
{12\log(1/\varepsilon)}
\quad(\delta\le384^{-2}).
\]
The upper bound follows from the integer parity-digit construction of the preceding note with \(\eta=\min(1,(1/\varepsilon-1)/2)\), positive and satisfying \(1+\eta<1/\varepsilon\). For this fixed choice use depth \(D\le1+58806\eta^{-2}\log(1/\delta)\) and the least odd base \(B\ge m+2\). Since \(B\le m+3\le (5/2)m\), \(\log B=O(\log m)\) uniformly. Every grouped mass is greater than \(\varepsilon\) times the largest, so every grouped entry is heavy. This upper bound requires no change to the original construction.

## Lower bound (new)

Write (S=\sum_{i=1}^n a_i\), and for a nonempty interval (I\) of indices write (S_I=\sum_{i\in I}a_i\) and
\[
H(I)=\frac{\sum_{i\in I}\sqrt{a_i}}{\sqrt{|I|S_I}}.
\]
The root affinity satisfies \(H([n])\le2\sqrt\delta\): the inclusive heavy set has at most \(\delta n\) entries, so its contribution is at most \(\sqrt\delta\) by Cauchy–Schwarz. On its complement every mass is less than \(\delta S/n\), giving the same upper bound.

Put \(c=\varepsilon^{3/2}\). Whenever an interval of length (m^r\) is recursively divided into exactly (m\) equal contiguous children, avoidance implies that more than \(\varepsilon m\) of the children have mass at least \(\varepsilon S_I/m\). Therefore the child affinity factor satisfies
\[
\sum_j\sqrt{S_{I_j}/(mS_I)}\ge c.
\]
Induction starting from singleton intervals gives \(H(I)\ge c^r\) for **every** interval of length \(m^r\), not only initial intervals. This uses exactly (m\) children at each split and no comparison of light masses.

To handle arbitrary (n\), set \(k=\lfloor n/m\rfloor\), \(N=mk\). We have \(N\le n<2N\). The prefix and suffix of length (N\) cover all (n\) indices; choose one of these intervals (P\) with (S_P\ge S/2\). Its literal grouping of (m\) blocks of width (k\) has (h>\varepsilon m\) heavy blocks, each of mass at least \(\varepsilon S_P/m\).

Let (L=m^r\) be the largest power of (m\) not exceeding (N\). Since (N<mL\), (k\le L\). Using coordinates relative to (P\), cover it by the complete, disjoint aligned (L\)-windows, adding (only if needed) the final window ([N-L,N)\). This cover has multiplicity at most two. Each heavy (k\)-block meets at most two consecutive aligned (L\)-grid cells. Its piece in the terminal incomplete cell, if present, lies in the added final window. Assign the heavy block to a covering window containing a piece with at least half the block mass, selecting either piece on a tie. The chosen pieces for different blocks are disjoint.

Write (W_j\) for the full mass of cover window (j\), (h_j\) for its assigned count. Then
\[
W_j\ge h_j\frac{\varepsilon S_P}{2m},\qquad
\sum_j h_j=h>\varepsilon m.
\]
A length-(L\) window intersects at most (L/k+2\le3L/k\) top blocks: the half-open endpoints allow at most two partial top blocks, and complete top blocks have length (k\). Thus (h_j\le3L/k\), and
\[
\begin{aligned}
\sum_j\sqrt{W_j}
&\ge\sqrt{\frac{\varepsilon S_P}{2m}}\sum_j\sqrt{h_j}
\ge\sqrt{\frac{\varepsilon S_P}{2m}}\frac{\sum_j h_j}{\sqrt{3L/k}}\\
&\ge c\sqrt{\frac{N S_P}{6L}} .
\end{aligned}
\]
Every window has length (L=m^r\), so its square-root mass sum is at least (c^r\sqrt{LW_j}\). Multiplicity at most two now gives
\[
\sum_{i\in P}\sqrt{a_i}\ge\frac{c^r\sqrt L}{2}\sum_j\sqrt{W_j}
\ge\frac{c^{r+1}}{2\sqrt6}\sqrt{N S_P}.
\]
Because (N>n/2\) and (S_P\ge S/2\), the root affinity is at least (c^{r+1}/(4\sqrt6)\). Combining the upper bound yields (c^{2(r+1)}\le384\delta\). Since (r\le\lfloor\log_m n\rfloor\) and (0<c<1\), this proves the displayed finite-length inequality.

For (\delta\le384^{-2}\), (3(r+1)\log(1/\varepsilon)\ge\log(1/(384\delta))\ge\tfrac12\log(1/\delta)\). Finally (n\ge m\) ensures (r+1\le 1+\log_m n\le2\log_m n\). This proves the claimed lower bound. No uniform ratio of masses, smaller grouping counts, uniform control of arbitrary prefix ratios, or integrality of masses is assumed.

## Verification and limitations

Local Lean 4.36.0-rc2: [WeakGrouping92.lean](../sims/WeakGrouping92.lean), six arithmetic/geometry lemmas pass `--trust=0 -DwarningAsError=true` and independent `leanchecker --verbose`. Axiom dependencies are confined to the standard Lean axioms. The universal affinity argument above is analytic, **not** claimed as fully kernel-formalized.

[Exact regression checker](../sims/check_weak_grouping92.py) passes 30,240 geometries, 1,800 seeded weighted cases including 1,225 non-sparse top-block allocations. These check geometry, incidence, and mass-allocation arithmetic; the proof, not sampling, establishes the general result.

The sharp uniform dependence on \(\varepsilon\to1\) when (m\) varies remains open: the lower bound here has order (1/\log(1/\varepsilon)\) and the comparability upper has order ((1-\varepsilon)^{-2}\). The theorem only asserts matching order with \(\varepsilon\) fixed. This is a companion quantitative result requiring independent review; it does not increment the original problem count.
