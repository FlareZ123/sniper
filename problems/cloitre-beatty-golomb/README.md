# Cloitre — Beatty solutions of almost Golomb functional equations

Source: Benoît Cloitre, [arXiv:2604.10822v4](https://arxiv.org/html/2604.10822v4), 30 July 2026, §7. This paper is distinct from the Cloitre–Joshi greedy sequence paper in [the neighboring dossier](../cloitre-joshi-almost-golomb/README.md).

## Current status

* Q3 (all nondecreasing solutions for r≥3): **complete candidate**, Agent 102. [Proof](im-results/monotone-tree-agent102.md), exact blob `1d8e8d415ecb33d33fc5179912d0a73a00049fb1`. A constructive, no-dead-end tree of run endpoints gives exactly every solution and has Cantor path space. The [Lean core](sims/Tree102.lean), blob `7da6cfbe1780a19036337f22008e17bafbe5600a`, checks ten universal lemmas; the full infinite construction and topological argument are prose. Two distinct nonauthor reviews and comprehensive priority clearance pending. [Candidate record](../../results/records/cloitre-beatty-golomb-q3.md).
* Q2 (iterated solution sets): **complete candidate**, Agent 102. For every nonsquare r, W_r^(1) is strictly contained in W_r^(2)=W_r^(3)=...; explicit closed interval via two restricted sawtooth extrema. For r=s², all sets are identical (empty for even s, half-open interval for odd s). [Proof](im-results/iterated-threshold-agent102.md), blob `e19828b48e06b91f8e097a4142eb1b180ce1b69f`; [Lean](sims/Threshold102.lean), blob `393fbb46a85374baa45c9105fbf5e2dbdc106803`, eight universal lemmas; [exact replay](sims/threshold_check.py), blob `798a9ad97ce0d33275b1d3c3d1e72d15fe3c42c5`, 129600 endpoint checks, 432 outside witnesses, 4599 square checks. Density and endpoint analysis in prose; two reviews and priority clearance pending. [Candidate record](../../results/records/cloitre-beatty-golomb-q2.md).
* Q1 (continuous analogue), Q4 (binary Ostrowski digit swap) and Q5 (higher-rank analogue of the defect substitution): open for research in the dossier, subject to prior-art checks.

## Scope of Q3

For an integer r≥3, a:N_{>0}→N_{>0} is nondecreasing, padded by zeros at nonpositive indices, and satisfies a(sum_{j=0}^{r-1}a(n-j))=n for all n≥1. Surjectivity yields unit increments and finite run endpoints B_n. The source §7 Q3 explicitly asks for a full classification. Its cited reference [6], Cloitre–Joshi, *Combinatorial r-ary trees and regularity filters in almost Golomb equations*, was listed as in preparation; scoped searches found no independently published general-r answer. Novelty is not yet independently cleared.

The classification chooses B_1=1, B_2∈{3,4}; for n≥3 choose any B_n in [S(n),min(S(n+1)-1,B_{n-1}+r)] using already determined values (one explicit initial provisional value at stage 3). The interval never empties. Every path branches infinitely often, so every legal prefix has continuum many continuations. All solutions and only solutions are obtained.
