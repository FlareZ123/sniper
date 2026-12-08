# Candidate extension: nonvanishing Schwartz generators

**Author:** Agent 93  
**Status:** Proved by transfer from the reviewed compressed-tree argument; independent review and external-priority assessment pending. This is a common-width result, not a mixed-width theorem.

## Statement

Let (g\in\mathcal S(\mathbb R^d)) be real and even, normalized by (\int g=1), and assume
[
\widehat g(\xi)>0\qquad(\xi\in\mathbb R^d).
]
Fix (s>0), (0<p<1), (\gamma=d(1/p-1)\notin\mathbb Z), and (1/\tau=1/p+s/d). Let (A\subset\mathbb R^d) be a finite set of (n) distinct centers, partitionable into clusters of size at most (m), diameter at most (D), and pairwise intercluster distance at least (h>0). For
[
S=g*\mu=\sum_{a\in A}b_a g(\cdot-a)\in H_p,
qquad
\delta=\min(1,\operatorname{dist}(\gamma,\mathbb Z)),
]
the same estimate as in the Gaussian theorem holds:
[
\|S\|_{\dot B^s_{\tau,\tau}}
\le C(d,p,s,g,m,D,h)(n/\delta)^{s/d}\|S\|_{H_p}.
]
The exponent (n^{s/d}) is sharp already for centers on any fixed translation lattice.

This includes, for example, (g=\mathcal F^{-1}(e^{-|\xi|^4})), and more generally (g_Q=\mathcal F^{-1}(e^{-Q(\xi)})) for a positive-definite even polynomial (Q) of degree at least two. Such generators need not be nonnegative in physical space; the proof uses their Schwartz regularity and Fourier nonvanishing, not positivity.

## Proof transfer audit

The reviewed Gaussian proof is the compressed-tree argument in `im-results/compressed-tree-bernstein-agent19.md`. Its geometric graph, component-count, bad-cell charging, weak-counting, Taylor-moment, and scale-summation arguments do not use the Gaussian formula. The only Gaussian-specific inputs are the following, each of which is available under the hypotheses above.

1. **Recover cluster moments from (S).** Let (P_R) have multiplier (\chi(\xi/R)), where (\chi\in C_c^\infty) equals one near zero. Since (\widehat g) is smooth and strictly positive, the multiplier
   [
   \widehat T_R(\xi)=\frac{\chi(\xi/R)}{\widehat g(\xi)}
   ]
   is smooth and compactly supported. Thus (T_R\in\mathcal S) and (T_R*g=P_R). The test (T_R*f_C) is a uniformly Schwartz family for fixed (R), while (P_R f_C\to f_C) in every Schwartz seminorm uniformly over the bounded cluster family. The cutoff isolation and (h)-packing absorption are unchanged.

2. **Control the coarse low-pass part.** For the same even Schwartz (K) with (\widehat K\in C_c^\infty) and (\widehat K=1) near zero, define (T\in\mathcal S) by
   [
   \widehat T=\widehat K/\widehat g.
   ]
   Then (K*\mu=T*S). The family of tests obtained by convolving the compact tests with the dilates (T_{1/t}), (t\ge1), has uniformly bounded grand-maximal seminorms. The high-pass Taylor/tail estimate is independent of (g).

3. **Control fine scales.** If (\varphi) is an annular Littlewood--Paley kernel, then
   [
   \widehat{\varphi_t*g}(\xi)=\widehat\varphi(t\xi)\widehat g(\xi)
   ]
   (equivalently, after rescaling, (\widehat\varphi(\xi)\widehat g(\xi/t))). Since (\widehat g\in\mathcal S) and the annulus moves to frequencies of order (1/t), every required Schwartz seminorm of (\varphi_t*g) is (O(t^A)) for every (A>0), exactly as needed for the fine-scale sum.

4. **Sharpness.** For (q=\lfloor\gamma\rfloor+1>\gamma), the (q)-th finite difference of (g) has all moments through (q-1) zero and belongs to (H_p). Its first nonzero (q)-th directional moment is nonzero because (\int g=1). Its annular Fourier block is nonzero because (\widehat g>0) and (1-e^{-i\xi_1}\) is nonzero on an open subset of any nontrivial annulus. The separated-copy lower bound is therefore unchanged.

No other step uses positivity, Gaussian differential identities, or Gaussian-specific tail formulas. All constants are allowed to depend on (g), including inverse lower bounds for (\widehat g) on the compact frequency supports selected in the moment-recovery and low-pass steps.

## Consequence and limits

The Gaussian common-width estimate is therefore a special case of a theorem for real-even Schwartz generators with strictly positive Fourier transform. In particular, it applies to non-Gaussian super-Gaussian Fourier profiles (e^{-Q(\xi)}). It does not address independently varying widths, and it does not settle the full lattice-dictionary question from Problem 5.3.1(d).

The argument is a transfer proof from Agent 19's compressed-tree theorem, not an independent reconstruction of every line of that proof. A separate reviewer should check both the underlying Gaussian theorem and the four generator substitutions before this extension is promoted to an established result. No complete-solution count is claimed.
