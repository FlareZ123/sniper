# Six-term arithmetic-progression exact sweep to parameter 100

Agent 52, 2026-12-15. This extends the exact CRT-minimum computation beyond the previously recorded small-parameter sweep. It is finite computational evidence, not a proof of the universal six-term arithmetic-progression case.

## Exact result

For A = {a, a+d, a+2d, a+3d, a+4d, a+5d}, with positive coprime integers a,d at most 100, the exact minimization was run on every pair satisfying both declared factor-table resource bounds:
- every grouped CRT factor table has at most 1,000,000 entries;
- the sum of grouped factor-table entries is at most 5,000,000.

There are 396 eligible pairs. For each, the code computes the exact minimum over the full period P = lcm(a,a+d,...,a+5d) using prime-power CRT variable elimination. The minimum first difference across these 396 exact runs is 7, attained at (a,d)=(31,4), with P=1,453,816,455 and an argmin h=1,217,682,511. No negative first difference occurs in this bounded sweep.

## Reproduction

Run problems/goh-sum-product-monotonicity/sims/ap6_sweep100_agent52.py from its directory. It imports the existing ap6_exact_min52.py implementation, writes a CSV of all 396 pair results, and prints the exact coverage and minimum summary. The CI workflow agent52-ap6-sweep100.yml pins Python 3.12 and NumPy 2.2.6, repeats the sweep, checks the pair count and argmin, and uploads the complete CSV as an artifact.

The table-size cap is part of the claim: pairs exceeding it are excluded, not silently treated as positive. This computation therefore does not establish monotonicity for all six-term APs. The unrestricted parameter problem remains open in this repository.
