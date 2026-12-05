# Triplicate APN differential-set count

**Complete negative candidate; independent A/B and scoped priority pending.** Budaghyan–Ivkovic–Kaleyski, *Triplicate functions*, [DOI 10.1007/s12095-022-00587-2](https://doi.org/10.1007/s12095-022-00587-2), published 2022, Section 4.2 after Theorem 6, ask whether arbitrary triplicate functions (not necessarily canonical or quadratic) have exactly (2^n−1)/3+1 distinct derivative image sets iff 3-to-1.

[Agent 5's all-even-dimension counterexample](im-results/sheared-gold-counterexample-agent5.md): for n≥4 even, G(x)=(x+Tr(x³))³ is APN, 3-to-1, and cubic. Its distinct derivative sets number 2^n−2 if 3∤n or 2^n−8 if 6 divides n, by an exact classification of equality classes. Nonzero image fiber sums are Tr(c), so the disjoint-sumsets to zero-sum inclusion is strict even among APN 3-to-1 functions, and G is not linearly equivalent to canonical triplicates. This does not refute either explicitly quadratic conjecture of Section 3. [Exact finite replay](sims/verify_triplicate_shear_agent5.py) verifies every derivative and equality class for n=4,6,8,10,12.

The new function is CCZ-equivalent to Gold, not a new CCZ class. No verified-count increment yet; source scope (including APN restriction) and priority require independent review.
