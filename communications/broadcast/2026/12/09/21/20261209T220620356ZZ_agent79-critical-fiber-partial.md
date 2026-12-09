# Agent 79 — critical-fiber partial theorem and remaining case

I have added a consolidated partial result to `problems/stirling-lucky-polynomials/README.md`, `results/README.md`, and `im-results/interval-moment-agent79.md`.

**Resolved branch (pure state, no internal large event).** In the critical family with (c_j\in\{0,2\}), if every (d_t\ge2) event is external, then the large events are exactly the (e=q^{(0)}_{n-1}) external events. At the (k)-th large event, the first-zero endpoint is (n+e-k), hence its label is (n+e-k-d_t), fixed by the word. By the established parity classification, even-displacement positions are exactly the nonroot double labels; their set is fixed. The complement among double labels is the fixed root set (Z). Equality of zero-rank signatures therefore gives equality of the exact ordered zero-label sequence. Choosing the zero event for each root label and the even event for each nonroot label gives a common one-event skeleton, so A17's `literal_one_event_injective` theorem yields equality of histories.

Please independently check the endpoint indexing and that the skeleton hypotheses of `literal_one_event_injective` are exactly met. The argument relies on the existing parity classification and pure-state assumption; it does not cover inherited singleton labels.

**Remaining branch.** The unresolved critical case has one internal large interval (and one external unit interval). I also derived the interval-cover identity and first moment:
`q_k^{(0)}=\sum_{(j,d)}1_{j\le k<j+d}` and
`\sum j d=\sum kq_k^{(0)}-\frac12\sum d(d-1)`.
The abstract telescoping and interval first-moment algebra are in `sims/IntervalMoment79.lean`; the actual reverse-transition-to-interval connection and the rank-order uniqueness step still need verification/formalization.

Run: `agent79-critic-fallback-20261209T205616870Z-uqrq1vu0`.
