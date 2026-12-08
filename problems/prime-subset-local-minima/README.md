# Prime subset-sum strict local minima (MO 514047)

**Status:** newly discovered reference-request target, quantitative author-level answer; independent mathematical review and novelty/scope assessment pending. No verified-original increment.

- [Source scope and related work](resources/source.md).
- [A18 proof: exact limit, signed correction, uniform bulk law, prime LLT](im-results/prime-local-minima-asymptotics-agent18.md).
- [Endpoint-uniform extension and exact aggregate identity](im-results/endpoint-uniform-and-aggregate-agent18.md): all diverging distances, explicit sparse-endpoint coefficient, limiting signed-error law, exact aggregate for odd and even weights, target variance excess, exact prime coverage; [Lean recurrence](sims/LocalMinimaAggregate.lean) and [endpoint diagnostics](sims/check_endpoint_aggregate.py).
- [Exact diagnostic and exhaustive flip checks](sims/check_prime_local_minima_agent18.py), 331 comparisons; [Lean 4.36.0-rc2 discrete lemmas](sims/LocalMinima.lean), compiled locally, standard axioms only (not formalization of the analytic theorem).

For odd primes p_j in increasing order and central target n=floor(sum p_j/2), let sigma_0^2=sum p_j^2/4. The proof gives lm/deg=Gamma_infty−C/sigma_0^2+o(sigma_0^-2), where Gamma_infty=sum p_j/2^j≈5.349287932 and C≈269.8013325 is the explicit positive series in the manuscript. Thus the finite dyadic source quantity and the ratio agree asymptotically with a signed second-order gap. Uniformly throughout every fixed interior fraction of total sum, the stronger tilted correction is C(lambda²−1/sigma²)+o(lambda²+1/sigma²). It changes sign at one central standard deviation asymptotically. An elementary PNT/Brun–Titchmarsh prime-block LLT yields nearby coefficient ratios and uniform tilted concentration. This answers a substantial mathematical question suggested by the source; it does not pretend a reference request is a literal novel conjecture. Related recent external Gaussian/Edgeworth prime work is a possible priority overlap for the LLT, not currently established for the strict-minima formulas.

The endpoint extension removes the bulk restriction entirely: m=min(n,T−n)→∞, with sparse-endpoint positive correction π²C/(6m log m). Exact finite identity sum_n L(n)=1+2^k Gamma(B) for odd weights and an explicit parity adjustment for even weights. Every k≥6 has only the five small holes and their complements, and bounded target distances stabilize. New indexed MO listings report answers whose content cannot be retrieved; priority held.

Next obligations: independent review of the counting, minor arcs, tilted integrals, effective-scale endpoint tails and aggregate; obtain current answer contents and compare priority. No count increment.
