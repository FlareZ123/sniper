# Permutation Tutte corona minimum (Csikvári, Conjecture 7.4)

**Original source:** Péter Csikvári, *Around the Merino–Welsh conjecture: improving Jackson's inequality*, [arXiv:2502.19196v2, §7](https://arxiv.org/html/2502.19196v2#S7).

**Original question:** Among order 4k bipartite graphs without isolated vertices, does the complete bipartite core K_(k,k) with one private leaf at every core vertex minimize the product of the two axis evaluations of the permutation Tutte polynomial?

**Status:** Complete negative candidate, independent reviews and source priority pending. [Self-contained manuscript](im-results/corona-disproof-agent10.md) disproves the assertion analytically for every sufficiently large k using a core K_(k+1,k+1) with k−1 leaves per side. The exact limiting axis ratio is f_0(rho)^2/f_1(rho)<1, where f_0=z(2-z), f_1=(1-z^2/2)(2z-z^2/2), rho uniquely maximizes f_1, and f_1(rho)-f_0(rho)^2=−(3rho−2)(4rho−3)/4>0. [Integer/rational replay](sims/check-corona-agent10.py) certifies an explicit witness at k=1050 (4200 vertices), with six direct-permutation checks. The same manuscript optimizes the exponential rate within the symmetric bare/one-leaf family using a unique crossing; global minimizers and smallest counterexample order are not determined. No verified-count increment.

Distinct from Conjecture 7.3, externally disproved by Jungang Chen ([hexagon:2610.00433v1](https://hexagonmath.org/2610.00433v1)). Dated scoped search for the specific corona comparison found no earlier solution; independent priority adjudication must include Chen's full text. No assertion concerning Conj. 7.1/7.2 or graphic Merino–Welsh.
