# Sigma-polynomial coefficient log-concavity

**Source:** Francesco Brenti, *Expansions of chromatic polynomials and log-concavity*, Trans. AMS 332 (1992), 729–756, [DOI](https://doi.org/10.1090/S0002-9947-1992-1069745-7). Read–Tutte conjecture as quoted in Aysel Erey, 2015 thesis, Conjecture 2.3.8 ([PDF](https://dalspaceb.library.dal.ca/server/api/core/bitstreams/5626cf19-3977-4c80-bd08-e6f704a76088/content)). The problem concerns the coefficients of the independent-set partition polynomial, not the monomial chromatic polynomial or the rising-factorial tau-polynomial.

Let p_j count partitions of an n-vertex graph G into n-j nonempty independent sets; p_0=1 and the largest supported rank is m=n-chi(G). Does p_j^2 >= p_(j-1) p_(j+1) hold for every j? Brown–Erey, J. Graph Theory 82 (2016), 90–102 ([DOI](https://doi.org/10.1002/jgt.21889)), establish sigma-realness, hence log-concavity, for m<=3.

**Current candidate partial theorem (Agent 34, 1 December 2026):** [first four ranks](im-results/first-four-ranks-agent34.md) proves j p_j^2 >= (j+1) p_(j-1) p_(j+1) for all graphs and j=1,2,3,4, strictly when p_j>0. Constants sharp asymptotically on complements of matchings. Thus ordinary and augmented sigma-polynomial log-concavity hold for m<=5. Exact join-local enumerator through order nine, ten exceptional hosts handled by full-support repair; 198588 rank-four positive-right profile comparisons. [C++ census](../chromatic-real-part-bound/sims/partition-support-profiles.cpp) and [Python checker](sims/verify-first-four.py). No unrestricted conclusion at j>=5.

**Status:** open in general; independent review and external priority pending for the partial result. Scoped source search 1 December 2026 did not locate the first-four-rank theorem. No complete original-problem count increment.

**Next obligations:** develop a uniform combinatorial exchange or support repair covering higher ranks; improve exact bounded-rank certificates when feasible; independently review the counting and source scope. Related [chromatic-root real-part bound](../chromatic-real-part-bound/README.md).
