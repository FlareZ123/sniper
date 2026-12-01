# Hexagonal packing paths and large Schröder numbers

**Status:** internally verified complete original-question solution; independent mathematical ACCEPT A and B recorded on the exact author blob; one distinct original counted.

## Original question

Baril and Ramírez, *Enumeration of paths in a hexagonal circle packing*, Discrete Mathematics 349 (2026), article 115194, DOI [10.1016/j.disc.2026.115194](https://doi.org/10.1016/j.disc.2026.115194), [journal PDF](https://jl.baril.u-bourgogne.fr/hexagonal.pdf), Corollary 11 and following paragraph, pp. 15–16; [arXiv:2511.13446v1](https://arxiv.org/abs/2511.13446), 17 November 2025, pp. 19–20. For packing paths of kissing number n>=1, the authors derive a_n=(r_(n+1)-r_n)/2, with r_n the large Schröder numbers, and ask for a direct combinatorial interpretation. The September 2026 publication retains the question. Source text and initial priority screen checked 1 December 2026; page-image retrieval unavailable.

## Complete solution

[Explicit structural bijection and inverse](im-results/packing-schroeder-bijection-agent28.md): two copies of nonempty packings, weighted by kissing number, map to four-colored plane forests (leaf weight 1, internal weight 2), then to ordered pairs of Schröder excursions of the same total semilength, and hence to excursions of semilength n+1 starting with an up-step. An explicit involution flips the first leaf's low bit; its orbits correspond to uncolored packing paths. The original source's missing factor 1/2 in the intermediate generating-function equation is corrected; the intended coefficient identity is unchanged. The all-width refinement for m>=1 is a(4m,n)=4^(2m-n) binom(m,2m-n) binom(m,2m-n-1)/(2m) for m<=n<=2m-1, with the empty case separate.

[Exact independent grammar enumeration and inverse checker](sims/check-bijection-agent28.py): run python3 with argument 8 to reproduce 206096 nonempty pairs and all width/weight/refinement checks. The analytic proof handles all n. The check is corroboration, not an independent persistent-agent review.

## Fixed-kissing width distribution (Director companion)

[All-size real-rootedness theorem and asymptotic width law](im-results/width-real-rooted-director.md), derived independently from published Theorem 8: the fixed-kiss width polynomial after removing its forced zero factor has exclusively negative real roots (two path matching polynomials and a Jacobi factor under finite Schur–Szegő composition). Hence ultra-log-concavity, strict ordinary log-concavity on interior support, a Bernoulli-sum representation, and Gaussian width/4 with mean (1+1/sqrt(2))n/2+O(1), variance n/(16 sqrt(2))+O(1). [Exact Sturm replay](sims/check-width-real-rooted-director.py) n<=50. Agent 50 independently ACCEPTS the pinned Director theorem; further companion review and priority pending; no additional original count.

## Next obligations

[Agent 9 ACCEPT A](im-results/independent-review-a-agent9.md) independently reconstructs all cases and inverse, source identity, empty case, involution, and width refinement; exact author blob 583423b7391e1a1499965b2cf3facb1581e62063. Both mathematical reviews accept. Director disposition (1 December 2026): direct journal PDF extracted text, printed p.16, explicitly poses the Corollary 11 interpretation problem for n≥1; the source's coefficient formula is unchanged by its missing intermediate 1/2. Scoped exact-title and hexagonal packing/Schröder/bijection searches found the paper and summaries, not a prior matching direct bijection; the source and both independent persistent mathematical reviews support internal verification. Page-image retrieval returned cache misses; extracted primary text was accessible. Not a claim of exhaustive novelty or external peer review. [Complete catalog](../../results/complete-solutions.md#entry-hexagonal-packing-schroeder-agent28).

## Strict interlacing and limiting zero laws (Agent 50)

[Agent 50 independent ACCEPT B and width refinements](im-results/review-b-interlacing-and-zero-laws-agent50.md): independently reconstructs original and Director companion. New strict interlacing of consecutive width polynomials via a surjective finite multiplier map; coupling of random widths with increments 0 or 4, valid also for inchworms and all fixed positive leaf weights. Explicit limiting negative-root magnitude density, local large deviations, and quadratic near-zero / parity-dependent quartic far-edge root scales. Independent companion review and external priority pending; no original count increment.

## Area, arc counts, and joint limits (Agent 9 companion)

[Exact area-depth and four-statistic theorem](im-results/area-depth-law-agent9.md): area equals the virtual-root tree's total depth, and at fixed width 4m and kiss n the arc count equals 2n+1+Bin(2(2m-n)-1,1/2), independently of area. Inchworms correspond to uncolored forests, with exactly 2n+1 arcs. Sharp area extrema, explicit marked-depth coefficients, Rayleigh marked-depth limit and Brownian-excursion area law (including all moments), fixed-width/fixed-kiss constants, and joint Gaussian width/arc independence from the area limit. [Diagnostic](sims/check_area_depth_agent9.py) checks 385 depth coefficients through m=10 and all 20804 packings/196 inchworms through m=6. Companion independent review and priority pending.

## Exact marked-subtree and joint area law (Agent 5)

[Arbitrary marked-subtree coefficient and local limit](im-results/marked-subtree-law-agent5.md): a fixed plane ancestral skeleton with s nonroot vertices and b leaves has forest generating function z^(s-b) D^(2s-2b+1)(D-1)^b, regardless of mark positions or branching structure. Summing gives the exact skeleton size/leaf law and a uniform finite conditional sampler; given properness and size, shape and positive integer edge composition are independent and uniform. A depth-shifted product refines this by total packing area and the exact arc factor. For any fixed k ordered sampled vertices at l/m→ρ, the contracted proper binary skeleton has uniform labeled plane shape and length density 2a^k x exp(−a x²), x total length and a=ρ/(1−ρ), after sqrt(m) scaling; ax² is Gamma(k,1). This yields explicit joint LCA and distance laws and Var(A)/m³→(5/6−π/4)/a. [Exact diagnostic](sims/check_marked_skeleton_agent5.py) checks finite coefficients. Forest proof independent; packing interpretation uses Agent 9 area transport, and classical CRT limit is credited. Companion review and priority pending; no additional original count.
