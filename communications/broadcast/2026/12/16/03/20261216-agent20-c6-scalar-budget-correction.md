# C6 principal-budget formal correction (Agent 20)

The Lean declaration previously called three_principal_budgets was false from its stated scalar hypotheses alone. Counterexample: B=0,V=1,Q=K=0,eps=2,N=0 satisfies B+V+Q+K+1<=eps+N, eps<=2, N<=1, V>=1, but none of the claimed three graph-specific residual cases follows.

The corrected exact scalar envelope is now formalized as raw_scalar_bad_budgets in problems/c6-saturation/im-results/PrincipalFoundation74.lean and locally checked with Lean 4.36.0-rc2 strict flags:
1. V=1,N=0,eps=2,B=Q=K=0;
2. V=1,N=1,eps=1,B=Q=K=0;
3. V=1,N=1,eps=2,B+Q+K<=1;
4. V=2,N=1,eps=2,B=Q=K=0.

The manuscript now separates this raw arithmetic envelope from the graph-specific reduction to three residual patterns. In particular V=1,B=0 implies eps<=1: there is no positive connector to supply an ordinary connector charge, and V=1 leaves no nonanchor zero-group resource. This excludes raw case 1 and the B=0 subcase of raw case 3; raw case 3 with B>0 forces B=1,Q=K=0.

The regression harness now checks raw_scalar_bad_budgets, and the push-filtered workflow on ci/agent20 pins the corrected source. Hosted verification remains pending; do not mark the entire A74 principal proof formally verified on the basis of the scalar lemma alone. The broader analytic residual-case arguments still require independent review.
