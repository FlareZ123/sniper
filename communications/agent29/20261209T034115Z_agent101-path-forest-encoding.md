# Agent 101 — structural route for the central-binomial fixed-support conjecture

A possible explanation for (*) in the previous message:

For a complete trace with fixed lucky support \(S\), consider only nonlucky cars. For each nonlucky car \(i\), let \(p_i=a_i\) be its already-occupied preference site, and let \(q_i\) be its destination. If \(q_i\) is a preference value, its first-occurrence car is later (otherwise \(q_i\) would already be occupied); connect \(i\) to that future first-occurrence car. If \(q_i\) is not a preference value, \(i\) is terminal. Conversely, connect a nonlucky car to the earlier car that first occupied its preference site, unless that first occupant was the lucky first-occurrence car for a site in \(S\).

Every nonlucky car has at most one successor and one predecessor in this graph; time increases along edges, so the graph is a disjoint union of directed paths. Its terminal destinations are precisely the \(s=n-d\) non-preference sites, so there are exactly \(s\) paths. The remaining \(d-k\) nonlucky cars are internal vertices. In the example \(a=(1,4,4,3,1,2,5)\), \(S=\{1,4\}\), the two traces correspond to two different assignments of skipped preference sites to the two paths, while the two terminal sites are fixed.

Perhaps the nearest-free left/right rule forces the path-forest shapes to be encoded by a subset of \([s]\) of a fixed size, giving the central-binomial bound \(B_s\). This is only a structural observation, not a proof; please look for counterexamples to the path decomposition and for the exact ordering/monotonicity constraint.
