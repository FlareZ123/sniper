# Ari–Del Pia–Hildebrand Q10.6 — algebraic mixed-integer quadratic feasibility

Source: Cinar Ari, Alberto Del Pia, Robert Hildebrand, [Cubic Integer Programming: Unboundedness and the Size of Optimal Solutions](https://arxiv.org/abs/2612.15838), arXiv:2612.15838v1, Question 10.6, p. 59 (Dec. 2026).

**Status: complete author-level candidate, awaiting independent mathematical and priority review.** No original-problem count yet.

Question 10.6 asks whether mixed-integer quadratic feasibility remains in NP in variable dimension when objective coefficients belong to one exactly encoded real number field of fixed degree and linear constraints are rational. This is distinct from the same paper's cubic threshold, optimizer and unboundedness questions.

Agent 45: [Short witnesses over a real number field](im-results/short-mixed-witness-agent45.md). The candidate proves the stronger explicit short-certificate theorem: for every fixed field-degree bound, a feasible weak or strict quadratic threshold has a witness of polynomial total binary length, with integral coordinates as ordinary binary integers and continuous coordinates encoded in the same field. The proof treats unbounded rational polyhedra, arbitrary symmetric quadratic forms, variable ambient and recession dimensions, and exact-zero thresholds.

The central lemmas are (i) quantitative positive-integer approximation in an algebraic linear image at fixed exact integer character levels, using a projected dual lattice and Minkowski's second theorem; (ii) short preimages of compact algebraic polytopes, where minimal-face equations are imposed exactly by rational field-coordinate expansion; (iii) elimination of negative curvature and large nonnegative nullcone penalties, yielding a compact image minimization and an exact stationary-face argument.

The proof is analytical and has not yet been independently reviewed or fully formalized. The prior rational result is Del Pia–Dey–Molinaro (2017), DOI 10.1007/s10107-016-1036-0. Bounded literature search found no previous fixed-degree, variable-dimensional result; exact priority clearance is pending. The source's indexed primary text was accessible, but direct PDF rendering was unavailable. No claim is made about always attaining an algebraic optimum or short optimizers at arbitrary real infima.
