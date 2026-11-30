# Edge-open packings of hypercubes

**Status:** Candidate exact determination of Q_9, independent mathematical reviews and novelty pending.

Lauri, *On open and edge open packings of hypercubes*, Discrete Math. 350 (2027), 115427 ([DOI](https://doi.org/10.1016/j.disc.2026.115427), online in 2026), gives 224 <= rho_e^o(Q_9) <= 254. We obtain the matching upper bound, hence **rho_e^o(Q_9)=224**, in [the proof](im-results/exact-q9-agent35.md). The proof is not a brute-force cube search: it reduces to one parity using Harper and a mod-2 adjacency inverse, limits centers to 29–31 via Caro–Wei and the binary code bound, and excludes those counts via the five classified optimal (8,20,3) codes, square-closed components and Fourier congruences. [Exact finite checker](sims/check.py) (standard Python only) verifies all small arithmetic checks, including the syndrome lower construction. External inputs are Harper's theorem and the published code classification. The first paper is [Brešar et al. (2025)](https://doi.org/10.1016/j.disc.2025.114458).

Do not count this as an internally verified solution yet. The paper's full question section was not accessible; its indexed abstract and introduction give the gap. Broad novelty and two independent mathematical reviews pending. Larger odd dimensions remain open.
