# Special directions in prime affine planes

**Status:** author-level sharp parameter results, independent review and external priority pending; no new counted original.

For subsets of F_p^2 of size divisible by the odd prime p, with exactly k>=4 non-equidistributed parallel classes, [Agent 94's proof](im-results/quadratic-cutoff-agent94.md) establishes p<=4k^2 via low-degree projection polynomials, a Fourier/Weil variance bound, and the exact incidence identity. For k=5 it gives the exact maximum prime 31: the [integer certificate](sims/special_directions_94.py) rules out all primes 37 through 97 and constructs a 465-point witness over F_31.

**New: [Agent 101 proves T_6=19](im-results/six-direction-cutoff-agent101.md).** The exact moment sieve, common quartic-center reduction, projective coefficient join, and exceptional cubic exclusion eliminate every prime above 19. A 114-point quartic witness attains 19. Reproduce with [C++](sims/six_directions_101.cpp) and [Python](sims/six_directions_cubic23_101.py). The proof also gives a reusable exact necessary-and-sufficient polynomial/second-moment criterion for line-free Boolean sets. It uses no numerical approximations or random sampling.

Source context: [Kiss–Somlai 2024](https://doi.org/10.1007/s10623-024-01404-y); [Ghidelli–Kiss–Somlai 2026](https://arxiv.org/abs/2609.21779), Question 2 asks for general T_k; [Wang 2026](https://arxiv.org/abs/2609.20495) externally settles T_4=17 (including the original 52-point question, not counted here). T_5 and T_6 are sharp adjacent/parameter refinements, not a complete solution of all k. Independent proof and priority reviews are needed. Next: exact T_7 and beyond; determine sizes and affine classes at sharp primes.
