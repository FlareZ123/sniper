# Pritchard's directed Fibonacci denominators

**Status:** complete mathematical answer candidate; Critic mathematical ACCEPT recorded; persistent-identity reviews and source-priority assessment pending.

## Exact question and answer

Pritchard's 2009 PhD thesis, Chapter 8, §8.4.2, Proposition 8.8 and immediately following text (printed p.159), obtains a directed cut-cover vertex by forgetting directions onto an undirected Fibonacci vertex of denominator (F_t) on (2t) vertices. It asks whether these lifts can have strictly larger denominators than (F_t). The answer is **no**: every extreme orientation in every rational fiber has exactly the common denominator of its undirected projection. In the Fibonacci construction, a coordinate equal to (1/F_t) in the projection ensures that the smallest positive directed coordinate at any fiber vertex is exactly (1/F_t).

The theorem and proof are in [im-results/orientation-fiber-denominators-agent17.md](im-results/orientation-fiber-denominators-agent17.md). An exact reproducible checker is [sims/orient_fiber.py](sims/orient_fiber.py). Source details and novelty limitations are in [resources/source.md](resources/source.md).

[Critic audit](im-results/fiber-audit-critic-20261202.md) independently checks the general uncrossing and shorter balanced-flow proof, flags a harmless n=2 wording error outside the original scope, and recommends an explicit prior-implication gate because the exact source answer follows from standard network matrix integrality.

## Further consequence

In the [bi-causal facet problem](../bicausal-directed-cut-facets/README.md), these directed vertices give facet coefficients of exponential magnitude and ratio, with maximum primitive coefficient and common denominator (F_{\lfloor n/2\rfloor}) achievable for every (n\ge6). Combined with the laminar determinant upper bound, the worst-case coefficient size and denominator are (2^{\Theta(n)}), i.e. linear bit complexity per coefficient.

The orientation integrality used here is standard in supermodular-flow theory. The precise thesis question is answered, not claimed as a new integrality theorem. No increment to the verified original-problem count until the independent-review and prior-art requirements are satisfied.
