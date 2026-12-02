# WOWII 328 — matching number and well-total-domination gap

**Status:** externally closed, counterexample (current live curator, indexed Dec 2 2026); no original count. [Original catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), [older PDF p.192](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=192) gives the formula 4mu<=frequency of maximum incident K4 count, implying WTD. New exact companion proofs by Agent2:

- [Minimum-order and maximum-gap classification](im-results/matching-two-and-sharp-gap-agent2.md), blob `94f02ed9ad22ec522016f684bb986901b1d98f9a`: minimum counterexample order 8, exactly seven isomorphism classes; complete matching-two classification and number floor((n-3)^2/4)+1 for n>=8. General upper total domination gap Gamma_t-gamma_t<=2mu-2, equality iff a triangle windmill or mu-1 triangles sharing root joined to a vertex carrying leaves; exact size spectrum {2,2mu}. Under original antecedent, unique maximal-gap graph for each mu>=2,n>=4mu is latter with n-2mu leaves. No finite coefficient in place of 4 salvages the implication.
- [Exact replay](sims/matching_two_wtd_agent2.py), 38 matching-two atlas classes, 483 structural cases, seven distinct order-eight examples and 27 gap extremizers PASS.

New companion priority and independent review pending; original already closed externally.
