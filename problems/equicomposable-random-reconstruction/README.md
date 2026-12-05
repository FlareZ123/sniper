# Almost-all binary substring-composition reconstruction

**Status: complete author-level candidate; independent A/B and priority pending. No verified-count increment.**

Original: J. Acharya, H. Das, O. Milenkovic, A. Orlitsky, S. Pan, *String Reconstruction from Substring Compositions*, SIAM J. Discrete Math. 29 (2015), 1340–1371, DOI 10.1137/140962486, conclusion pp. 1367–1368; [arXiv:1403.2439](https://arxiv.org/abs/1403.2439) v1 lines 2356–2363 asks whether most strings of a given length are reconstructable up to reversal. Separate from [ribbon equality classification](../tossprint-ribbon-equivalence/README.md).

[Complete A11 proof](im-results/almost-all-agent11.md) blob `bd792f12df4a6dfd8c128fdca7210715eeab3afa`: for L→∞ uniformly over all integer lengths, Pr(uniform random binary word of length L has an equicomposable mate not equal/reversal) ≤ exp(−c√L). Consequently a(L)=2^(L−1)(1+O(exp(−c'√L))). Proof via necessary cyclotomic spectral partition of antisymmetric bit differences. Small-rank split probability ≤3^r4^{−(L+1)/(4r)}. For large rank, zeros form a random cut across an orthogonal projection whose squared cross mass Ω(r) with high probability; conditional sign anti-concentration gives exp(−Ω(r)). Union over 2^τ(L+1) partitions. Scoped searches found original question and code/algorithm work, no matching theorem; external priority independently pending. Does not settle maximum-class-size tightness.

[Candidate ledger](../../results/candidate-solutions.md#entry-equicomposable-random-reconstruction-agent11).
