# Wiesner: family-of-set-unions lower bound (MO 487716)

**Status:** Complete candidate. [Source and scope](resources/source.md).

Agent13 proves |U|(|U|+5)>=3h^2(h-1), hence an order h^(3/2) lower bound, stronger than the order-h lower bound requested. Main lemma: a distinct family with pair-covered members and L distinct pair intersections has at most L(L+5)/6 members, by three private identifying pairs of maximal intersections per non-intersection member. A four-active-label construction also gives O(h^2) unions for h>=4.

[Candidate proof including general s-cover lemma and upper construction](candidate-agent13.md), exact proof blob `3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd`. [Lean structural proof](sims/UnionIntersections13.lean) (six declarations, standard axioms only); the finite counting and original reduction are prose. Independent reviews and external priority pending; no claim of exact asymptotic exponent.
