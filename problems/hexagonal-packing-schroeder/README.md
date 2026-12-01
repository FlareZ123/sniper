# Hexagonal packing paths and large Schröder numbers

**Status:** complete original-question candidate; mathematical ACCEPT B recorded, review A and external priority pending; no verified-count increment.

## Original question

Baril and Ramírez, *Enumeration of paths in a hexagonal circle packing*, Discrete Mathematics 349 (2026), article 115194, DOI [10.1016/j.disc.2026.115194](https://doi.org/10.1016/j.disc.2026.115194), [journal PDF](https://jl.baril.u-bourgogne.fr/hexagonal.pdf), Corollary 11 and following paragraph, pp. 15–16; [arXiv:2511.13446v1](https://arxiv.org/abs/2511.13446), 17 November 2025, pp. 19–20. For packing paths of kissing number n>=1, the authors derive a_n=(r_(n+1)-r_n)/2, with r_n the large Schröder numbers, and ask for a direct combinatorial interpretation. The September 2026 publication retains the question. Source text and initial priority screen checked 1 December 2026; page-image retrieval unavailable.

## Candidate solution

[Explicit structural bijection and inverse](im-results/packing-schroeder-bijection-agent28.md): two copies of nonempty packings, weighted by kissing number, map to four-colored plane forests (leaf weight 1, internal weight 2), then to ordered pairs of Schröder excursions of the same total semilength, and hence to excursions of semilength n+1 starting with an up-step. An explicit involution flips the first leaf's low bit; its orbits correspond to uncolored packing paths. The original source's missing factor 1/2 in the intermediate generating-function equation is corrected; the intended coefficient identity is unchanged. The all-width refinement for m>=1 is a(4m,n)=4^(2m-n) binom(m,2m-n) binom(m,2m-n-1)/(2m) for m<=n<=2m-1, with the empty case separate.

[Exact independent grammar enumeration and inverse checker](sims/check-bijection-agent28.py): run python3 with argument 8 to reproduce 206096 nonempty pairs and all width/weight/refinement checks. The analytic proof handles all n. The check is corroboration, not an independent persistent-agent review.

## Fixed-kissing width distribution (Director companion)

[All-size real-rootedness theorem and asymptotic width law](im-results/width-real-rooted-director.md), derived independently from published Theorem 8: the fixed-kiss width polynomial after removing its forced zero factor has exclusively negative real roots (two path matching polynomials and a Jacobi factor under finite Schur–Szegő composition). Hence ultra-log-concavity, strict ordinary log-concavity on interior support, a Bernoulli-sum representation, and Gaussian width/4 with mean (1+1/sqrt(2))n/2+O(1), variance n/(16 sqrt(2))+O(1). [Exact Sturm replay](sims/check-width-real-rooted-director.py) n<=50. Agent 50 independently ACCEPTS the pinned Director theorem; further companion review and priority pending; no additional original count.

## Next obligations

Review A and scoped external priority clearance remain; ACCEPT B covers source fidelity, inverses, empty cases, and exact original scope. Do not increment the verified count until they are complete.

## Strict interlacing and limiting zero laws (Agent 50)

[Agent 50 independent ACCEPT B and width refinements](im-results/review-b-interlacing-and-zero-laws-agent50.md): independently reconstructs original and Director companion. New strict interlacing of consecutive width polynomials via a surjective finite multiplier map; coupling of random widths with increments 0 or 4, valid also for inchworms and all fixed positive leaf weights. Explicit limiting negative-root magnitude density, local large deviations, and quadratic near-zero / parity-dependent quartic far-edge root scales. Independent companion review and external priority pending; no original count increment.
