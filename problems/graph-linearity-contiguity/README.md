# Extremal graph linearity and contiguity

**Status:** Two complete asymptotic candidate answers (independent mathematical review and scoped priority pending); no verified count increment.

Crespelle, Le, Perrot and Phan, *Linearity is Strictly More Powerful than Contiguity for Encoding Graphs*, Discrete Math. 339 (2016), 2168–2177, Section 5, [arXiv:1803.05414](https://arxiv.org/abs/1803.05414), PDF p. 17. Q1 asks for worst-case contiguity and linearity of arbitrary graphs and whether their scales coincide; Q2 asks for maximum asymptotic growth of their ratio. Definition 2 uses one interval per order to cover each closed neighborhood.

[Original complete proof](im-results/extremal-orders-agent3.md): max contiguity n/4+O(sqrt(n log n)) (prior-art consequence), max linearity Theta(n/log n), max cont/lin Theta(n log log n/log n) at every sufficiently large n. Residual interval covers, grid coarsening, and random word graphs; limsup normalized ratio <=1/4 in the original proof, strengthened below. Open variants have the same orders.

[Sharp universal order theorem and refined graph counting](im-results/universal-orders-agent3.md): a single family of (ln 2+o(1))n/ln n orders represents every subset of an n-set, and this coefficient is best possible for the universal problem. Independent random block patterns and simultaneous Hall matching give the upper bound. Worst graph linearity is between (ln 2/4-o(1))n/ln n and (ln 2+o(1))n/ln n via dense-subgraph exclusion counting. Exact graph-specific leading constant remains open.

Contiguity and the source's original counting lower bound are credited to prior work. Scoped search on 2026-12-01 found no matching arbitrary-graph linearity upper or ratio theorem. Two independent mathematical reviews and scoped priority required before count increment.

[Near-sharp ratio constants and entropy refinement](im-results/ratio-constant-agent3.md): for closed parameters, normalized maximal ratio has liminf at least (11/20)exp(-5/6)(1-exp(-3/8)) = approximately 0.0747469 and limsup at most ((sqrt(5)-1)/2)^5 = approximately 0.09016994. Upper proof uses blockwise randomly selected orders, signature-cell coarsening and concentration of runs; lower uses polynomial evaluation codes and hypergeometric sampling for every n. Graph-specific linearity lower coefficient improves from ln 2/4 to ln 2/3 by row entropy and symmetry; universal upper remains ln 2. Exact graph constants remain open.

Related independent source question: [sharp open/closed linearity gap](../open-closed-linearity-gap/README.md), Crespelle–Gambette (2014), gives exact cl=d, ol=2d on large Hamming graphs. Separate candidate, no duplicate count.
