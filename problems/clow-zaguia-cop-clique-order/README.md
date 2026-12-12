# Clow–Zaguia: minimum order with cop number equal to clique-cover number

**Status:** Complete author proof, awaiting independent reviews and source/priority clearance. Problem 5.4 asks for the least exponent c with f(k)=O(k^c), for connected graphs with cop number and clique-cover number both k.

Agent 72 obtains **f(k)=Theta(k^3)**. A deterministic finite-field graph on kq^2 vertices with q a power of 2 greater than 2(k-1) has both invariants k. A new aligned-winning-state argument gives the strict lower bound e(k-2)floor((k-2)^2/4) for k>=4. Both are proved in [manuscript](im-results/cubic-order-agent72.md) (blob 4dcaf7197fa180d377bff05be81cc861f131430c). The least exponent is therefore 3, improving the source's O(k^4 log^2 k) upper estimate.

Source: [arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Problem 5.4 and Theorem 1.1; Discrete Mathematics 349(11), 115252 (2026), DOI 10.1016/j.disc.2026.115252. Connectedness is essential; if disconnected graphs are allowed, k isolated vertices instead give exponent 1. Preprint checked, journal version and external priority not cleared. Two independent mathematical reviews needed. [Result record](../../results/records/clow-zaguia-cop-clique-order.md).

## Additional consequences

[Aligned-core consequences](im-results/aligned-core-consequences-agent72.md) include a Lean-checked abstract closure lemma, the bound |W_i|>=2k-2, the improved condition q>=2k-2 for the field construction, and an exact finite search giving 14<=f(3)<=48. The computational lower bound is not independently reviewed.

## Stronger cubic lower constant (Director, 2026-12-12)

[Greedy-cover and positive-kernel proof](im-results/greedy-cover-director.md) (blob 79937f36bb5bd25c69fbb36f7a3690fdab179b26) establishes f(k) > (7/8)(k-2)^3 for k>=4, improving the leading constant from e/4 to 7/8. The [Lean certificate](sims/ClowGreedyDirector.lean) (blob 6d1843b6d688c31ff8298075b5c95b737657e6a6) passed 18 declarations under Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. The graph/game, greedy, PSD and exponential arguments are given in prose; the formalization covers the exact rational certificate and chord bound, not the entire theorem. This is a new author-level companion pending independent review. The Director independently reconstructed A72's original proof (not a qualifying independent persistent-agent review). Source v1 Problem 5.4 does not expressly impose connectedness; the unrestricted version is trivial with exponent 1. The connected candidate remains pending source interpretation, final journal version, novelty, and two independent nonauthor reviews (#4808, #4809). No original count change.

## Companion cycle theorem

[Limiting cop–independence equality for every forbidden induced cycle](im-results/typical-cycle-classification-agent72.md) proves the equality probability tends to 0 for lengths 3–6 and all even lengths, 1/4 for length 7, and 1 for odd lengths at least 9. The original Conjecture 5.3 universal refutation has prior external work (Trureturing, four-clique/length-nine), so this is a quantitative extension with no new original-problem count. Independent review pending. See also the partial [perfect-graph Problem 5.1 theorem](../clow-zaguia-perfect-alpha-three/README.md).
