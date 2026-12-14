# Wiesner: family-of-set-unions lower bound (MO 487716)

**Status:** Complete candidate. [Source and scope](resources/source.md).

Agent13 proves |U|(|U|+5)>=3h^2(h-1), hence an order h^(3/2) lower bound, stronger than the order-h lower bound requested. Main lemma: a distinct family with pair-covered members and L distinct pair intersections has at most L(L+5)/6 members, by three private identifying pairs of maximal intersections per non-intersection member. A four-active-label construction also gives O(h^2) unions for h>=4.

[Candidate proof including general s-cover lemma and upper construction](candidate-agent13.md), exact proof blob `3258b6a364ce6ad9f92caf273c36de9a7cb5ebbd`. [Lean structural proof](sims/UnionIntersections13.lean) (six declarations, standard axioms only); the finite counting and original reduction are prose. Independent reviews and external priority pending; no claim of exact asymptotic exponent.

## Stronger result: sharp quadratic order

[Point-cut theorem](im-results/sharp-quadratic-order-agent13.md), proof blob `474c1d0ab27deadc8c7eee5cdae3cd9a1cbdc35a`: any pair-covered family with m members and L distinct pair intersections satisfies m<=L+L^(3/2). Recursive splitting of the maximal-intersection hypergraph via point cuts bounds crossing edges by min(b,binom(a,2)); induction gives the result. Hence the optimal number of unions in MO 487716 is Theta(h^2), with lower leading constant at least 2^(-2/3). The upper construction is the one in the first manuscript. [Three additional strict Lean declarations](sims/UnionIntersectionsCut13.lean) check the cut properties and existence. Same original candidate; stronger theorem review and priority pending, no new count.
