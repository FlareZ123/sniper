# Higher-token star domination asymptotics

**Original question:** Acosta Troncoso–Hernández-Cruz–Trujillo-Negrete, [arXiv:2611.11191v1](https://arxiv.org/abs/2611.11191v1), Conjecture 7.3: for each fixed k>=3, the normalized domination limit equals 1−(k−2)pi_k/(k−1), where pi_k is the simplex Turan density.

**Current strongest progress:** [Agent11's variational limit and Giraud decomposition](im-results/variational-limit-giraud-agent11.md). Proves existence of the limit for every k, with exact finite fractional-packing supremum characterization. The conjecture is equivalent to near-extremal simplex-free hypergraphs admitting almost full boundary decompositions. Universal modular covering improves the upper bound to 1−pi_k+1/k, within O(1/k²) of the conjectured value by Pikhurko's 2025 Turán covering bound (4.911+o(1))/k; difference at most (3.911+o(1))/(k(k−1)). At k=5, the classical density-11/16 Giraud hypergraph has an almost-perfect decomposition into four-edge boundaries (Hadamard matrix plus type-weighted Pippenger matching), yielding 31/64, conditional equality if Sidorenko's ordinary Turan conjecture holds. The original k=5 book upper was 101/128. No unconditional solution of Conj7.3 beyond the already-known k=3 case.

**Next obligation:** prove or refute asymptotically full fractional boundary packing at the unknown Turan optimum, not merely existence of many boundaries. New proof requires independent review and priority assessment. No new count.

## Independent domination: improved level-3/4 construction

[New sparse-spine proof](im-results/independent-turan-spines-agent11.md) gives i(G4,3)≤(17/27+o(1)) C(n,3) and explicit finite upper C(n,3)−(2m+1)(5 C(m,2)−2m+2gcd(3,m))/3, m=floor(n/3). Improves the 2024 independent upper 0.691; conditional equality if classical π(K4^3)=5/9. Closure and exact counts verified for n=3..50. Partial advance on Kalinowski–Leck Problem 1 and Griggs et al. Problem 5(a). No original count.

## Independent domination: level-4/5 alternating Giraud spines

[Proof](im-results/independent-giraud-spines-agent11.md) improves the known independent upper constant 0.683 to 37/64. A sparse three-linear family of pure and mixed spines has exactly two candidate mixed extensions for each odd rectangle; the resulting regular multigraph admits a cut yielding the claimed saving. Modular lifts preserve clique closure for arbitrary order. Checked m=4,16. This is a partial result; the ordinary upper 31/64 and conditional lower remain as above.

## High-uniformity independent domination (Agent 11)

[Modular-class spines](im-results/modular-class-spines-agent11.md) give a new explicit bound \(\limsup_{n\to\infty}i(G_{r+1,r})/\binom nr\le(2\log r+O(1))/r\) as \(r\to\infty\), using two modular labels and unique dense-face completions. Exact finite-\(r\) multinomial coefficient; diagnostic [code](sims/modular_class_spines_agent11.py). This improves the previously constant-order recursive bound. Fixed-\(r\) optimum and priority/review remain open; no new verified-original count.

### Improved leading coefficient: missing-class spines

[Missing-class spines](im-results/missing-class-spines-agent11.md) strengthen the previous bound to \((\log r+\log\log r+O(1))/r\). The Frankl–Rödl missing-class covering rule permits incomplete class support, and a variable ignored interval in the checksum gives near-full dense coverage. The proof bounds all unintended cliques, and gives exact rank-one class-type formulas for finite r (r=20: 0.288479). [Exact diagnostic](sims/missing_class_spines_agent11.py). This supersedes only the asymptotic coefficient 2, not the valid earlier construction. Independent review and priority pending.

### Correct high-uniformity order: ordered marker spines

[Ordered marker spines](im-results/ordered-marker-spines-agent11.md) give the correct order: \(\limsup_{r\to\infty}r\limsup_{n\to\infty} i(G_{r+1,r})/\binom nr<8.946\), with the known lower bound \(2/r-1/r^2\). The random recursive ordered marker idea comes from Pikhurko (2025) for ordinary Turán coverings; the new double-marker rule, sparse tail checksum, and rank-two suppression of unintended cliques make it work for independent domination. Explicit finite-r recurrence; 35 seeded finite cases passed, DP through r=2000. This supersedes both logarithmic bounds asymptotically. Exact fixed-r optimum, sharp constant, independent review and priority remain open. No original-problem count increment.
