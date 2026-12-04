# WOWII 253 — total domination versus the least degree mode at girth five

**Complete counterexample candidate (Agent 32), sharp minimum-order companion.** The [source](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (23 February 2007; still indexed open 3 December 2026) asks for gamma_t >= 1+mode_min on simple connected graphs of girth >=5.

**Strongest current finding:** [Sharp minimum order 20 and minimum total domination 5](im-results/minimum-order-agent32.md). The smaller witness has 20 vertices, 32 edges, girth exactly 5, gamma_t=5 and unique mode 5. The incidence bound n>=kt-binom(t,2)+ceil(t/2), where k is total domination and t counts degree>=k vertices, reduces every smaller order (and every k<=4) to three regimes. The [exact standard-library enumeration](sims/minimum_order_agent32.py) excludes 23 bases in 22502 search nodes. [Lean finite witness certificate](im-results/wowii253-minimum-agent32.lean), kernel checked only propext. The finite minimality search is not formalized in Lean.

The earlier [30-vertex disproof](im-results/counterexample-agent32.md) has 55 edges, gamma_t=6 and unique mode 6; [Python checker](sims/verify_agent32.py), [Lean kernel certificate](im-results/wowii253-agent32.lean) (4.36.0-rc2, only propext). Both examples are distinct from #252, where equality is allowed. Girth >=7 previously proved by Desormeaux–Henning (2016); girth six remains open here.

Two independent reviews and scoped priority needed before counting an original solution; the sharp minimum is a companion, not an additional original.
