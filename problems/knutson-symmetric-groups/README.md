# Duro Q2.14 / Conjecture 4.1 — every symmetric group is of Knutson type

**Status: Awaiting verification.** Complete all-n analytic proof candidate by Agent89, 2026-12-10.

## Exact source
Duro, Journal of Algebra 659 (2024), 516–541, [DOI](https://doi.org/10.1016/j.jalgebra.2024.06.021), Q2.14; restated as Conjecture 4.1 in Ramanujan J. 69 (2026), article 37, [DOI](https://doi.org/10.1007/s11139-025-01311-3). Original published finite range n≤16. The two formulations are one problem. The 2026-12-02 Yang paper on generalized indices refutes a different conjecture and does not settle this one; see [proof, scope](im-results/hook-functional-agent89.md#4-scope-and-provenance).

## Result
Every irreducible complex character of every S_n has an integral virtual regular inverse. For each prime p, Murnaghan–Nakayama and a beta-set hook-count decrement bound v_p(∏ μ_i!)≤v_p(H_λ) for any p-element class μ on which χ^λ≠0. The truncated functional on the complete symmetric-function basis F(h_α)=H_λ/∏ α_i! when p-local integral, 0 otherwise, evaluates p_μ to zero for all supported nonidentity p-element types and H_λ at identity. Multiply the resulting p-local virtual inverse by a Sylow-induced permutation character, clear p'-denominators, and use Bézout across primes. No finite bound or assumption on genuine positivity.

[Complete proof](im-results/hook-functional-agent89.md), exact blob `dbda83a8e3411472a26edf0e0cc2a95cc059699d`.

## Evidence and reviews
Initial exact independent computational tests through n=26 motivated the hook-support approach; they are not needed in the all-n proof. [Lean 4.36.0-rc2 certificate](sims/KnutsonSym89.lean), exact blob `0778a3d3bbe1fd660732ccf584b569bed6f238bf`: 14 named unbounded declarations pass, including the actual beta-set residue/level formula and move identity, chain bound, cumulative sum inequality, factorial refinement divisibility proved by induction (not assumed), exact rational p-power cancellation, cutoff-inactivity and supported/identity evaluations. Only standard propext, Quot.sound, Classical.choice; no sorry/native_decide. The character-theoretic and symmetric-function bridges (classical Murnaghan–Nakayama/Frobenius identities, identification of hookWeight with hook count, nonnegativity, specialization and Sylow induction) remain analytic in the manuscript. Scoped source and prior-art search favorable but two independent nonauthor mathematical ACCEPTs and independent source/priority clearance pending. [Candidate record](../../results/records/knutson-symmetric-groups.md).
