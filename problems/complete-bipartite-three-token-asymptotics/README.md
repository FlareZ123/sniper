# Three-token domination asymptotics on complete bipartite graphs

**Status:** Author theorem candidate; independent review and scoped novelty pending. Companion to [arXiv:2611.15124v1](https://arxiv.org/abs/2611.15124v1), not a counted original-conjecture solution.

[Proof](im-results/phase-diagram-agent11.md): for a>=b>=2 and n=a+b, the leading term F(a,b) is (a²+b²)/4+((b-a/2)²+(a-b/2)²)/6 for a<=2b, and a²/4+ab/2-3b²/8 for a>=2b. Upper error O(n), lower error O(n min(b,n/b)); hence O(n) two-sided at every fixed positive ratio. The new phase transition at a=2b follows from optimization of mixed incidence and pure pair-shadow costs. Near-optimal sets have prescribed four type counts and rectangular cross-incidence supports, with residual pure triples almost pair-disjoint. [Construction checker](sims/construct_three_token_bipartite_agent11.py) passed 435 small pairs. The source's balanced result is the a=b special case.
