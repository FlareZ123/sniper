# Replaying the exact Croft orientation certificate

## Result and scope

`orientation34_interval_input.json` supplies the exact rational endpoint proposals independently verified for Theorem 8.1 in `orientation-one-switch-agent34.md`. `orientation34_interval_summary.json` records the resulting deterministic summary, per-K denominator bounds, and the two direct comparison enclosures. Subject to the exact radius comparison and the analytic one-switch/continued-fraction lemmas proved in that note, persistence holds for every hard-regime class with odd `5 <= K <= 501` and

```
0 < h < j < 1039499203593202178106386070185283997417594.
```

The summary gives a larger denominator bound for each of the 249 values of K. These domains cover both admissible inverse residues, and thus their entire infinite progressions in m. Together with the already settled regimes, they also prove persistence for every outer side count `3 <= n <= 1004` and every coprime residue: hard-regime `K >= 503` would force `n >= 2K-1 >= 1005`, while all smaller admissible odd K are certified and `j < n/4 < J`. They do not cover every K or every j. No end-to-end Lean claim is made.

The root-isolation, continued-fraction extraction, inverse-residue enumeration, and final exclusions are exact. The verifier uses Python's standard library only. Its initial K<=501 run took 1.0833 seconds; 24,400 of 24,402 residue cases were excluded by the necessary-gap inequality, and the two remaining cases had rigorously negative initial comparison values.

## Replay

Run the following command from a directory containing the verifier and the minimal input file. Do not use Python's `-O` flag; the verifier rejects that mode because it requires assertions. The input contains only precision and 249 pairs of proposed rational root endpoints; none of those proposals is trusted without the verifier's independent strict sign check.

```bash
python orientation34_interval.py \
  --input orientation34_interval_input.json \
  --output orientation34_interval_regenerated_K501.json
```

Expected summary:

```text
status: PASS_EXACT_BOUNDED_CERTIFICATE
precision: 220
checked_convergents_per_K: 100
checked_lower_convergent_residue_cases: 24402
excluded_by_exact_cf_inequality: 24400
excluded_by_exact_negative_initial_comparison: 2
uniform_certified_j_strict_upper_bound:
1039499203593202178106386070185283997417594
reconstructed_case_transcript_sha256:
fb03cefc16bcf6e9d1e49e85fff916a4793a05cd4c9819c2b0ed5f2f7c22b809
```

The regenerated full output contains the reconstructed endpoint evaluations, common CF prefixes, first omitted convergent denominators, and both direct comparison enclosures. It may be used again as the replay input. The compact supplied summary retains the deterministic aggregate results and per-K bounds; the approximately 579 KB full output is regenerated rather than needed as a distributed input. Runtime is the only nondeterministic full-output field.

## What is trusted

The mathematical inputs are the exact geometric comparison formula, the strict increase of `g(t)`, the positive derivative bound `phi_K' > 1/4`, the increase bound `0 < g(t)-g(0) < Kt^2/3`, and Legendre's continued-fraction theorem. These are paper arguments, with the shared comparison results explicitly credited to concurrent Agent19 and Agent80 work. The certificate is not a substitute for checking those arguments.

The arithmetic implementation uses exact Python integers and `fractions.Fraction`. Every division or scaled product rounds outwards. Pi is enclosed independently by Machin's identity and alternating arctangent series. All trigonometric evaluations use finite Taylor recurrences with a checked factorial remainder bound. Root brackets are accepted only after strict opposite signs are certified. The roots' common continued-fraction prefixes are then extracted using exact rational arithmetic.

`orientation34_make_seeds.py` originally proposed brackets with mpmath; it is unnecessary for replay and its floating-point output is not trusted. Neither precomputed decimal pi digits nor a third-party interval package are used in the verifier.

## Why these are all candidates in the domain

The analytic argument proves that any persistence failure, including a possible initial tie, requires `h/j` to be a lower regular continued-fraction convergent of the unique critical root `rho_K`. The verifier checks every such convergent with zero-based index below 100. Its interval endpoints share 101 partial quotients, so the first omitted convergent denominator `q_100(K)` is known exactly. All subsequent convergents have larger denominators. Thus all reduced `h/j` with `j < q_100(K)` are covered by the reduction and checks; the immense domain is not a brute-force scan through every denominator.

For each retained `h/j`, the verifier derives `n=Kj-h`, reconstructs both modular-inverse residues, and checks their full Bezout identities and admissibility. It then uses a lower endpoint for the critical-root approximation error and an upper endpoint for pi in the necessary inequality. If that strict necessary inequality cannot hold, the whole residue progression is excluded. Only `(K,h,j,n,m)=(5,1,2,9,4)` and `(5,1,2,9,5)` need direct trigonometric interval evaluation, which proves that both start with `g<0`.

## Other accompanying evidence

`orientation34_exact.py` checks the manuscript's rational-function and polynomial identities, including the four Mann-exception tuples and cyclotomic remainder. It is separate from this interval certificate. `orientation34_cf_search.py` and its JSON file are earlier floating-point diagnostics; they are not needed to reproduce the exact result.
