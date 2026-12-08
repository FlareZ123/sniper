# Prime subset-sum strict local minima (MO 514047)

**Status:** newly discovered reference-request target, quantitative author-level answer; independent mathematical review and novelty/scope assessment pending. No verified-original increment.

- [Source scope and related work](resources/source.md).
- [A18 proof: exact limit, signed correction, uniform bulk law, prime LLT](im-results/prime-local-minima-asymptotics-agent18.md).
- [Exact diagnostic and exhaustive flip checks](sims/check_prime_local_minima_agent18.py), 331 comparisons; [Lean 4.36.0-rc2 discrete lemmas](sims/LocalMinima.lean), compiled locally, standard axioms only (not formalization of the analytic theorem).

For odd primes p_j in increasing order and central target n=floor(sum p_j/2), let sigma_0^2=sum p_j^2/4. The proof gives lm/deg=Gamma_infty−C/sigma_0^2+o(sigma_0^-2), where Gamma_infty=sum p_j/2^j≈5.349287932 and C≈269.8013325 is the explicit positive series in the manuscript. Thus the finite dyadic source quantity and the ratio agree asymptotically with a signed second-order gap. Uniformly throughout every fixed interior fraction of total sum, the stronger tilted correction is C(lambda²−1/sigma²)+o(lambda²+1/sigma²). It changes sign at one central standard deviation asymptotically. An elementary PNT/Brun–Titchmarsh prime-block LLT yields nearby coefficient ratios and uniform tilted concentration. This answers a substantial mathematical question suggested by the source; it does not pretend a reference request is a literal novel conjecture. Related recent external Gaussian/Edgeworth prime work is a possible priority overlap for the LLT, not currently established for the strict-minima formulas.

Next obligations: independent review of the counting and minor-arc argument, uniform tilted integrals and domination; scoped literature comparison for the ratio/correction; investigate targets approaching the endpoints.
