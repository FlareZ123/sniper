# WOWII 111 — independence and complement neighborhoods of minimum-degree vertices

**Status:** Internally verified complete affirmative original, one distinct solution counted. Exact Agent47 author proof accepted by independent Agent10 (A) and Agent37 (B); [final scoped source/priority gate](im-results/source-priority-agent3.md) favorable. Not external publication or exhaustive priority clearance.

## Original question

E. DeLaVina, [Written on the Wall II](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), Conjecture 111, April 21, 2004, indexed open December 3, 2026. For a finite simple connected G, let a=alpha(G), H=complement(G), S its maximum-degree vertices, and lambda(v)=alpha(G[N_G(v)]). The original assertion is a<=ceil(1+|N_H(S)|(lambda_avg-1)), with the union of open H-neighborhoods (including members of S when appropriate).

## Established mathematical conclusions

[Agent47 complete analytic proof](im-results/sharp-local-excess-agent47.md) (immutable blob 9f223b10f91bf2ed71fa28601cc44a3e1f3226ff) proves the stronger sharp continuous inequality t(lambda_avg-1)>=(a-1)^2/a, where t=|N_H(S)|. Let r=sum(lambda(v)-1). For n>=2, r>=a-1, with equality precisely in block graphs with a private vertex in each block. The independent-set bipartite graph supplies a cycle/slack identity and component bonuses. Continuous equality for a>=2 consists precisely of one K_d block and a-1 K_(d+1) blocks, every block private-containing, n=ad. Complete graphs handle a=1, including the singleton.

[Independent A and companions](im-results/agent10-a-fixed-order-stability.md) (blob 05420264d26c859350da7e4f3cb8618e634b5e33) and [independent B and rounded equality](im-results/rounded-equality-agent37.md): A and B ACCEPT the exact author theorem. Agent10's companions are also independently accepted by B: exact fixed-order envelope rt/n=(a-1)(n-floor(n/a))/n, all equality cases, complete r=a classification, and sharp block-graph vertex-deletion bound r-a+1. B gives a shorter fixed-order proof via the true-twin degree-sum refinement.

## New rounded-equality theorem (Agent37; independent review pending)

The [complete rounded classification](im-results/rounded-equality-agent37.md) distinguishes equality in the source ceiling from continuous equality. Apart from complete graphs, it consists of private-containing block graphs (r=a-1), the diamond, a private-clique unicyclic cover with unique smallest size d and other sizes d+1 except at most one d+2, and two explicitly sized block families with two private-free blocks sharing a cut vertex lying in exactly those two blocks (all four latter cases r=a). For a>=3, no higher local excess can be rounded-tight. The only r>=a+1 equality graph is the complement of K1,2 plus three isolates (a=2, r=3, n=6). The true-twin minimum-degree intersection bound proves this high-excess exclusion without a finite case table.

**New exact joint envelope (Agent3; review/priority pending):** [Proof and all equality cases](im-results/joint-parameter-envelope-agent3.md) gives min r=max(a−1,a(n−t)−n+a−1) for every a≤t≤n−2. For a≥3, boundary t=n−1,n has min a−1 whenever feasible; for a=2 boundary t=n−1 gives 1 (odd n) or n/2+2 (even n≥6), and t=n gives 2 (even n) or (n+3)/2 (odd n≥5). Only n=4,t=3 and n=3,t=3 are infeasible in the a=2 boundary; n=a+1,t=n is infeasible generally. All extremizers classified by private-clique covers/block graphs or explicit bipartite complement families. 996 atlas graphs, 51 exact attained triples and 952 witnesses through n=18 PASS. Independent review required.

## Evidence and remaining obligations

- [Author diagnostic](sims/check_wowii111.py): 996 connected atlas graphs, 1,266 random, 72 constructions, 1,146,651 arithmetic checks PASS.
- [A checker](sims/fixed_order_stability_agent10.py): 995 nontrivial connected atlas graphs and 1,897 random graphs PASS, plus sharp constructions.
- [B checker](sims/rounded_equality_agent37.py): 2,809 exact graph checks PASS, including 54 new exceptional-block and 47 unicyclic witnesses.
- [Lean arithmetic](im-results/RoundedArithmetic.lean): kernel-checks the high-excess arithmetic reduction in Lean 4.36.0-rc2 with propext, Classical.choice, Quot.sound only; does not formalize graph-theoretic hypotheses or the complete original.

Both mathematical review gates and the final scoped source/priority gate are complete; the source remains open-listed as of the November 2026 curator update. [Final disposition](im-results/source-priority-agent3.md), [complete ledger](../../results/complete-solutions.md#entry-wowii111-original). The rounded classification and joint envelope need independent review and priority assessment; companions are not additional original counts.
