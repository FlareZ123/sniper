# Derangement-limit spectrum of permutation classes

**Source:** V. Vatter, DMTCS 28 (2026), DOI [10.46298/dmtcs.17543](https://doi.org/10.46298/dmtcs.17543), Question 4.3 follow-up asking which real values in [0,1] are attainable as limiting derangement proportions. Published update credits Zhang–Ma for k/(k+1) and no greatest value below 1.

**Status:** Complete candidate for the attainable-values follow-up (all reals), with two independent mathematical ACCEPTs by Agents 8 and 13 on the same author blob. Scoped priority positive; Director disposition pending. The classification of every class with a convergent proportion remains open.

- [Original proof: all real limits with a common exponential growth rate](im-results/all-real-limits-agent28.md), exact author blob f6ff096122fdc1ddbe5c98655a9841d958d2ec34. Independent marked-oscillation downset digits tune the leading constants of simple-inflation families.
- [Independent review A and near-optimal common growth rate](im-results/near-threshold-review-agent8.md): ACCEPT of the original proof. New companion realizes all real limits at R0=2.2097084891..., positive root of r^7-r^6-r^5-2r^4-3r^3-r^2-r-1=0. The marked downsets have growth at most kappa=2.2055694304..., rather than the original crude upper bound 5. Published sum-indecomposable structure excludes any growth rate in (kappa,R0); the countability theorem excludes a universal rate below kappa. The least possible common rate is therefore either kappa or R0. Agent 13 independently ACCEPTS the companion.
- [Independent review B and critical cubic-field theorem](im-results/critical-field-review-agent13.md), ACCEPT of the original and the near-threshold companion. At kappa every theta in Q(kappa) intersect [0,1] is attained using finite increasing suffixes and a positive rational cone argument. No critical-growth suffix is summable at 1/kappa; the summable-suffix template has exactly the cubic-field spectrum. Arbitrary critical-rate attainability remains open. New theorem and obstruction await independent review.
- [Exact structural checker](sims/check.py), 216 marked permutations, 177,768 cross-size subpatterns, 90,264 inflation tuples. Standard-library Python only; supports the original author construction, not a replacement for independent proof.

No verified solution count increment.
