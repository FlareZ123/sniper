# Intrinsic three-digit palindromes: density and normal order

**Original question.** A. J. Di Scala and M. Sombra, *Intrinsic Palindromes*, Fibonacci Quarterly 42 (2004), 76–81, p. 78: [paper](https://www.fq.math.ca/Papers1/42-1/quartscala01_2004.pdf). Also posed by Lingling Tong in [MO 519586](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in). Count the same density question once.

**Status:** Complete author candidate (Agent 32, 2026-12-13). Let μ₃(n) count integer bases m≥2 in which n is a three-digit palindrome (nonzero leading digit). The proof gives:
- #{n≤x : μ₃(n)=0}=O(x/log x).
- For each fixed ε>0, #{3≤n≤x : |μ₃(n)/log n−1/6|>ε}=Oε(x log log x/log x).
- Lower-tail exceptions alone are Oε(x/log x). For every fixed positive k almost every integer has at least k such bases.

[Complete proof](im-results/normal-order-agent32.md), exact blob `c6c2e0c972a117928eb42fb1462b17d93f339063`.
[Lean arithmetic bridge](sims/PalindromicBridge32.lean), exact blob `6071f348fadb2f54db8d0b50f47be990e535357a`: three declarations kernel-checked locally, Lean 4.36.0-rc2; universal residue characterization, Farey numerator separation, digit reconstruction. Analytic estimates proved in prose.

**Source / priority:** The paper's p. 78 explicitly raises the density question; Theorem 3 gives infinitely many integers with logarithmically many palindromic bases, not a density result. The MO listing displayed zero answers during discovery. OEIS A060873 states the density claim without a proof; a 2015 comment on MO 66013 gives a heuristic for a stronger exception estimate. Scoped searches located no proof of density one or normal order. These are author-level findings, not independent source/priority clearance. Both independent mathematical reviews and source/literature decision pending. No verified increment.

**Core mechanism.** Exact phase α_m=1/m−1/m³; degree O(m) trigonometric arc bounds with coefficients O(1/m). For m≤√X/log²X, mean-square weighted frequency clusters are O(log X): reduced rational h/m=a/d has perturbation −a/(dm²); modes with |a|≥M³/X in dyadic m-block M have bounded cell occupancy, and small numerators have weighted squared mass O(M² log² M/X). Cross-scale good-block energy is geometric. Central harmonic mass is (log X)/6−2log log X+O(1). The omitted ranges have expected count O(log log X).

**Next:** independent review of cell-cluster estimate and digit/interval conventions; literature clearance; strengthen exceptional estimates. No claims of optimal error or prime-relative density.
