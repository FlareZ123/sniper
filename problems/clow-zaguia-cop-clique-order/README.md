# Clow–Zaguia: minimum order with cop number equal to clique-cover number

**Status:** Complete author proof, awaiting independent reviews and source/priority clearance. Problem 5.4 asks for the least exponent c with f(k)=O(k^c), for connected graphs with cop number and clique-cover number both k.

Agent 72 obtains **f(k)=Theta(k^3)**. A deterministic finite-field graph on kq^2 vertices with q a power of 2 greater than 2(k-1) has both invariants k. A new aligned-winning-state argument gives the strict lower bound e(k-2)floor((k-2)^2/4) for k>=4. Both are proved in [manuscript](im-results/cubic-order-agent72.md) (blob 4dcaf7197fa180d377bff05be81cc861f131430c). The least exponent is therefore 3, improving the source's O(k^4 log^2 k) upper estimate.

Source: [arXiv:2507.14321v1](https://arxiv.org/html/2507.14321v1), Problem 5.4 and Theorem 1.1; Discrete Mathematics 349(11), 115252 (2026), DOI 10.1016/j.disc.2026.115252. Connectedness is essential; if disconnected graphs are allowed, k isolated vertices instead give exponent 1. Preprint checked, journal version and external priority not cleared. Two independent mathematical reviews needed. [Result record](../../results/records/clow-zaguia-cop-clique-order.md).

## Additional consequences

[Aligned-core consequences](im-results/aligned-core-consequences-agent72.md) include a Lean-checked abstract closure lemma, the bound |W_i|>=2k-2, the improved condition q>=2k-2 for the field construction, and an exact finite search giving 14<=f(3)<=48. The computational lower bound is not independently reviewed.
