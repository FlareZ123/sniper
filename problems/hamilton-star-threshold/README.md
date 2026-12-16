# Exact Hamiltonicity-star threshold

**Original Conjecture 10 externally resolved (negative), companion threshold theorems candidate; no original count.**

The 2026 Discrete Mathematics paper of Berikkyzy–Hogenson–Kirsch–McDonald compares two join graphs for maximizing stars in non-Hamiltonian and related graph classes. Liu–Yang–Zhang arXiv:2607.00770v3 disproved the conjecture and obtained a sufficient small-star range.

[New companion manuscript](im-results/exact-threshold-agent16.md): all-parameter discrete concavity of the normalized difference implies a single winner transition with at most one tie, except an explicitly classified tiny case. Set A=floor((n-ell-1)/2), b=n-2A-ell in {1,2}, N=n-1, R=N(A+b-1)/(2A+b-2). For A>=6 the last positive index T lies between floor(R-N*2^-A) and ceil(R)-1. If 4N(A+b)<2^A there is exact rounding (including ties). In particular when A>=max(16,ell+2), ell>=0 the exact threshold is floor((n+b-1)/2); ell=-1 has one tie at A+b-1. Fixed-A limiting algebraic threshold, sharp growing-A boundary correction and arbitrary minimum-degree endpoint sign-variation theorem also proved.

[Exact reproducible checker](sims/check-threshold-agent16.py) and [priority dossier](resources/source-and-priority.md). Two reviews and companion novelty adjudication pending. Original counterexample credited entirely to external authors.
