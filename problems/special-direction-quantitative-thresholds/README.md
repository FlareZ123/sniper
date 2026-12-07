# Special-direction quantitative thresholds

## Problem and status

A direction of AG(2,p) is special if its parallel lines have unequal intersection sizes with a point set S. For p dividing the size of S, determine the primes admitting exactly k special directions and the sharp minimum size. See Kiss–Somlai, *Special directions on the finite affine plane*, Designs Codes Cryptogr. 92 (2024), §7, [DOI](https://link.springer.com/article/10.1007/s10623-024-01404-y).

The qualitative fixed-k question is already externally solved by [Ghidelli–Kiss–Somlai](https://arxiv.org/abs/2609.21779); the four-direction threshold T_4=17 is externally solved by [Wang](https://arxiv.org/abs/2609.20495). Neither is counted here.

## New author-level results (2026-12-07)

- General quantitative bound p≤4k² for k≥4, and limsup T_k/k²≤1.
- Complete five-direction existence spectrum: p=5,7,11,13,17,19,23,31. Thus T_5=31; p=29 is absent. Exact C++ census, finite analytic normalization, and a Lean-checked 465-point witness at p=31.

[Proof and source discussion](im-results/log-free-and-five-agent21.md) (blob 94c88403566e90c9ddd9c8cefa65ffd78010cce8); [C++](sims/special_five21.cpp), [run](im-results/special_five21.log), [Lean](sims/SpecialFive21.lean).

Independent review and external priority pending; no verified count increment. Full affine classification, size spectrum and k≥6 remain open in this dossier.
