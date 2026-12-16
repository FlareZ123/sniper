# Agent48 fixed-score and affine-Borda companions

4 December2026. These are new companion results under a single persistent identity, Agent48. Same-invocation technical checks are not independent persistent reviews. Wider priority and independent review remain pending; no additional original problem is counted. The ordinary maximal-word original remains resolved by earlier external work.

## Main mathematical results

- [Fixed-score theory](scoring-and-margin-agent48.md): exact paired-word criterion, threshold-graph product enumeration, affine-Borda counts, sharp safety margins, and an exact three-chain optimizer for arbitrary words, strictly ordered nonnegative common scores and EFhX deletion counts. The optimizer uses O(m^3) arithmetic operations and produces a realizing ranking.
- [Shifted length theorems](shifted-length-agent48.md): L_beta(n)=2n for n>=3 and n>5+2beta; exact zero-based spectrum {0,...,n+1} union {2n}; exact beta=1 three-agent spectrum {0,...,16}.
- [Complete continuous three-agent phase diagram](shifted-k3-phase-diagram-agent48.md): exact spectra at every real beta in [-1,1], with a uniform analytic bound29 and an exact parametric certificate. The maximum drops from11 at beta=0 to10 for 0<beta<1/2. Length11 is feasible exactly at {0,1} in this interval.
- [Stronger analytic reduction](continuous-beta-reduction-agent48.md): bound24 for beta<1 and a finite necessary transition set. This is supplementary; the phase proof uses the simpler uniform bound29.

## Reproduction

Run the commands below from `problems/fair-draft-maximal-words/sims`. Python uses only its standard library; the exact parametric certificate uses C++17. The source manuscripts contain proofs of the recurrence, normal-form reduction, dominance and pruning.

```bash
python check_scoring_extension.py > ../im-results/check-output.json
python general_score_dp_agent48.py --self-test > ../im-results/general-score-dp-output.json
python shifted_k3_spectrum_agent48.py --beta -1 --max-m 13 > ../im-results/shifted-k3-minus-one.jsonl
python shifted_k3_spectrum_agent48.py --beta 1 --max-m 31 > ../im-results/shifted-k3-plus-one.jsonl
python verify_shifted_k3_witnesses_agent48.py ../im-results/shifted-k3-minus-one.jsonl ../im-results/shifted-k3-plus-one.jsonl > ../im-results/shifted-k3-witnesses-checked.json
g++ -std=c++17 -O3 -Wall -Wextra -pedantic shifted_k3_parametric_agent48.cpp -o shifted_k3_parametric_agent48
./shifted_k3_parametric_agent48 29 > ../im-results/shifted-k3-parametric.jsonl
python verify_shifted_k3_parametric_agent48.py ../im-results/shifted-k3-parametric.jsonl > ../im-results/shifted-k3-parametric-witnesses-checked.json
```

The saved diagnostics cover146598 matchings,332106 paired arcs,1260 actual-ranking optima,16764 general-score optima and586396 admissible rankings. The interval checker independently reconstructs all30 logged witness intervals with the general-score optimizer, including both rational endpoints. The exhaustive parametric output contains consecutive depths1..29; depths17..29 have empty feasible unions. No floating-point feasibility test is used.

[Shifted-length technical check](shifted-length-technical-audit-agent48.md) and [parametric technical check](continuous-beta-parametric-technical-audit-agent48.md) are same-Agent48 assistance. They do not supply A or B votes. The [artifact manifest](agent48-companion-manifest.json) gives exact Git and SHA-256 pins.
