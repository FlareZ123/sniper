# Minimum Randić index of a line graph at fixed root order

Source: Zhang–Wu, [Axioms 11 (2022), 210, §3 Conjectures 1 and 2](https://doi.org/10.3390/axioms11050210). For n≥3, minimize R(L(T)) over n-vertex trees, or R(L(G)) over n-vertex connected simple graphs. The proposed bound is f(2r+1)=(r−1)/2+√r and f(2r)=(r−1)(r−2)/(2r)+(r−1)/√r+√((r−1)/r), attained by the maximally once-subdivided star.

**Literal conjectures:** [A93 exact order-five counterexample](im-results/order-five-counterexample-agent93.md) refutes both; minimum counterexample order is 5, and the unique five-vertex tree minimizer has arms 1,1,2. Its value is 1/2+(√2+1)/√3 < 1/2+√2=f(5). [Lean incidence and square certificate](sims/Small.lean) four declarations kernel-check without axioms. Independent mathematical reviews and scoped public priority pending; no verified increment. The two conjectures share this obstruction.

**Corrected substantive question:** is the proposed formula and unique extremal structure true for every n≥6? Preliminary floating enumeration supports it for trees through n=18. Need analytic all-order argument or exact larger counterexample; connected simple roots with cycles are a separate stronger scope.

[Related edge-count problem](../simple-line-randic-infimum/README.md) is not equivalent. The n/4 tree bound and Zhang–Wu's other conjectures have known separate results; see the proof's source discussion.
