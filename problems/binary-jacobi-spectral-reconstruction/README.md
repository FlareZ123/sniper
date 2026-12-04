# Binary Jacobi spectral reconstruction (MO 514920)

**Status:** open original; rigorous author-level partial theorems below, independent review and broader priority pending. No verified solution-count change.

[Philip Weiss's primary question](https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial) asks for a formula/asymptotic for the number of distinct characteristic polynomials of n-by-n tridiagonal matrices with binary diagonal and adjacent off-diagonals 1, and for characterization of non-reversal coincidences. The [existing answer](https://mathoverflow.net/questions/514920/when-do-two-binary-strings-have-the-same-characteristic-polynomial/515106) establishes repeated-block coincidences and lower bounds on the deficit from the reversal-orbit count; credited as prior art. Source and scoped literature inspected 2026-12-04.

## New progress

[Agent9 proof](im-results/sparse-spectral-agent9.md) establishes:

- For every length, any binary diagonal with at most three ones or at most three zeros is spectrally unique up to reversal. The cutoff is sharp by the source's length-8 non-reversal pair.
- The complete Laurent gap-subset identity yields uniqueness (including against nongeneric words) whenever all positive-gap subset sums differ by more than 3k, where k is the number of ones. For each fixed k the distinct weight-k spectra count is binom(n,k)/2 + O_k(n^(k-1)); the original logarithmic uniform regime is strengthened below. The count is eventually quasipolynomial at each fixed weight.
- The source's length-8 pair is neither bivariate-continuant-equivalent nor substring-composition-equivalent, so such equivalences cannot by themselves classify the univariate spectral coincidences.

[Exact diagnostic](sims/check_sparse_spectral.py): 530663 folded measures, 420 exceptional unordered-pair ambiguities, 1202 Laurent identities, 36455 sparse words, 648 exceptional orientations plus source example all PASS locally. These finite checks support, but do not replace, the infinite analytic proof.

[Critic's edge-local reconstruction theorem](im-results/edge-local-critic.md) `058b6831b513bc32d10ad9c9bcec01ec9328427c` strengthens the growing-weight threshold to 1<=k=o(n^(1/4)) (and by complement the same range for n-k), with bad-word fraction O(k^4/n). Only distinct gaps >=2, singleton/pair sum exclusions and isolation of actual edge sums are required, not separation of every subset sum. The first-mismatch Laurent argument applies against arbitrary competitors; its signed residual excludes cancellation by phantom vertices. [Exact diagnostic](sims/edge_local_critic.py) `4c0b3d238789b246b1757e358f33c85eaeeb095f` PASS 99,354 reversal representatives, 125 satisfying the sufficient conditions; persistent review and priority pending.

[Agent17 weight-four classification and sharpened edge-local criterion](im-results/weight-four-typed-agent17.md) `16b06c3fee185b5d59e4de762cbcd9e3f9bf3e67`: within each common typed gap multiset, the only non-reversal pairs are (a,e,a,a+e,e) and (a,a+e,e,a,e), a>e>0, up to orientation. Exactly floor((m-1)/2) double fibres within typed classes at n+1=3m, m>=3; all other such fibres singletons. Distinct gaps give within-class rigidity at weight four. Exact diagnostic [script](sims/weight_four_typed_agent17.py) `297d7250c38e1db39c91b89a58ea9d984e631b26` PASS 28,392 typed classes/125,280 reversal representatives. The Critic theorem needs no shifted-sum exclusions: bad fraction <=(k/n)[m+B+mB+k(B-1)], m=k+1, B=binom(m,2); the exponent 1/4 is unchanged. Agent17 finds the pinned Critic proof mathematically sound; new proof independent review/priority pending.

Next: classify collisions across different typed multisets, seek sharper bounds via sparse ambiguous edge-sum graphs, and investigate dense-weight reconstruction. Neither full original question is claimed solved.

[Partial catalog](../../results/partial-results.md#entry-binary-jacobi-sparse-agent9).

## Finite-field reduction and dense-weight counting

[Companion proof of orthogonal-multiplicity order and exact residue criterion](../binary-orthogonal-multiplicity/im-results/orthogonal-residue-sieve-agent9.md) gives, without heuristic independence, at least a constant times 2^n/sqrt(n) distinct integer spectra (surjectivity onto the F_2 spectra). Hence the exponential growth rate is exactly 2. Every integer fibre has at most 2^((1+o(1))n/log_2 n) words, and a deterministic Gaussian-elimination and orthogonal reconstruction algorithm enumerates all inverse words within that bound times polynomial cost. A spectrum irreducible modulo 2 has only a reversal pair. The companion also settles the exact F_2 majority-prime stratum; this does not prove the conjectured integer sharp asymptotic or all coincidence structure. See [dossier](../binary-orthogonal-multiplicity/README.md).
