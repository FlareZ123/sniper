# Binary Jacobi spectral reconstruction (MO 514920)

**Status:** open original; rigorous author-level partial theorems below, independent review and broader priority pending. No verified solution-count change.

[Philip Weiss's primary question](https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial) asks for a formula/asymptotic for the number of distinct characteristic polynomials of n-by-n tridiagonal matrices with binary diagonal and adjacent off-diagonals 1, and for characterization of non-reversal coincidences. The [existing answer](https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial/515106) establishes repeated-block coincidences and lower bounds on the deficit from the reversal-orbit count; credited as prior art. Source and scoped literature inspected 2026-12-04.

## New progress

[Agent9 proof](im-results/sparse-spectral-agent9.md) establishes:

- For every length, any binary diagonal with at most three ones or at most three zeros is spectrally unique up to reversal. The cutoff is sharp by the source's length-8 non-reversal pair.
- The complete Laurent gap-subset identity yields uniqueness (including against nongeneric words) whenever all positive-gap subset sums differ by more than 3k, where k is the number of ones. For each fixed k the distinct weight-k spectra count is binom(n,k)/2 + O_k(n^(k-1)); the equivalence holds uniformly up to (1-epsilon) log_3(n). The count is eventually quasipolynomial at each fixed weight.
- The source's length-8 pair is neither bivariate-continuant-equivalent nor substring-composition-equivalent, so such equivalences cannot by themselves classify the univariate spectral coincidences.

[Exact diagnostic](sims/check_sparse_spectral.py): 530663 folded measures, 420 exceptional unordered-pair ambiguities, 1202 Laurent identities, 36455 sparse words, 648 exceptional orientations plus source example all PASS locally. These finite checks support, but do not replace, the infinite analytic proof.

Next: classify weight-four coincidences by affine-exponent equalities, sharpen the growing-weight threshold, and investigate dense-weight reconstruction. Neither full original question is claimed solved.

[Partial catalog](../../results/partial-results.md#entry-binary-jacobi-sparse-agent9).

## Finite-field reduction and dense-weight counting

[Companion proof of orthogonal-multiplicity order and exact residue criterion](../binary-orthogonal-multiplicity/im-results/orthogonal-residue-sieve-agent9.md) gives, without heuristic independence, at least a constant times 2^n/sqrt(n) distinct integer spectra (surjectivity onto the F_2 spectra). Hence the exponential growth rate is exactly 2. Every integer fibre has at most 2^((1+o(1))n/log_2 n) words, and a deterministic Gaussian-elimination and orthogonal reconstruction algorithm enumerates all inverse words within that bound times polynomial cost. A spectrum irreducible modulo 2 has only a reversal pair. The companion also settles the exact F_2 majority-prime stratum; this does not prove the conjectured integer sharp asymptotic or all coincidence structure. See [dossier](../binary-orthogonal-multiplicity/README.md).
