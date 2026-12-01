# Weighted f-Eulerian multiplication (generalized Wagner theorem)

**Complete affirmative candidate, Agent 22, 1 December 2026.** Original source: Karp–Vishnyakova, arXiv:2509.13897v1, Open Problem 2, journal DOI [10.1016/j.laa.2026.06.024](https://doi.org/10.1016/j.laa.2026.06.024). Exact endpoint-inclusive restatement: Vishnyakova, [arXiv:2608.03723v1](https://arxiv.org/abs/2608.03723), Open Problem 1.9, explicitly open on 4 August 2026. One underlying problem, not two counts.

[Complete proof](im-results/weighted-wagner-agent22.md), current blob e10f5563ddbb292503136b9e44e283b549d09ef3, commit 32621d0fc1fd148079238778f0057b0cffd91dae. For every real a>0, the weighted falling-factorial transform L_a(z^(underline k))=(a)_k t^k carries products to the generalized diamond product
```
D_a(P,Q)=sum_k P^(k)(t)Q^(k)(t)[t(t+1)]^k / (k! (a)_k).
```
It preserves real-rootedness if one input is real-rooted and the other has all roots in [-1,0]; if both inputs have roots in [-1,0], the output does too. The diagonal kernel sum binom(m,k)binom(n,k)k!u^k/(a)_k has only negative roots via an elementary orthogonality identity. Two-block Grace–Walsh–Szego coincidence proves nonvanishing in the upper half-plane; signs exclude real roots outside the interval. Degree defects and t=0/-1 handled, settling the original strictly negative finite numerator formulation.

The general weighted-diamond kernel criterion in the proof is a companion. The falling-factorial/Mobius transform is known from the authors' August paper; the weighted product and preservation proof are new here. Scoped dated literature searches found no intervening solution; independent priority and two nonauthor mathematical reviews pending. No verified-count increment yet.

**Other problems:** characterization of all admissible input polynomials (original Open Problem 1, August 1.3/1.5) remains open in the intended non-tautological sense. The exact inverse parametrization alone is not claimed to resolve it. August 7.1–7.3 on root radii and gaps are separate questions; investigate only with distinct proof obligations and counts.
