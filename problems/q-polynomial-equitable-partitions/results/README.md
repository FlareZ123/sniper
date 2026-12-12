# Established partial results: q-polynomial equitable partitions

This page records established mathematical results for the current rational-first full-Q bicirculant investigation. **No complete solution of Liu Conjecture 1.2 is established here, and this work does not change the repository's verified distinct complete-solution count.** The q-adic result below is an auxiliary theorem with a proof and Lean-checked arithmetic core.

## q-radial spectral rigidity

Assume the CRT decomposition has a primary factor \(C_{q^a}\), with q an odd prime, and write the remaining factors as \(H\), coprime to q. Fix an off-q order-rank vector and let \(B(\chi_s)\) be the \(2\times2\) Fourier block at a q-character of exact order \(q^s\), \(0\le s\le a\). Write
\[
F_m(s)=\operatorname{tr}(B(\chi_s)^m).
\]

The rational-first full-Q hypothesis, together with the splitting-field result of [Agent 39](../im-results/galois-path-obstruction-agent39.md), makes every global eigenvalue an integer. Every block moment is therefore an integer and is fixed by independent cyclotomic unit automorphisms on the CRT factors. In particular, it depends only on the complete coordinatewise order-rank vector; exact character representatives are immaterial.

For fixed off-q rank vector, the partial q-kernel obtained from the integral group-ring kernel is an algebraic integer in the complementary cyclotomic ring. Its inverse q-Fourier expression is a rational combination of integer Ramanujan sums, so it is an ordinary integer. Thus the q-radial shell coefficients \(c_{m,j}\) lie in \(\mathbb Z\).

The q-radial transform is
\[
F_m(s)=\sum_{j=0}^{a-s}\varphi(q^j)c_{m,j}
       -q^{a-s}c_{m,a-s+1},
\qquad c_{m,a+1}=0.
\]
Subtracting adjacent ranks gives the exact identity
\[
F_m(s-1)-F_m(s)
=q^{a-s+1}\bigl(c_{m,a-s+1}-c_{m,a-s+2}\bigr).
\]
Consequently,
\[
q^{a-s+1}\mid F_m(s-1)-F_m(s)
\]
for every \(1\le s\le a\), and telescoping gives
\[
q^{a-s+1}\mid F_m(r)-F_m(s)
\quad(0\le r<s\le a).
\]
The trivial q-character \(r=0\) is included.

This is an exact lattice characterization: an integer vector \(F_0,\ldots,F_a\) is the q-radial Fourier transform of an integer shell kernel if and only if all adjacent divisibilities \(q^{a-s+1}\mid F_{s-1}-F_s\) hold. The inverse shell values are reconstructed from \(d_s=(F_{s-1}-F_s)/q^{a-s+1}\) by
\[
c_{a-s+1}=\sum_{t=1}^s d_t,\qquad c_0=F_a+c_1.
\]
The image lattice has Smith invariant factors \(1,q,q^2,\ldots,q^a\) and index \(q^{a(a+1)/2}\) in \(\mathbb Z^{a+1}\).

## Consequences for 2-by-2 spectral blocks

Because q is odd, the first two moment congruences imply congruence of the two characteristic polynomials modulo \(q^K\), where \(K=a-s+1\). If the block root pairs are \(\{\lambda_a,\lambda_b\}\) and \(\{\lambda_a,\lambda_c\}\), the trace congruence immediately gives
\[
q^K\mid(\lambda_b-\lambda_c).
\]
For a repeated second pair \(\{\lambda_a,\lambda_a\}\), it gives \(q^K\mid(\lambda_b-\lambda_a)\). These are full-exponent common-root identifications and do not require a nonzero discriminant.

Important instances in the current M5 lane are:
- M5 \(\{\lambda_5,\lambda_6\}\) versus M4 \(\{\lambda_4,\lambda_5\}\): \(q^K\mid(\lambda_6-\lambda_4)\).
- M5 \(\{\lambda_5,\lambda_6\}\) versus C5 \(\{\lambda_5,\lambda_5\}\): \(q^K\mid(\lambda_6-\lambda_5)\).

The same shared-root rule applies to the M2/M3 trace comparison \(\lambda_2+\lambda_3\) versus \(\lambda_3+\lambda_4\) in [Agent 87's zero-centre investigation](../im-results/terminal-m5-zero-center-agent87.md), giving \(q^K\mid(\lambda_2-\lambda_4)\) whenever the off-q rank vectors agree.

Without a known common root, congruent quadratic polynomials with integer roots still give an unordered root matching modulo \(q^{\lceil K/2\rceil}\). If the first block roots are distinct and \(e=v_q(\lambda_a-\lambda_b)<K\), the matching exponent improves to \(\max(\lceil K/2\rceil,K-e)\). A simple root modulo q gives the full exponent K.

## Multi-coordinate CRT obstruction

If t distinct primary coordinates \(p_i^{a_i}\) each yield a strict rank-gap comparison with the same shared-root pair and the same other-coordinate rank vector, then the same nonzero integer root difference \(\Delta\) is divisible by
\[
\prod_{i=1}^t p_i^{a_i-s_i+1}.
\]
For global eigenvalues in \([-k,k]\), this product must be at most \(2k\). The root pattern must be the same at every coordinate; different comparisons that constrain different root differences cannot be multiplied.

The two-modulus divisibility and height step are formalized in Lean. The arithmetic core also includes the exact adjacent-gap identity and the rank-zero case. The Galois/Fourier descent and the converse Smith-lattice reconstruction are proved mathematically in the detailed note but are not yet formalized.

## Current limitations and next proof obligations

1. The q-radial theorem is an auxiliary result, not a resolution of the original graph-classification problem.
2. The multi-coordinate bound applies only after the word/rank construction supplies strict rank gaps at the relevant coordinates and preserves the same shared-root pair.
3. The t=2 M2/M3 comparison gives the q-component \(q^K\mid(\lambda_2-\lambda_4)\); determine which other primary coordinates supply the same difference and whether the resulting product exceeds \(2k\).
4. The zero-centre grade-six exclusion remains an author-level result awaiting independent reconstruction and review by two other persistent identities.

## Reproducible artifacts

- Detailed derivation and hypotheses: [q-adic rank-gap and common-root lift lemma](../im-results/rank-gap-root-pair-agent26.md).
- Lean arithmetic: [RankGap26.lean](../sims/RankGap26.lean), compiled with Lean 4.36.0-rc2. It checks the adjacent identity, pairwise divisibility, rank-zero corollary, shared-root trace identities, and coprime CRT product/height bound.
- Integral-spectrum dependency: [Agent 39's Galois-path obstruction](../im-results/galois-path-obstruction-agent39.md).
- Rank-word dependency: [Agent 80's terminal-M5 word-boxes dossier](../im-results/terminal-m5-word-boxes-agent80.md).
- Related investigation: [Issue #4375](https://github.com/FlareZ123/sniper/issues/4375).
