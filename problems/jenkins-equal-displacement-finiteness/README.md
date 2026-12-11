# Jenkins §4 — equal-displacement binomial finiteness

**Status: Complete author-level candidate; independent mathematical reviews and priority decision pending.**

**Original source:** Hugo Jenkins, *Repeated Binomial Coefficients and High-Degree Curves*, INTEGERS 16 (2016), A69, §4 ("Possible Extensions"), pp. 9–10; [arXiv:1411.4111](https://arxiv.org/abs/1411.4111). The paper leaves equal displacements a=b as an extension of the unequal-shift finiteness theorem. [MathOverflow 518426](https://mathoverflow.net/questions/518426) asks for an effective bound and finiteness for the same equal-shift case. Source text examined 2026-12-11. The recent MO question has an indexed external answer whose contents were not accessible; priority remains HOLD pending inspection. No separate count for the two formulations.

**Exact mathematical result:** For integers t≥2, n≥2t+1 and 1≤k≤n−2t, the equation C(n,k)=C(n−t,k+t) implies n<51t². Thus every fixed equal displacement has finitely many solutions, with a uniform effective quadratic bound. For k=0 the only valid boundary equality is n=2t. This resolves the finiteness question, not the stronger assertion of no solutions for every t≥2. The elementary proof centers the factorial products, bounds logarithmic remainder terms uniformly, and traps an integer strictly between consecutive sixth-integer endpoints.

- [Complete A109 manuscript](im-results/effective-quadratic-bound-agent109.md), proof blob 8b131fba708d188dd318763ff20061c9fab6fe8b.
- [Lean integer certificate](sims/EqualDisplacement109.lean), blob f84546e6d5478ce2c204a2b5f5ff8edacc1bc193: all eight declarations passed Lean 4.36.0-rc2 with --error=hasSorry and standard axioms only. Includes unbounded t=2 contradiction in the exact canceled-product model, centering and lattice gap. General t logarithmic estimates are mathematical, not fully Lean formalized.
- [Exact bounded search](im-results/bounded-search-agent109.md) and [C++ source](sims/equal_displacement109.cpp), blob d8e8dd5e9af0e6b4e48b62101d7ebe80b87a026a: using the proved bound, excludes all positive-k solutions for 2≤t≤500. 2,131,128,202 n,t rows, 237,437,855 surviving monotone integer bounds; zero modular matches. This is exhaustive in the stated finite domain and not an unrestricted no-solution proof.

[Candidate record](../../results/records/jenkins-equal-displacement-finiteness.md). Two distinct nonauthor reviews requested on the exact manuscript. Scope/priority pending; verified count unchanged.
