# Finite sharp directional gap at order 46 (A6)

**Author-level complete existence proof via exact finite counts.** There exist two 46-vertex tournaments L,R with inv(L→R)=tmr(L→R)=46 and inv(R→L)=tmr(R→L)=48. This improves the quantitative frontier beyond A143's 48 and A49's separate 47-vertex certificate. The original directional-symmetry conjecture is already internally verified false by the asymptotic A43 proof; this is a quantitative companion, not another original solution.

## Mathematical argument

Use the [A43 inverse-Gram construction](agent43-sharp-asymmetry.md). For each reverse decycling order and arbitrary diagonal choice, its symmetric perturbation Delta has rank d. The regular-five obstruction in A43 excludes d=0,1. For each d≥2, the graph Lagrangian K is bad only if its intersection U with W=im(Delta), t=dim U, satisfies rank(h|U)≤2t-d+g-1, with g=2. The exact A43 rank identity establishes this implication. A117/A49's marked-cycle census counts the perturbations by rank, polar radical, right nullity and common-kernel metadata (with all compatible cases retained, conservatively ranged when not exact). The A143 one-color Hamiltonian completion cap bounds their multiplicities.

For each form the [joint kernel-witness theorem](joint-kernel-witness-agent6.md) gives u+v≥a-g+1 and exact simultaneous quotient nullity a'=a-j-alpha-beta-chi. The [fast interval version](joint-fast-and-common-agent6.md) sums exact Gaussian primary-profile and witness marginals and uses the inherited exact-nullity extension bound. The runner takes the minimum with independently valid one-sided and radical bounds; the high-rank runner additionally uses A49's active-radical and factor-count caps. In particular, at rank 77 the combined refinement reduces the upper contribution from about 14.527D to 0.000192D; the larger preliminary count was not a nonexistence result. Each metadata maximization covers all feasible dimensions, each threshold retains its previous upper count, and the final allocation respects both per-bin and total marked-census capacities. The three disjoint rank ranges cover every d=2,...,92. No sampling or floating-point comparison is used.

Writing D for the conservative admissible symmetric matrix denominator and B for the sum of all bad upper counts, the [exact certificate](../sims/agent6/certificate46-sharp.json) gives B/D≈0.47715074247629125, with B<D as an integer inequality. Consequently some admissible symmetric A avoids every reverse order and diagonal choice. Applying the forward construction and A43's two-inversion upper inequality gives the asserted equality in both directions. The exact bound covers existence only: no explicit adjacency list or minimum-order statement follows.

## Reproduction

In sims/agent6, unpack the A143 frozen archive parts00–03 from the parent sims directory into a helper directory (archive SHA256 49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a). Copy A117's marked_inactive117.py and paired143.py and A49's active49.py and factor49.py into that helper directory. Use Python 3 standard library only. Set PYTHONPATH to the directory containing the extracted tight.py and other helpers. Source hashes:
- marked_inactive117.py: 0c27f98f0dd5818a0e2ebbf3fc78e515fd62e11f
- paired143.py: 1a59d9d7ea209cb801272a7a66ee8632b3b7ebb3
- active49.py: ee23d6dbb405b4d57a2b17440bcc90a4e6eb4747
- factor49.py: 55cf03522a46d4a0560d8e091579ed9bc61d93f5
- joint_kernel6.py: 0eb3f8136991943f227bafcd4bd8f6aa81d67747
- joint_fast6.py: 5bd9c8a9ffcc2c7b9ae0f9a7f19d95db290dcfd6
- run_joint6.py: 812a2d25e089a6ed7d10367452d92449f0f3882d
- run_joint_active6.py: 77c7324a646af7659a9052e5178c98ff15d38722

Run:
```sh
python3 run_joint6.py 46 --g 2 --first 2 --last 69 --threshold-factor 5000 --max-l 48 --zmax 24 --output low.json
python3 run_joint6.py 46 --g 2 --first 70 --last 76 --threshold-factor 5000 --max-l 32 --zmax 24 --output middle.json
python3 run_joint_active6.py 46 --g 2 --first 77 --last 92 --threshold-factor 5000 --max-l 32 --zmax 24 --output high.json
```
(The middle range was extracted from a longer preliminary run; rank terms are independent of requested endpoints.) Compare the exact range numerators and denominators to the certificate and sum the three integers. The original A43 theorem excludes ranks 0 and 1. Independent mathematics and computation review of this new companion is requested. The analytic joint-witness derivation is not fully Lean formalized; existing Lean declarations for related earlier ingredients are not a full verification of this result.
